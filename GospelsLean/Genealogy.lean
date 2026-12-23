/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import GospelsLean.generated.Matthew1
/-!
  The generations of Matthew 1:2-16, read by Lean from the letters of the pinned Greek text.

  Verse 17 counts 14 generations from Abraham to David, 14 from David to the exile to Babylon, and 14 from the
  exile to Christ. The line in the verses before it has 41 people, so 1 person stands in 2 of the 3 groups. Lean
  finds every way to do that. It does not say which way Matthew meant.

  The verses also name 6 people beside the line, who are not counted here: Zerah, Tamar, Rahab, Ruth, Uriah and Mary.
-/
namespace GospelsLean
open Scripture

abbrev Word := List Nat

/-- A Greek letter, with or without accents. The marks of the edition and the commas are not letters. -/
def isLetter (c : Nat) : Bool := (Nat.ble 913 c && Nat.ble c 1023) || (Nat.ble 7936 c && Nat.ble c 8191) || (Nat.ble 902 c && Nat.ble c 911 && !Nat.beq c 903)

def plain (c : Nat) : Nat := ((accents.find? fun a => Nat.beq a.1 c).map (·.2)).getD c

/-- 1 letter in front of the words already read; a space (32) starts a new word. -/
def addLetter (c : Nat) : List Word → List Word
  | [] => [[plain c]]
  | w :: ws => if Nat.beq c 32 then [] :: w :: ws else if isLetter c then (plain c :: w) :: ws else w :: ws

/-- The words of a verse, with accents, commas and edition marks removed. -/
def words (verse : Codes) : List Word := (verse.foldr addLetter [[]]).filter (!·.isEmpty)

def fathered : Word := [949, 947, 949, 957, 957, 951, 963, 949, 957]
def wasBorn : Word := [949, 947, 949, 957, 957, 951, 952, 951]
def and' : Word := [948, 949]
def the : Word := [964, 959, 957]

/-- What the 4 words above are, in letters. -/
theorem the_words : [fathered, wasBorn, and', the].map Codes.toText = ["εγεννησεν", "εγεννηθη", "δε", "τον"] := by decide +kernel

/-- Every "A fathered B" of the words, as the pair (A, B): A stands before the verb (and before a "δε"), B after "τον".
    Of 2 sons ("Perez and Zerah") B is the 1st. -/
def pairs : List Word → List (Word × Word)
  | a :: b :: v :: t :: c :: rest =>
    if v == fathered && t == the then ((if b == and' then a else b), c) :: pairs (b :: v :: t :: c :: rest)
    else pairs (b :: v :: t :: c :: rest)
  | _ => []

/-- All of Matthew 1:2-16. The empty word in front gives the 1st name of a verse a word before it. -/
def begettings : List (Word × Word) := matthew1.flatMap fun v => pairs ([] :: words v)

/-- The same name in 2 grammatical cases: equal, or equal after the last letter of 1 or both is dropped. -/
def sameName (a b : Word) : Bool := a == b || a.dropLast == b || a == b.dropLast || a.dropLast == b.dropLast

/-- "of whom was born Jesus": the word after the verb of verse 16. -/
def born : List Word := matthew1.flatMap fun v => ((words v).dropWhile (· != wasBorn)).tail.take 1

/-- The people of the line, in order: every father, the last son, and the one who "was born". -/
def people : List Word := begettings.map (·.1) ++ (begettings.getLast?.map (·.2)).toList ++ born

/-- **39 times "fathered", and each time the 1st son named is the next father**, down to Joseph. With Jesus the line
    has 41 people. -/
theorem one_line :
    begettings.length = 39 ∧
    (begettings.zip begettings.tail).all (fun p => sameName p.1.2 p.2.1) = true ∧
    people.length = 41 := by decide +kernel

/-- The names at the ends of the groups, by their places from 0. -/
theorem named_places :
    ([0, 13, 14, 26, 27, 39, 40].map fun i => Codes.toText (people.getD i [])) =
      ["Αβρααμ", "Δαυιδ", "Σολομων", "Ιωσιας", "Ιεχονιας", "Ιωσηφ", "Ιησους"] := by decide +kernel

/-- 3 groups of 14 neighbours in the line, in order: the 1st starts at place 0, the 2nd at `a`, the 3rd at `b`.
    They stay inside the line and leave nobody out. Nothing else is asked. -/
def Grouping (a b : Nat) : Prop :=
  a ≤ b ∧ b + 14 ≤ people.length ∧ ∀ i < people.length, i < 14 ∨ (a ≤ i ∧ i < a + 14) ∨ (b ≤ i ∧ i < b + 14)

/-- The 2nd group starts at place 13 or 14 and the 3rd at place 27, counted from 0. -/
theorem groupings (a b : Nat) : Grouping a b ↔ (a = 13 ∧ b = 27) ∨ (a = 14 ∧ b = 27) := by
  unfold Grouping
  rw [one_line.2.2]
  constructor
  · intro ⟨_, inside, all⟩
    have := all 14 (by omega)
    have := all 26 (by omega)
    have := all 40 (by omega)
    omega
  · intro h
    exact ⟨by omega, by omega, fun i _ => by omega⟩

/-- **3 groups of 14 neighbours that leave nobody out fit the line of 41 in exactly 2 ways.** 1 person stands in
    2 groups: with the 2nd group from place 13 on it is David, with the 2nd group from place 14 on it is Jechoniah,
    who stands at place 27. -/
theorem three_times_fourteen :
    people.length = 41 ∧
    (∀ a b, Grouping a b ↔ (a = 13 ∧ b = 27) ∨ (a = 14 ∧ b = 27)) ∧
    ([13, 27].map fun i => Codes.toText (people.getD i [])) = ["Δαυιδ", "Ιεχονιας"] :=
  ⟨one_line.2.2, groupings, by decide +kernel⟩

/-- The names as the World English Bible writes them. -/
def english : List String :=
  ["Abraham", "Isaac", "Jacob", "Judah", "Perez", "Hezron", "Ram", "Amminadab", "Nahshon", "Salmon", "Boaz", "Obed", "Jesse",
   "David", "Solomon", "Rehoboam", "Abijah", "Asa", "Jehoshaphat", "Joram", "Uzziah", "Jotham", "Ahaz", "Hezekiah", "Manasseh",
   "Amon", "Josiah", "Jechoniah", "Shealtiel", "Zerubbabel", "Abiud", "Eliakim", "Azor", "Zadok", "Achim", "Eliud", "Eleazar",
   "Matthan", "Jacob", "Joseph", "Jesus"]

theorem english_length : english.length = people.length := by decide +kernel

/-- The groups that hold place `i` when the 2nd group starts at `a` and the 3rd at `b`. -/
def groupsOf (a b i : Nat) : String :=
  " and ".intercalate (([(0, "1"), (a, "2"), (b, "3")].filter fun g => g.1 ≤ i && i < g.1 + 14).map (·.2))

end GospelsLean
