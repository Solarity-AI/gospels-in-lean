/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import GospelsLean.generated.Canons
/-!
  The 10 tables (canons) of Eusebius of Caesarea. He cut each Gospel into numbered sections and listed
  which sections tell the same story: table 1 for all 4 Gospels, tables 2 to 9 for 3 or 2 of them, and
  table 10 for what stands in 1 Gospel only.

  Lean checks the tables as Kevin P. Edgecomb's public-domain copy gives them, which follows the Nestle-Aland
  edition. It does not check a manuscript. `data/SOURCES.md` says which exceptions are slips of that copy.
-/
namespace GospelsLean

/-- Which Gospels a row names: Matthew, Mark, Luke, John. -/
def Row.names (r : Row) : List Bool := [r.matthew.isSome, r.mark.isSome, r.luke.isSome, r.john.isSome]

/-- The Gospels each table is for. Table 10 has 4 lists of 1 Gospel each. -/
def allowed : Nat → List (List Bool)
  | 1 => [[true, true, true, true]]
  | 2 => [[true, true, true, false]]
  | 3 => [[true, false, true, true]]
  | 4 => [[true, true, false, true]]
  | 5 => [[true, false, true, false]]
  | 6 => [[true, true, false, false]]
  | 7 => [[true, false, false, true]]
  | 8 => [[false, true, true, false]]
  | 9 => [[false, false, true, true]]
  | 10 => [[true, false, false, false], [false, true, false, false], [false, false, true, false], [false, false, false, true]]
  | _ => []

/-- **Every row names exactly the Gospels its table is for.** -/
theorem rows_fit_their_table : canonRows.all (fun r => (allowed r.canon).contains r.names) = true := by decide +kernel

/-- The rows of tables 1 to 10, and together. -/
theorem row_counts :
    ((List.range' 1 10).map fun c => (canonRows.filter (·.canon == c)).length) = [73, 111, 22, 25, 82, 47, 7, 13, 21, 249] ∧
    canonRows.length = 650 := by decide +kernel

/-- The rows of 1 table. -/
def table (c : Nat) : List Row := canonRows.filter (·.canon == c)

/-- The sections that rows name, as 1 number: its binary digit `k` is 1 when a row names section `k`.
    The Lean kernel compares such numbers fast; `digits_are_sections` says what they mean. -/
def digits (f : Row → Option Nat) : List Row → Nat
  | [] => 0
  | r :: rs => (match f r with | some k => 2 ^ k | none => 0) ||| digits f rs

theorem digits_are_sections (f : Row → Option Nat) (rows : List Row) (k : Nat) :
    (digits f rows).testBit k = rows.any (fun r => f r == some k) := by
  induction rows with
  | nil => simp [digits]
  | cons r rs ih =>
    simp only [digits, Nat.testBit_or, ih, List.any_cons]
    congr 1
    cases h : f r with
    | none => simp
    | some j => by_cases e : j = k <;> simp [e]

/-- Every number from 1 to `n`, without the 1 left out. -/
def upTo (n left : Nat) : Nat := 2 ^ (n + 1) - 2 - (if left = 0 then 0 else 2 ^ left)

theorem all_digits :
    digits Row.matthew canonRows = upTo 355 25 ∧ digits Row.mark canonRows = upTo 233 0 ∧
    digits Row.luke canonRows = upTo 342 0 ∧ digits Row.john canonRows = upTo 232 17 := by decide +kernel

/-- A row names section `k` of the Gospel `f`. -/
def Named (f : Row → Option Nat) (k : Nat) : Prop := canonRows.any (fun r => f r == some k) = true

theorem named_of_digits {f : Row → Option Nat} {n left : Nat} (h : digits f canonRows = upTo n left)
    (hr : ((List.range (n + 1)).all fun k => (upTo n left).testBit k == (Nat.ble 1 k && !Nat.beq k left)) = true) (k : Nat) :
    Named f k ↔ 1 ≤ k ∧ k ≤ n ∧ k ≠ left := by
  unfold Named
  rw [← digits_are_sections, h]
  by_cases hk : k < n + 1
  · have := List.all_eq_true.mp hr k (List.mem_range.mpr hk)
    simp only [beq_iff_eq] at this
    rw [this]
    have e : (Nat.ble 1 k && !Nat.beq k left) = true ↔ 1 ≤ k ∧ ¬k = left := by
      rw [Bool.and_eq_true, Nat.ble_eq, Bool.not_eq_true', ← Bool.not_eq_true, Nat.beq_eq]
    rw [e]
    omega
  · have small : upTo n left < 2 ^ k := by
      have a : 2 ^ (n + 1) ≤ 2 ^ k := Nat.pow_le_pow_right (by decide) (by omega)
      have b : 2 ^ (n + 1) ≥ 2 := by have := Nat.pow_le_pow_right (n := 2) (by decide) (show 1 ≤ n + 1 by omega); omega
      unfold upTo; omega
    rw [Nat.testBit_lt_two_pow small]
    constructor
    · intro h; cases h
    · omega

/-- **All sections are in the tables, and no others**: 355 of Matthew, 233 of Mark, 342 of Luke and 232 of John, except
    Matthew 25 and John 17, which this copy leaves out. -/
theorem sections_covered (k : Nat) :
    (Named Row.matthew k ↔ 1 ≤ k ∧ k ≤ 355 ∧ k ≠ 25) ∧ (Named Row.mark k ↔ 1 ≤ k ∧ k ≤ 233) ∧
    (Named Row.luke k ↔ 1 ≤ k ∧ k ≤ 342) ∧ (Named Row.john k ↔ 1 ≤ k ∧ k ≤ 232 ∧ k ≠ 17) := by
  obtain ⟨a, b, c, d⟩ := all_digits
  refine ⟨named_of_digits a (by decide +kernel) k, ?_, ?_, named_of_digits d (by decide +kernel) k⟩
  · rw [named_of_digits b (by decide +kernel) k]; omega
  · rw [named_of_digits c (by decide +kernel) k]; omega

/-- The pairs of different tables that name the same section, with the digits of the sections they share. -/
def sharedSections (f : Row → Option Nat) : List (Nat × Nat × Nat) :=
  (List.range' 1 10).flatMap fun c => (List.range' (c + 1) (10 - c)).filterMap fun d =>
    match digits f (table c) &&& digits f (table d) with
    | 0 => none
    | both => some (c, d, both)

/-- **Each section stands in 1 table only**, with 2 exceptions: Matthew 24 (tables 5 and 10) and John 98 (tables 1 and 4). -/
theorem one_table_each :
    sharedSections Row.matthew = [(5, 10, 2 ^ 24)] ∧ sharedSections Row.mark = [] ∧
    sharedSections Row.luke = [] ∧ sharedSections Row.john = [(1, 4, 2 ^ 98)] := by decide +kernel

end GospelsLean
