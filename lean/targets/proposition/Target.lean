import Mathlib

/-- The pattern occurs when a strictly increasing choice of its ranks gives a sublist. -/
def RotationWilf.occurs (q p : List ℕ) : Prop :=
  let m := q.foldr max 0
  ∃ values : ℕ → ℕ,
    (∀ i, 1 ≤ i → i < m → values i < values (i + 1)) ∧
    (∀ i, 1 ≤ i → i ≤ m → values i ∈ p) ∧
    (q.map values).Sublist p

/-- The permutations of [n] whose left shifts by 0 through k - 1 all avoid q. -/
def RotationWilf.avoiders (n k : ℕ) (q : List ℕ) : Set (List ℕ) :=
  {p | p.Perm (List.range' 1 n) ∧ ∀ i < k, ¬ RotationWilf.occurs q (p.rotate i)}

def RotationWilf.equivalent (k : ℕ) (q s : List ℕ) : Prop :=
  ∀ n, k ≤ n → (RotationWilf.avoiders n k q).ncard = (RotationWilf.avoiders n k s).ncard

def RotationWilf.complement (q : List ℕ) : List ℕ :=
  q.map fun x => 5 - x

def RotationWilf.orbit (q : List ℕ) : Set (List ℕ) :=
  {q, RotationWilf.complement q, q.reverse, RotationWilf.complement q.reverse}

/-- Open Question 6.1 in its equivalent complement and reverse orbit formulation. -/
def wishpool_target_prop : Prop :=
  ∀ k, 4 ≤ k → ∀ q s : List ℕ, q.Perm [1, 2, 3, 4] → s.Perm [1, 2, 3, 4] →
    (RotationWilf.equivalent k q s ↔ s ∈ RotationWilf.orbit q)
