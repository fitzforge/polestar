'use strict';
const {test}=require('node:test');
const assert=require('node:assert/strict');
const {runAddon}=require('./helpers/lua');
const files=['Core/Init.lua','Core/API.lua','Core/Compat.lua','Theme/Theme.xml','QoL/QoL.lua','QoL/Data.lua','QoL/QuickBind.lua','QoL/Buttons.lua'];
// Model the client's registered visibility rule, including the old blanket
// combat hide. The secure action itself uses the existing QoL client stub.
const before=`local drivers={}
function RegisterStateDriver(frame,state,rule)assert(not stub.inCombat);drivers[#drivers+1]={frame=frame,rule=rule}end
stub.captionDrivers=drivers`;
const setup=`stub.login()
local P,q=Polestar,stub.qol
local A,B=P.API.TargetCaption,P.QoL.Buttons
P.Set('qol.targetSimple',true)
q.step({{t='kill',target='Kobold Vermin'}})
local b=PolestarTargetButton
local function fight(on)
 for _,d in ipairs(stub.captionDrivers)do if d.rule=='[combat] hide; show'then d.frame.shown=not on end end
 q.combat(on)
end
local function point(f)local _,_,_,x,y=f:GetPoint();return x,y end
`;
function run(script){return runAddon({addons:[{name:'Polestar',files}],stubs:['stub_qol.lua'],before,script:setup+script}).emitted[0];}

test('a positioned caption remains mouse-clickable and bound through an unchanged fight',()=>{
 const r=run(`A.Set('host',true,100,200,24);stub.runTimers()
 local parent=b:GetParent();local macro=b:GetAttribute('macrotext');q.bindings['CLICK PolestarTargetButton:LeftButton']={'F8'}
 q.mouseClick(b);local first=#q.ran
 fight(true);local visible=b:IsVisible();if visible then q.mouseClick(b)end;local clicks=#q.ran-first
 q.keyClick(b);local keys=#q.ran-first-clicks
 local r={visible=visible,clicks=clicks,keys=keys,sameMacro=b:GetAttribute('macrotext')==macro,sameButton=PolestarTargetButton==b,binding=B.BindingKey('CLICK PolestarTargetButton:LeftButton')}
 fight(false);stub.runTimers();r.parent=b:GetParent()==parent;r.after=b:IsVisible();emit(r)`);
 assert.deepEqual(r,{visible:true,clicks:1,keys:1,sameMacro:true,sameButton:true,binding:'F8',parent:true,after:true});
});
test('caption requests respect the players target list and do not claim it',()=>{
 const r=run(`P.Set('qol.targetSimple',false);stub.runTimers()
 q.step({{t='kill',target='Kobold Vermin'},{t='kill',target='Forest Spider'}})
 local parent=b:GetParent();local ok,why=A.Set('host',true,100,200,24);stub.runTimers()
 emit({refused=not ok,why=why,mode=P.Get('qol.targetSimple'),native=b:GetParent()==parent,rows=B.ListRows(),owner=B.captionOwner~=nil})`);
 assert.deepEqual(r,{refused:true,why:'mode',mode:false,native:true,rows:2,owner:false});
});
test('switching from an active caption to the target list restores the list without changing the saved choice',()=>{
 const r=run(`local parent=b:GetParent();A.Set('host',true,100,200,24);stub.runTimers()
 P.Set('qol.targetSimple',false);stub.runTimers()
 local r={native=b:GetParent()==parent,mode=P.Get('qol.targetSimple'),rows=B.ListRows(),caption=b.psCaption==true}
 local ok,why=A.Set('host',true,120,220,28);r.refused=not ok;r.why=why
 A.Set('host',false);stub.runTimers();r.released=B.captionOwner==nil;emit(r)`);
 assert.deepEqual(r,{native:true,mode:false,rows:1,caption:false,refused:true,why:'mode',released:true});
});
test('queued geometry leaves the applied secure placement and macro unchanged; last request wins',()=>{
 const r=run(`A.Set('host',true,100,200,24);stub.runTimers();local host=b:GetParent();host.secure=true
 local macro=b:GetAttribute('macrotext');fight(true)
 local ok,why=A.Set('host',true,120,220,28);A.Set('host',true,140,240,30);local _,again=A.Set('host',true,140,240,30);stub.runTimers()
 local x,y=point(host);local r={accepted=ok,why=why,again=again,x=x,y=y,size=b:GetWidth(),visible=b:IsVisible(),macro=b:GetAttribute('macrotext')==macro}
 fight(false);stub.runTimers();r.xAfter,r.yAfter=point(host);r.sizeAfter=b:GetWidth();emit(r)`);
 assert.deepEqual(r,{accepted:true,why:'combat',again:'combat',x:100,y:200,size:24,visible:true,macro:true,xAfter:140,yAfter:240,sizeAfter:30});
});
test('conceal and release during combat are deferred and restore native binding and placement',()=>{
 const r=run(`local native=b:GetParent();q.bindings['CLICK PolestarTargetButton:LeftButton']={'F8'}
 A.Set('host',true,100,200,24);stub.runTimers();local host=b:GetParent();host.secure=true
 fight(true);A.Set('host',true);local concealed=b:GetParent()==host and b:IsVisible()
 A.Set('host',false);stub.runTimers();local r={held=concealed and b:GetParent()==host,macro=b:GetAttribute('macrotext')~=nil}
 fight(false);stub.runTimers();r.restored=b:GetParent()==native and b:IsVisible();r.binding=B.BindingKey('CLICK PolestarTargetButton:LeftButton');r.same=PolestarTargetButton==b;emit(r)`);
 assert.deepEqual(r,{held:true,macro:true,restored:true,binding:'F8',same:true});
});
test('host geometry never resurrects a hidden, paused or disabled target button',()=>{
 const r=run(`A.Set('host',true,100,200,24);stub.runTimers()
 P.SetHidden(true);A.Set('host',true,110,210,24);local hidden=not b:IsVisible();stub.runTimers()
 P.SetHidden(false);stub.runTimers();local restored=b:IsVisible()
 P.Set('qol.targetButton',false);A.Set('host',true,120,220,24);local disabled=not b:IsVisible();stub.runTimers()
 P.Set('qol.targetButton',true);stub.runTimers()
 P.SetPaused(true,'hand');A.Set('host',true,130,230,24);local paused=not b:IsVisible()
 emit({hidden=hidden,restored=restored,disabled=disabled,paused=paused})`);
 assert.deepEqual(r,{hidden:true,restored:true,disabled:true,paused:true});
});
