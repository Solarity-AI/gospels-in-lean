/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import Scripture.Calendar.Easter
import Scripture.Calendar.Print
/-!
  The date of Easter by the 2 church rules, for every year. The rules are in `Scripture/Calendar/Easter.lean`.
-/
namespace GospelsLean
open Scripture.Calendar

/-- **Easter is always a Sunday from 22 March to 25 April**, by the Western rule in the Gregorian calendar and by the
    Eastern rule in the Julian calendar (day 22 to day 56 after the last day of February), in every year. -/
theorem easter_range (y : Nat) :
    ((Western.easter y + 1) % 7 = 0 ∧ Western.february y + 22 ≤ Western.easter y ∧ Western.easter y ≤ Western.february y + 56) ∧
    ((Eastern.easter y + 1) % 7 = 0 ∧ Eastern.february y + 22 ≤ Eastern.easter y ∧ Eastern.easter y ≤ Eastern.february y + 56) :=
  ⟨Western.easter_range y, Eastern.easter_range y⟩

/-- Weeks from the Western to the Eastern Easter. -/
def weeksApart (y : Nat) : Nat := (Eastern.easter y - Western.easter y) / 7

/-- **From 1900 to 2099 the Eastern Easter is on the same day as the Western one, or 1, 4 or 5 weeks later**, never 2 or 3 weeks. -/
theorem weeks_between : ∀ k < 200, let y := 1900 + k
    Eastern.easter y = Western.easter y ∨ Eastern.easter y = Western.easter y + 7 ∨
    Eastern.easter y = Western.easter y + 28 ∨ Eastern.easter y = Western.easter y + 35 := by decide +kernel

end GospelsLean
