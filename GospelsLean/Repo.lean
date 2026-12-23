/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import GospelsLean.generated.Topics
import GospelsLean.Easter
import GospelsLean.Eusebian
import GospelsLean.Genealogy
/-! Everything the site shows. The numbers in the tables are computed by the code the theorems are about. -/
namespace GospelsLean
open Scripture Scripture.Calendar

def easterTable : Table where
  id := "easter"
  title := "Easter by the 2 rules"
  note := "Both dates are written in the Gregorian calendar. The range from 22 March to 25 April is proven for every year, not only for the ones listed. For the Eastern date it counts in the Julian calendar: in the years listed that is 4 April to 8 May."
  columns := ["Year", "Western Easter", "Eastern Easter", "Weeks between"]
  rows := (List.range' 2026 15).map fun y =>
    [toString y, isoDate (Western.easter y), isoDate (Eastern.easter y), if weeksApart y = 0 then "0 (same day)" else toString (weeksApart y)]

def shown : Option Nat → String
  | some n => toString n
  | none => "none"

def tableNames : List (Nat × String) :=
  [(1, "All 4 Gospels"), (2, "Matthew, Mark and Luke"), (3, "Matthew, Luke and John"), (4, "Matthew, Mark and John"), (5, "Matthew and Luke"),
   (6, "Matthew and Mark"), (7, "Matthew and John"), (8, "Mark and Luke"), (9, "Luke and John"), (10, "1 Gospel only")]

def canonTable : Table where
  id := "eusebian"
  title := "The 10 tables of Eusebius"
  note := "Eusebius of Caesarea (about 260 to 340) numbered the sections of each Gospel and listed the ones that tell the same story."
  columns := ["Table", "Names sections of", "Rows"]
  rows := tableNames.map fun (c, name) => [toString c, name, toString (table c).length]

def peopleTable : Table where
  id := "generations"
  title := "The line of 41 people in Matthew 1:2-16, in 3 groups of 14"
  note := "Matthew 1:17 counts 3 times 14 generations. The line has 41 people, so 3 groups of 14 leave nobody out only when 1 person stands in 2 groups. Lean finds 2 ways, and does not say which one Matthew meant. Zerah, Tamar, Rahab, Ruth, Uriah and Mary are named beside the line. The pinned Greek writes Asaph and Amos for Asa and Amon."
  columns := ["Place", "Greek (accents removed)", "English", "Group when David stands in 2", "Group when Jechoniah stands in 2"]
  rows := (List.range 41).map fun i =>
    [toString (i + 1), Codes.toText (people.getD i []), english.getD i "", groupsOf 13 27 i, groupsOf 14 27 i]

def repo : Repo := { canon, texts, schools, topics, tables := [easterTable, canonTable, peopleTable] }

end GospelsLean
