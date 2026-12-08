-- 456_hand_add_graves.sql — #456 Kansas City: six notable graves the graves run could not plant, added by hand (drafted 2026-12-07).
-- Supabase SQL editor (runs as postgres). Nothing outside this file: no function, no Pages, no CACHE_VERSION, no env var.
--
-- RUN ORDER: AFTER the Mac's `graves-resolve.ts --from-records --commit` (135 rows). Shelby's, Docking's, Johnstone's, Hickock's and
-- Smith's slots are chosen against the rings that commit creates (Forest Hill Calvary; Highland Park KCK; Mount Washington; Mount
-- Muncie). The DO block refuses to run until all four rings' rank-0 graves are live.
--
-- WHY BY HAND (FROM ORLANDO (4) and (7)): graves-resolve.ts filed Robert Docking as non-cemetery-burial (Wikidata gives a town) and
-- never proposed Shelby, Christy, Hickock, Smith or Johnstone (no usable Wikidata burial), while each burial is named by the person's
-- own Wikipedia article or, for Johnstone, Find a Grave at the slot the run held for him (quoted in review_note).
-- The run's other non-cemetery-burial rows get no grave: Harry, Bess and Margaret Truman (the Truman Library courtyard — the library is
-- the tomb, the Garfield precedent), Bugs Moran (the USP Leavenworth prison cemetery, on prison grounds — not a reachable public
-- ground), George Creel, Louise F. Suddick, Zealia Bishop, Fredericka Douglass Sprague Perry, Barclay Coppock, Joseph H. Hill
-- (articles silent or a town only).
--
-- PLACEMENT (no existing grave moves, no rank-0 slot changes; #372's ring is 50 m, 45° slots, ranks 1–4 on N/NE/E/SE):
--   Ralph Johnstone    — the EAST slot at Mount Washington (39.0957985, -94.47522086), held open by the run as rank 3.
--   Al Christy         — Mount Calvary Cemetery, Kansas City KS (39.1181, -94.6758); no other grave loaded there.
--   Joseph O. Shelby   — the SOUTH slot at Forest Hill Calvary (ring centre Satchel Paige, 39.002015, -94.570431).
--   Robert Docking     — the SOUTH-EAST slot at Highland Park KCK (ring centre Harry Darby, 39.1139, -94.675); his father's grave is N.
--   Richard Hickock    — the SOUTH slot at Mount Muncie, Lansing (ring centre Thomas Carney, 39.2694016, -94.8889008).
--   Perry Edward Smith — the SOUTH-WEST slot at Mount Muncie.
--
-- SHAPE: the graves-resolve.ts seed row, as 455_hand_add_graves.sql: "Grave of <person>", the Wikipedia intro in description AND
-- resolved_description, resolved_source 'wiki', category 'history', status 'approved', submitted_by null, source
-- 'seed:wikidata-grave' (so a later crawl's #338/#384 skip treats them as loaded), city 'Kansas City'. review_note carries #456.
--
-- GUARDS: a DO pre-check raises — and the editor's one implicit transaction then changes NOTHING — if any ring's rank-0 grave is
-- not live yet, if any submission (any status) already carries one of the six names, or if a live gem naming the person sits
-- within ~1.5 km. No begin/commit.
--
-- HOW TO RUN: paste the whole file into one SQL-editor tab and Run. The final SELECT returns six rows:
--   Grave of Al Christy · Grave of Joseph O. Shelby · Grave of Perry Edward Smith · Grave of Ralph Johnstone ·
--   Grave of Richard Hickock · Grave of Robert Docking.
--   "Success. No rows returned" means the guard skipped — read why.
--
-- UNDO (keeps the rows): update public.submissions set status = 'rejected', review_note = review_note || ' | #456 undone'
--   where source = 'seed:wikidata-grave' and review_note like '#456 %' and status = 'approved' and merged_into is null;

do $$
declare
  n_ring int;
  n_name int;
  n_near int;
begin
  select count(*) into n_ring from public.submissions s
   where s.status = 'approved' and s.merged_into is null
     and s.name in ('Grave of Satchel Paige', 'Grave of Harry Darby', 'Grave of James A. Reed', 'Grave of Thomas Carney');
  if n_ring <> 4 then
    raise exception '#456 pre-check: % of 4 ring-centre graves live (Satchel Paige, Harry Darby, James A. Reed, Thomas Carney) — run the graves --from-records --commit first; nothing changed', n_ring;
  end if;

  select count(*) into n_name from public.submissions s where s.name in ('Grave of Ralph Johnstone', 'Grave of Al Christy', 'Grave of Joseph O. Shelby', 'Grave of Robert Docking', 'Grave of Richard Hickock', 'Grave of Perry Edward Smith');
  if n_name <> 0 then
    raise exception '#456 pre-check: % submission(s) already carry one of the six names — already run, or added another way; nothing changed', n_name;
  end if;

  select count(*) into n_near
    from public.submissions s
   where s.status = 'approved' and s.merged_into is null
     and ((s.name ilike '%johnstone%' and abs(s.lat - 39.0957985) < 0.0135 and abs(s.lng - (-94.47522086)) < 0.0175) or
       (s.name ilike '%christy%' and abs(s.lat - 39.1181) < 0.0135 and abs(s.lng - (-94.6758)) < 0.0175) or
       (s.name ilike '%shelby%' and abs(s.lat - 39.0015658444125) < 0.0135 and abs(s.lng - (-94.570431)) < 0.0175) or
       (s.name ilike '%robert%docking%' and abs(s.lat - 39.11358239903827) < 0.0135 and abs(s.lng - (-94.67459066416961)) < 0.0175) or
       (s.name ilike '%hickock%' and abs(s.lat - 39.2689524444125) < 0.0135 and abs(s.lng - (-94.8889008)) < 0.0175) or
       (s.name ilike '%perry%smith%' and abs(s.lat - 39.26908399903827) < 0.0135 and abs(s.lng - (-94.88931104262815)) < 0.0175));
  if n_near <> 0 then
    raise exception '#456 pre-check: % live gem(s) for one of these people already within ~1.5 km — nothing changed; read them before adding a twin', n_near;
  end if;
end $$;

insert into public.submissions
  (name, description, resolved_description, resolved_source, category,
   lat, lng, city, status, submitted_by, source, review_note)
values
  ('Grave of Ralph Johnstone',
   $bio$Ralph Greenley Johnstone (September 18, 1880 – November 17, 1910) was the first American person to die while piloting an airplane that crashed. He and Archibald Hoxsey were known as the "heavenly twins" for their attempts to break altitude records.$bio$,
   $bio$Ralph Greenley Johnstone (September 18, 1880 – November 17, 1910) was the first American person to die while piloting an airplane that crashed. He and Archibald Hoxsey were known as the "heavenly twins" for their attempts to break altitude records.$bio$,
   'wiki', 'history',
   39.0957985, -94.47522086, 'Kansas City', 'approved', null, 'seed:wikidata-grave',
   '#456 2026-12-07: hand-added grave — Mount Washington Cemetery, Independence — the EAST slot of the cemetery''s 50 m ring (rank 0 James A. Reed stays on the cemetery point; N/NE/SE are Van Horn, Lutz, Philips; E was left open for him by the run as rank 3); his article is silent on burial; Find a Grave 14587646 (Kansas City Heritage 103-2369) places him there'),
  ('Grave of Al Christy',
   $bio$Albert Christopher Ladesich (September 7, 1918 – March 3, 1995), better known as Al Christy, was an American actor, advertising executive, and radio and television announcer.
He was born in Kansas City, Kansas, the son of Croatian parents who had immigrated to the United States a few years before. He graduated from Wyandotte High School in 1937. This was where he first became interested in dramatics.
Ladesich began his career working under his father, selling insurance for Armour Packing Company in Kansas City. He then served in World War II, and upon his discharge, returned to Kansas City and became an announcer for radio station WDAF. It was here that he first adopted the stage name "Al Christy." While with WDAF, Ladesich also did acting on various dramatic radio programs being produced in Kansas City, most notably The Air Adventures of Jimmie Allen, where he starred as mechanic "Flash" Lewis during the show's 1946-47 run. He also found acting work in educational and industrial films being produced by the Calvin Company of Kansas City, including films directed by Robert Altman. Ladesich would continue to appear in Calvin films (and ones produced by Centron Corporation in Lawrence, Kansas) until the early 1980s.
In 1950 shortly after the new WDAF-TV station was begun in Kansas City, Ladesich became one of three weathercasters there. In 1953 when popular weather announcer Shelby Storck left WDAF, Ladesich, who by now was assistant program director for the station, took over his spot and the name Al Christy became more well known in the Kansas City area. The Ladesich family was very much involved in Kansas City media. Al's brother and sister were associated with WDAF-TV as well, as directors and producers.
In 1956 Ladesich left WDAF-TV and became a director, writer, producer, and account manager for a Kansas City advertising agency which primarily produced radio and television commercials. Taking normal work hours and not being required to work at night like when toiling in radio and TV, Ladesich now had time in the evenings to devote to what soon became his chief hobby and avocation, acting. In 1956 he began regularly appearing in productions of Kansas City's top little theater group, the Resident Theater. He missed appearing in only four or five Resident productions over a course of twelve years. In 1961 while vacationing in Los Angeles, he visited his old Kansas City friend Robert Altman, who by now was directing episodic television in Hollywood. Altman told Ladesich about an episode of a TV series he was currently directing, titled Bonanza, that he needed an actor for to play a bartender. Ladesich spent one day on the set, playing "Joe the Bartender," and scored his first screen credit. In 1966 director Richard Brooks planned to shoot his film In Cold Blood in and around Kansas City, and endeavored to use local talent for many of the smaller roles. Ladesich was among the local actors enlisted, portraying a sheriff.
In the late 1960s the Resident Theater closed down and soon professional theater was established for the first time in Kansas City, via the Missouri Repertory Theater. Ladesich was a regular there throughout the 1970s and 1980s and was well-known to Kansas City theatergoers during that time as a versatile character actor who could "do everything from Shakespeare to light comedy." He also, by this time, had been promoted to a vice-president and board member of a Kansas City ad agency and retired early in the 1980s. He spent his "retirement" years primarily in California, scoring small roles in various feature films and television shows. He appeared in episodes of Falcon Crest, The Twilight Zone, Knots Landing, and Punky Brewster, played Dr. Holmes in the 1985 film Stand Alone, and played one half of the third "documentary couple" in When Harry Met Sally... from 1989.
By 1990, Ladesich had returned to Kansas City and played a judge in the film Mr. and Mrs. Bridge which was shot there that year. Soon after, he began to suffer from severe heart trouble and then officially "retired." He died in March 1995 of heart failure at his home in Kansas City, Missouri. Al having been a lifelong bachelor, the only remaining Ladesich relative was Al's older brother, who died three years later. Al Christy was interred at Mount Calvary Cemetery in Kansas City, Missouri.$bio$,
   $bio$Albert Christopher Ladesich (September 7, 1918 – March 3, 1995), better known as Al Christy, was an American actor, advertising executive, and radio and television announcer.
He was born in Kansas City, Kansas, the son of Croatian parents who had immigrated to the United States a few years before. He graduated from Wyandotte High School in 1937. This was where he first became interested in dramatics.
Ladesich began his career working under his father, selling insurance for Armour Packing Company in Kansas City. He then served in World War II, and upon his discharge, returned to Kansas City and became an announcer for radio station WDAF. It was here that he first adopted the stage name "Al Christy." While with WDAF, Ladesich also did acting on various dramatic radio programs being produced in Kansas City, most notably The Air Adventures of Jimmie Allen, where he starred as mechanic "Flash" Lewis during the show's 1946-47 run. He also found acting work in educational and industrial films being produced by the Calvin Company of Kansas City, including films directed by Robert Altman. Ladesich would continue to appear in Calvin films (and ones produced by Centron Corporation in Lawrence, Kansas) until the early 1980s.
In 1950 shortly after the new WDAF-TV station was begun in Kansas City, Ladesich became one of three weathercasters there. In 1953 when popular weather announcer Shelby Storck left WDAF, Ladesich, who by now was assistant program director for the station, took over his spot and the name Al Christy became more well known in the Kansas City area. The Ladesich family was very much involved in Kansas City media. Al's brother and sister were associated with WDAF-TV as well, as directors and producers.
In 1956 Ladesich left WDAF-TV and became a director, writer, producer, and account manager for a Kansas City advertising agency which primarily produced radio and television commercials. Taking normal work hours and not being required to work at night like when toiling in radio and TV, Ladesich now had time in the evenings to devote to what soon became his chief hobby and avocation, acting. In 1956 he began regularly appearing in productions of Kansas City's top little theater group, the Resident Theater. He missed appearing in only four or five Resident productions over a course of twelve years. In 1961 while vacationing in Los Angeles, he visited his old Kansas City friend Robert Altman, who by now was directing episodic television in Hollywood. Altman told Ladesich about an episode of a TV series he was currently directing, titled Bonanza, that he needed an actor for to play a bartender. Ladesich spent one day on the set, playing "Joe the Bartender," and scored his first screen credit. In 1966 director Richard Brooks planned to shoot his film In Cold Blood in and around Kansas City, and endeavored to use local talent for many of the smaller roles. Ladesich was among the local actors enlisted, portraying a sheriff.
In the late 1960s the Resident Theater closed down and soon professional theater was established for the first time in Kansas City, via the Missouri Repertory Theater. Ladesich was a regular there throughout the 1970s and 1980s and was well-known to Kansas City theatergoers during that time as a versatile character actor who could "do everything from Shakespeare to light comedy." He also, by this time, had been promoted to a vice-president and board member of a Kansas City ad agency and retired early in the 1980s. He spent his "retirement" years primarily in California, scoring small roles in various feature films and television shows. He appeared in episodes of Falcon Crest, The Twilight Zone, Knots Landing, and Punky Brewster, played Dr. Holmes in the 1985 film Stand Alone, and played one half of the third "documentary couple" in When Harry Met Sally... from 1989.
By 1990, Ladesich had returned to Kansas City and played a judge in the film Mr. and Mrs. Bridge which was shot there that year. Soon after, he began to suffer from severe heart trouble and then officially "retired." He died in March 1995 of heart failure at his home in Kansas City, Missouri. Al having been a lifelong bachelor, the only remaining Ladesich relative was Al's older brother, who died three years later. Al Christy was interred at Mount Calvary Cemetery in Kansas City, Missouri.$bio$,
   'wiki', 'history',
   39.1181, -94.6758, 'Kansas City', 'approved', null, 'seed:wikidata-grave',
   '#456 2026-12-07: hand-added grave — Mount Calvary Cemetery, Kansas City KS — the cemetery''s own point; no other grave is loaded there; Wikidata gives no cemetery; burial per the person''s Wikipedia article: "Al Christy was interred at Mount Calvary Cemetery in Kansas City, Missouri" (the state is wrong in the article — Mount Calvary is in Kansas City, Kansas; Find a Grave 7473015, Sec 1C Lot 7 Space 7-B)'),
  ('Grave of Joseph O. Shelby',
   $bio$Joseph Orville Shelby (December 12, 1830 – February 13, 1897) was an American Confederate officer who commanded cavalry in the Trans-Mississippi Theater of the American Civil War. After the Confederacy surrendered, Shelby tried to swear fealty to Emperor Maximilian I during the second French intervention in Mexico. With the Emperor's permission, Shelby formed the New Virginia Colony, a colony of Confederate exiles in Mexico, until the end of the intervention in 1867, after which he abandoned the colony.$bio$,
   $bio$Joseph Orville Shelby (December 12, 1830 – February 13, 1897) was an American Confederate officer who commanded cavalry in the Trans-Mississippi Theater of the American Civil War. After the Confederacy surrendered, Shelby tried to swear fealty to Emperor Maximilian I during the second French intervention in Mexico. With the Emperor's permission, Shelby formed the New Virginia Colony, a colony of Confederate exiles in Mexico, until the end of the intervention in 1867, after which he abandoned the colony.$bio$,
   'wiki', 'history',
   39.0015658444125, -94.570431, 'Kansas City', 'approved', null, 'seed:wikidata-grave',
   '#456 2026-12-07: hand-added grave — Forest Hill Calvary Cemetery — the free SOUTH slot of the cemetery''s 50 m ring (rank 0 Satchel Paige stays on the cemetery point; N/NE/E/SE are Johnnie Taylor, Wheat, O''Neil, Crittenden); burial per the person''s Wikipedia article: "He is buried in Kansas City in Forest Hill Calvary Cemetery."'),
  ('Grave of Robert Docking',
   $bio$Robert Blackwell Docking (October 9, 1925 – October 8, 1983) was an American businessman and politician from Kansas who served as the 38th governor of Kansas from 1967 until 1975. A conservative Democrat in a heavily Republican state, Docking is to date Kansas's only governor to serve four terms.
A son of previous Democratic governor George Docking, he grew up in Lawrence, Kansas, and served in the United States Army Air Forces during World War II. After the war he established a career as a banker and civic leader in Arkansas City, Kansas, eventually becoming mayor. Docking became the first Democrat in state history to unseat an incumbent governor in 1966, and would be reelected in 1968, 1970, and 1972.
A popular figure who was best known for his staunch fiscal conservatism and consistent electoral success, Docking is credited with reviving the Kansas Democratic Party and developing a competitive two-party system in Kansas. He was the father of Lieutenant Governor of Kansas and gubernatorial candidate Thomas Docking, and father-in-law of United States Senate candidate Jill Docking.$bio$,
   $bio$Robert Blackwell Docking (October 9, 1925 – October 8, 1983) was an American businessman and politician from Kansas who served as the 38th governor of Kansas from 1967 until 1975. A conservative Democrat in a heavily Republican state, Docking is to date Kansas's only governor to serve four terms.
A son of previous Democratic governor George Docking, he grew up in Lawrence, Kansas, and served in the United States Army Air Forces during World War II. After the war he established a career as a banker and civic leader in Arkansas City, Kansas, eventually becoming mayor. Docking became the first Democrat in state history to unseat an incumbent governor in 1966, and would be reelected in 1968, 1970, and 1972.
A popular figure who was best known for his staunch fiscal conservatism and consistent electoral success, Docking is credited with reviving the Kansas Democratic Party and developing a competitive two-party system in Kansas. He was the father of Lieutenant Governor of Kansas and gubernatorial candidate Thomas Docking, and father-in-law of United States Senate candidate Jill Docking.$bio$,
   'wiki', 'history',
   39.11358239903827, -94.67459066416961, 'Kansas City', 'approved', null, 'seed:wikidata-grave',
   '#456 2026-12-07: hand-added grave — Highland Park Cemetery, Kansas City KS — the free SOUTH-EAST slot of the cemetery''s 50 m ring (rank 0 Harry Darby stays on the cemetery point; N/NE/E are George Docking, Skip Thomas, Hopkins); Wikidata burial a town (non-cemetery-burial); burial per the person''s Wikipedia article: "is interred in Highland Park Cemetery in Kansas City, Kansas, in a plot adjoining his parents''"'),
  ('Grave of Richard Hickock',
   $bio$Richard Eugene Hickock (June 6, 1931 – April 14, 1965) was one of two ex-convicts convicted of murdering four members of the Clutter family in Holcomb, Kansas, on November 15, 1959, a crime made famous by Truman Capote in his 1966 non-fiction novel In Cold Blood. Along with Perry Edward Smith, Hickock took part in the burglary and multiple murders at the Clutter family farmhouse.$bio$,
   $bio$Richard Eugene Hickock (June 6, 1931 – April 14, 1965) was one of two ex-convicts convicted of murdering four members of the Clutter family in Holcomb, Kansas, on November 15, 1959, a crime made famous by Truman Capote in his 1966 non-fiction novel In Cold Blood. Along with Perry Edward Smith, Hickock took part in the burglary and multiple murders at the Clutter family farmhouse.$bio$,
   'wiki', 'history',
   39.2689524444125, -94.8889008, 'Kansas City', 'approved', null, 'seed:wikidata-grave',
   '#456 2026-12-07: hand-added grave — Mount Muncie Cemetery, Lansing — the free SOUTH slot of the cemetery''s 50 m ring (rank 0 Thomas Carney stays on the cemetery point; N/NE/E/SE are Brewer, Caldwell, Crozier, Baker); burial per the person''s Wikipedia article: "Hickock and Smith were both buried in nearby Mount Muncie Cemetery in Lansing, Kansas." (exhumed and reburied 2012 for a DNA test); kept on fact, not reputation (FROM SAN ANTONIO (4))'),
  ('Grave of Perry Edward Smith',
   $bio$Perry Edward Smith (October 27, 1928 – April 14, 1965) was one of two career criminals convicted of murdering the four members of the Clutter family in Holcomb, Kansas, on November 15, 1959, a crime that was made famous by Truman Capote in his 1966 non-fiction novel In Cold Blood. Along with Richard Hickock, Smith took part in the burglary and quadruple murder at the Clutter family farmhouse.$bio$,
   $bio$Perry Edward Smith (October 27, 1928 – April 14, 1965) was one of two career criminals convicted of murdering the four members of the Clutter family in Holcomb, Kansas, on November 15, 1959, a crime that was made famous by Truman Capote in his 1966 non-fiction novel In Cold Blood. Along with Richard Hickock, Smith took part in the burglary and quadruple murder at the Clutter family farmhouse.$bio$,
   'wiki', 'history',
   39.26908399903827, -94.88931104262815, 'Kansas City', 'approved', null, 'seed:wikidata-grave',
   '#456 2026-12-07: hand-added grave — Mount Muncie Cemetery, Lansing — the free SOUTH-WEST slot of the cemetery''s 50 m ring (rank 0 Thomas Carney stays on the cemetery point); burial per Hickock''s Wikipedia article: "Hickock and Smith were both buried in nearby Mount Muncie Cemetery in Lansing, Kansas."; Smith''s own article: "exhumed from Mount Muncie Cemetery in Lansing" (2012 DNA test); kept on fact, not reputation (FROM SAN ANTONIO (4))');

select name, '#456 inserted' as note
  from public.submissions
 where name in ('Grave of Ralph Johnstone', 'Grave of Al Christy', 'Grave of Joseph O. Shelby', 'Grave of Robert Docking', 'Grave of Richard Hickock', 'Grave of Perry Edward Smith')
   and review_note like '#456 %'
 order by name;
