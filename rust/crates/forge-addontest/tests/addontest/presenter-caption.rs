//! Caption ownership preserves the player's target mode and the existing secure action in combat.
use forge_addontest::{emitted, Addon, RunAddon};
use serde_json::{json, Value};

const BEFORE: &str = r#"
local drivers={}
function RegisterStateDriver(frame,state,rule)assert(not stub.inCombat);drivers[#drivers+1]={frame=frame,rule=rule}end
stub.captionDrivers=drivers
"#;
const SETUP: &str = r#"
stub.login()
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
"#;
fn run(script: &str) -> Value {
	emitted(&RunAddon {
		addons: vec![Addon::files("Polestar", &["Core/Init.lua", "Core/API.lua", "Core/Compat.lua", "Theme/Theme.xml", "QoL/QoL.lua", "QoL/Data.lua", "QoL/QuickBind.lua", "QoL/Buttons.lua"])],
		stubs: vec!["stub_qol.lua"],
		before: BEFORE.into(),
		script: format!("{SETUP}\n{script}"),
		..Default::default()
	})
	.remove(0)
}
#[test]
fn positioned_caption_remains_clickable_and_bound_in_combat() {
	let r = run(r#"
A.Set('host',true,100,200,24);stub.runTimers()
local parent=b:GetParent();local macro=b:GetAttribute('macrotext');q.bindings['CLICK PolestarTargetButton:LeftButton']={'F8'}
q.mouseClick(b);local first=#q.ran
fight(true);local visible=b:IsVisible();if visible then q.mouseClick(b)end;local clicks=#q.ran-first
q.keyClick(b);local keys=#q.ran-first-clicks
local r={visible=visible,clicks=clicks,keys=keys,sameMacro=b:GetAttribute('macrotext')==macro,sameButton=PolestarTargetButton==b,binding=B.BindingKey('CLICK PolestarTargetButton:LeftButton')}
fight(false);stub.runTimers();r.parent=b:GetParent()==parent;r.after=b:IsVisible();emit(r)
"#);
	assert_eq!(r, json!({"visible":true,"clicks":1,"keys":1,"sameMacro":true,"sameButton":true,"binding":"F8","parent":true,"after":true}));
}
#[test]
fn list_mode_refuses_caption_without_taking_ownership() {
	let r = run(r#"
P.Set('qol.targetSimple',false);stub.runTimers()
q.step({{t='kill',target='Kobold Vermin'},{t='kill',target='Forest Spider'}})
local parent=b:GetParent();local ok,why=A.Set('host',true,100,200,24);stub.runTimers()
emit({refused=not ok,why=why,mode=P.Get('qol.targetSimple'),native=b:GetParent()==parent,rows=B.ListRows(),owner=B.captionOwner~=nil})
"#);
	assert_eq!(r, json!({"refused":true,"why":"mode","mode":false,"native":true,"rows":2,"owner":false}));
}
#[test]
fn switching_to_list_restores_native_presentation() {
	let r = run(r#"
local parent=b:GetParent();A.Set('host',true,100,200,24);stub.runTimers()
P.Set('qol.targetSimple',false);stub.runTimers()
local r={native=b:GetParent()==parent,mode=P.Get('qol.targetSimple'),rows=B.ListRows(),caption=b.psCaption==true}
local ok,why=A.Set('host',true,120,220,28);r.refused=not ok;r.why=why
A.Set('host',false);stub.runTimers();r.released=B.captionOwner==nil;emit(r)
"#);
	assert_eq!(r, json!({"native":true,"mode":false,"rows":1,"caption":false,"refused":true,"why":"mode","released":true}));
}
#[test]
fn deferred_geometry_preserves_applied_placement_and_latest_request_wins() {
	let r = run(r#"
A.Set('host',true,100,200,24);stub.runTimers();local host=b:GetParent();host.secure=true
local macro=b:GetAttribute('macrotext');fight(true)
local ok,why=A.Set('host',true,120,220,28);A.Set('host',true,140,240,30);local _,again=A.Set('host',true,140,240,30);stub.runTimers()
local x,y=point(host);local r={accepted=ok,why=why,again=again,x=x,y=y,size=b:GetWidth(),visible=b:IsVisible(),macro=b:GetAttribute('macrotext')==macro}
fight(false);stub.runTimers();r.xAfter,r.yAfter=point(host);r.sizeAfter=b:GetWidth();emit(r)
"#);
	assert_eq!(r, json!({"accepted":true,"why":"combat","again":"combat","x":100,"y":200,"size":24,"visible":true,"macro":true,"xAfter":140,"yAfter":240,"sizeAfter":30}));
}
#[test]
fn deferred_conceal_and_release_keep_native_button_and_binding() {
	let r = run(r#"
local native=b:GetParent();q.bindings['CLICK PolestarTargetButton:LeftButton']={'F8'}
A.Set('host',true,100,200,24);stub.runTimers();local host=b:GetParent();host.secure=true
fight(true);A.Set('host',true);local concealed=b:GetParent()==host and b:IsVisible()
A.Set('host',false);stub.runTimers();local r={held=concealed and b:GetParent()==host,macro=b:GetAttribute('macrotext')~=nil}
fight(false);stub.runTimers();r.restored=b:GetParent()==native and b:IsVisible();r.binding=B.BindingKey('CLICK PolestarTargetButton:LeftButton');r.same=PolestarTargetButton==b;emit(r)
"#);
	assert_eq!(r, json!({"held":true,"macro":true,"restored":true,"binding":"F8","same":true}));
}
#[test]
fn geometry_does_not_resurrect_hidden_paused_or_disabled_button() {
	let r = run(r#"
A.Set('host',true,100,200,24);stub.runTimers()
P.SetHidden(true);A.Set('host',true,110,210,24);local hidden=not b:IsVisible();stub.runTimers()
P.SetHidden(false);stub.runTimers();local restored=b:IsVisible()
P.Set('qol.targetButton',false);A.Set('host',true,120,220,24);local disabled=not b:IsVisible();stub.runTimers()
P.Set('qol.targetButton',true);stub.runTimers()
P.SetPaused(true,'hand');A.Set('host',true,130,230,24);local paused=not b:IsVisible()
emit({hidden=hidden,restored=restored,disabled=disabled,paused=paused})
"#);
	assert_eq!(r, json!({"hidden":true,"restored":true,"disabled":true,"paused":true}));
}
