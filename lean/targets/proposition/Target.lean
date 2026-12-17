import Mathlib

/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.

The tiling predicate adapts Erdos634.Triangle.IsCongruentTriangleTileable
from Formal Conjectures (commit 9bc65daced6ad17f08f3fada894af359ce75c38b),
via the frozen nineteen-tile and side-120 targets.
-/

private abbrev E634Triangle := Affine.Triangle ℝ (EuclideanSpace ℝ (Fin 2))

private def E634SideLengths (triangle : E634Triangle) : Multiset ℝ :=
  {dist (triangle.points 0) (triangle.points 1),
   dist (triangle.points 1) (triangle.points 2),
   dist (triangle.points 2) (triangle.points 0)}

private def E634EquilateralTileable (a b c n : ℕ) : Prop :=
  ∃ (side : ℝ) (outer : E634Triangle) (tiles : Finset E634Triangle),
    0 < side ∧
    E634SideLengths outer = ({side, side, side} : Multiset ℝ) ∧
    tiles.card = n ∧
    (∀ tile ∈ tiles,
      E634SideLengths tile = ({(a : ℝ), (b : ℝ), (c : ℝ)} : Multiset ℝ)) ∧
    (∀ first ∈ tiles, ∀ second ∈ tiles,
      first ≠ second → first.interior ∩ second.interior = ∅) ∧
    (⋃ tile ∈ tiles, tile.closedInterior) = outer.closedInterior

/-- The angle opposite the first side, given by the law of cosines. -/
private def E634OppositeAngle (opposite adjacent₁ adjacent₂ : ℝ) : ℝ :=
  Real.arccos ((adjacent₁ ^ 2 + adjacent₂ ^ 2 - opposite ^ 2) /
    (2 * adjacent₁ * adjacent₂))

/-- For a 120-degree tile, the remaining angles determine incommensurability. -/
private def E634HasIncommensurableAngles (a b c : ℕ) : Prop :=
  Irrational (E634OppositeAngle a b c / Real.pi) ∨
    Irrational (E634OppositeAngle b a c / Real.pi)

/-- The multiplier threshold displayed in Theorem 4. -/
private def E634Threshold (a b c : ℕ) : ℤ :=
  3 * Int.ceil (((c : ℝ) ^ 2 - (a : ℝ) - (b : ℝ)) / ((a : ℝ) * (b : ℝ)))

/-- Zhang's Conjecture 2 in the equilateral setting of Section 3.1,
arXiv:2512.22696v4, pp. 5–6. -/
def wishpool_target_prop : Prop :=
  ∀ a b c : ℕ,
    0 < a → 0 < b → 0 < c →
    Nat.Coprime a b → Nat.Coprime a c → Nat.Coprime b c →
    c ^ 2 = a ^ 2 + b ^ 2 + a * b →
    ¬ (a = b ∧ b = c) →
    E634HasIncommensurableAngles a b c →
    ∀ N : ℕ, E634EquilateralTileable a b c N ↔
      ∃ m : ℕ, 0 < m ∧ E634Threshold a b c ≤ (m : ℤ) ∧ N = a * b * m ^ 2
