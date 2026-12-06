-- 455_hidden_curated.sql — #455 Cincinnati story batch, part (ii): 8 HIDDEN storyless OSM pins brought back with a story
-- (drafted 2026-12-06). Exact stored name at the stored coordinate, read from a fresh stored places:v34 read of all 45 stored
-- tiles (42 box + ring; 980 pins) on 2026-12-06; every row passes #542 by pin id (the containing tile stores it), none is
-- served in a live serve of its tiles the same day (curatedIndexRows 2,658), none has a same-name line in parts (i)–(ii).
-- Rows: the sort's 5 "CURATED ROW — hidden pin" rows minus 2 carried for a source (CN439 Wallace Woods Area Residential
-- Historic District and CN440 West Fifteenth Street Historic District — no article, no district text in this read), plus 5
-- from the 100-pin gate-drops union (verdicts: 455_gate_drops_cincinnati.tsv, 455_leads_cincinnati.tsv).
--   NOTE Battery Bates: the leads/drops files spell it "Batthery Bates" (OSM's typo at the gate run); today's stored name,
--   used here, is "Battery Bates". NOTE Linden Grove Cemetery: the stored pin's category is `trail`, so the backfill
--   files this story as a trail; its served neighbours (the GAR and Veteran's monuments, 35–59 m) are its own monuments.
--   NOTE Florence Y’All Water Tower: the stored name uses a curly apostrophe (’) — keep it.
-- Sources: Wikipedia (Linden Grove Cemetery, Mount Storm Park, Florence Y'all Water Tower), the Kenton County Public Library
-- (Peaselburg), the Kentucky Historical Marker at Ritte's Corner, the Kentucky Heritage Council's NR nomination (Battery
-- Bates), the Living New Deal (Trailside) and WVXU (Cincinnati Gateway); every number and capitalised name checked against
-- its source text, whole words (checker proven on a planted 1895 and the substring misspellings "Beckr" and "Newpor").
-- Batch file — run in the Mac session after the seed commit (names-455-cincinnati-1a … -1d, -2), then
-- curated_category_backfill(true). Expect 8 returned names, first "Linden Grove Cemetery"; "Success. No rows returned"
-- means the guard skipped (already run — FROM RIVERSIDE (7)).
with v(name, lat, lng, description, source_url, note) as (values
  ($t$Linden Grove Cemetery$t$, 39.073574::double precision, -84.515091::double precision, $t$Founded in 1842 by trustees of the Western Baptist Theological Institute, who allowed burials without regard to race or religion, Covington's second public cemetery took in most of the bodies from Craig Street Cemetery after it closed in 1872.$t$, $t$https://en.wikipedia.org/wiki/Linden_Grove_Cemetery$t$, $t$#455 hidden-pin row: osm_way16244556, stored in 781_-1690, 781_-1691, 782_-1690, 782_-1691; containing tile 781_-1690 stores it (#542)$t$),
  ($t$Peaselburg Neighborhood Historic District$t$, 39.068851::double precision, -84.5108375::double precision, $t$In the late winter of 1876 the residents of Peaselburg met at Hueninghake's Grocery to plan schooling for their children, and the Franklin School was dedicated on September 17, 1876; Covington annexed the area, by then called Central Covington, in 1906.$t$, $t$https://www.kentonlibrary.org/genealogy/regional-history/seventh-street-colored-school/$t$, $t$#455 hidden-pin row: osm_way1246076947, stored in 781_-1690, 781_-1691; containing tile 781_-1690 stores it (#542)$t$),
  ($t$Ritte's Corner Historic District$t$, 39.047269::double precision, -84.5037372::double precision, $t$Named for Henry Ritte's saloon, this Latonia intersection, where a railroad opened in 1854 and electric streetcars arrived in the 1890s, became the neighborhood's commercial hub after the nearby racetrack opened in the 1880s.$t$, $t$https://history.ky.gov/markers/rittes-corner$t$, $t$#455 hidden-pin row: osm_way1246098171, stored in 781_-1690, 781_-1691; containing tile 781_-1690 stores it (#542)$t$),
  ($t$Battery Bates$t$, 39.0735662::double precision, -84.5448128::double precision, $t$Built after September 1862 by Major James H. Simpson of the U.S. Engineers and named for Brigadier General Joshua H. Bates, this earthwork guarded Cincinnati during the Civil War and is the best preserved of the northern Kentucky Civil War fortification sites.$t$, $t$https://heritage.ky.gov/historic-places/national-register/Property%20Listings/Kenton%20County_Battery%20Bates%20and%20Battery%20Coombs.pdf$t$, $t$#455 hidden-pin row: osm_way1567703631, stored in 781_-1691; containing tile 781_-1691 stores it (#542)$t$),
  ($t$Trailside Nature Center$t$, 39.1397134::double precision, -84.5154897::double precision, $t$Completed in 1939 as a joint project of the PWA and the CCC and designed by Freund, this fieldstone museum shows the influence of Frank Lloyd Wright in its horizontal design and rustic stone work, with every outside corner rounded.$t$, $t$https://livingnewdeal.org/sites/burnet-woods-trailside-nature-museum-cincinnati-oh/$t$, $t$#455 hidden-pin row: osm_way69545833, stored in 783_-1690, 783_-1691; containing tile 783_-1690 stores it (#542)$t$),
  ($t$Cincinnati Gateway$t$, 39.1017088::double precision, -84.4986502::double precision, $t$Andrew Leicester unveiled his design for this entry sculpture in 1987; its four winged pigs atop smokestacks, a nod to Cincinnati's pork-producing heritage, drew objection from then-mayor Charlie Luken.$t$, $t$https://www.wvxu.org/post/cincinnatis-flying-pig-icon-wasnt-always-so-beloved$t$, $t$#455 hidden-pin row: osm_way46145903, stored in 782_-1689, 782_-1690; containing tile 782_-1690 stores it (#542)$t$),
  ($t$Temple of Love$t$, 39.1553015::double precision, -84.5310353::double precision, $t$Designed by Strauch in 1845, this Corinthian-style pergola once covered a reservoir that watered Mr. Bowler's seventeen greenhouses, gardens and orchards, and the Clifton Garden Club restored it in 1938.$t$, $t$https://en.wikipedia.org/wiki/Mount_Storm_Park$t$, $t$#455 hidden-pin row: osm_way89261304, stored in 783_-1690, 783_-1691; containing tile 783_-1691 stores it (#542)$t$),
  ($t$Florence Y’All Water Tower$t$, 38.9976957::double precision, -84.6477254::double precision, $t$Built in 1974 and painted FLORENCE MALL for interstate motorists before the mall existed, the sign was ruled illegal, so Mayor C.M. Hop Ewing removed the vertical lines at the sides of the M, added a stem to make a Y and added an apostrophe.$t$, $t$https://en.wikipedia.org/wiki/Florence_Y%27all_Water_Tower$t$, $t$#455 hidden-pin row: osm_way258540662, stored in 780_-1692, 780_-1693; containing tile 780_-1693 stores it (#542)$t$)
)
insert into public.curated_descriptions (name, lat, lng, description, source_url, note)
select v.name, v.lat, v.lng, v.description, v.source_url, v.note
from v
where not exists (
  select 1 from public.curated_descriptions d
  where d.name_clean = regexp_replace(lower(v.name), '[^a-z0-9]', '', 'g')
    and 6371000 * sqrt(
          power(radians(d.lat - v.lat), 2) +
          power(cos(radians((d.lat + v.lat) / 2)) * radians(d.lng - v.lng), 2)) <= 50
)
returning name, note;
