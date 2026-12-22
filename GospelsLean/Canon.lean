/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
/-! 1 row of the tables of Eusebius: the same story in up to 4 Gospels, by the numbers of the old sections. -/
namespace GospelsLean

structure Row where
  canon   : Nat
  matthew : Option Nat
  mark    : Option Nat
  luke    : Option Nat
  john    : Option Nat
  deriving DecidableEq, Repr

end GospelsLean
