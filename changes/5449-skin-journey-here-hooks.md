---
section: authors
---
- Skin API: a layout or a skin hears when the Journey writes its rows anew
  (`guideJourney(journey)`) and when While you're here lays itself out
  (`guideHere(here, width)`), also where the window itself needs no new
  layout, and the Journey is among `Theme.GuideParts()` (`journey`, with
  `Head`, `Dest`, `More` and `Rows` on it; capability `guideParts.journey`).
  Along the way's rows are on its part too (`along.Rows`).
  A layout that moves a row's pieces no longer has to reach into
  `Polestar.UI` to keep them in place (thanks Kuret).
