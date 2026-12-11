import Mathlib

private def bruhatSwap (u : List Nat) (p : Nat × Nat) : List Nat :=
  (u.set p.1 (u.getD p.2 0)).set p.2 (u.getD p.1 0)

private def IsBruhatCover (u : List Nat) (p : Nat × Nat) : Prop :=
  p.1 < p.2 ∧ p.2 < u.length ∧ u.getD p.1 0 < u.getD p.2 0 ∧
    ∀ k, p.1 < k → k < p.2 → ¬ (u.getD p.1 0 < u.getD k 0 ∧ u.getD k 0 < u.getD p.2 0)

private inductive BruhatChain : List Nat → List Nat → List (Nat × Nat) → Prop where
  | nil (u : List Nat) : BruhatChain u u []
  | cons {u w : List Nat} {p : Nat × Nat} {tail : List (Nat × Nat)} :
      IsBruhatCover u p → BruhatChain (bruhatSwap u p) w tail → BruhatChain u w (p :: tail)

private def chainHasMonomial (n : Nat) : List (Nat × Nat) → List Nat → Prop
  | [], m => m = List.replicate (n - 1) 0
  | p :: tail, m => ∃ k, p.1 ≤ k ∧ k < p.2 ∧
      ∃ e, chainHasMonomial n tail e ∧ m = e.modify k (· + 1)

private def IsBadBruhatPair (n : Nat) (u w : List Nat) : Prop :=
  (∃ c, BruhatChain u w c) ∧
    ¬ ∃ c, BruhatChain u w c ∧
      ∀ m, chainHasMonomial n c m ↔ ∃ d, BruhatChain u w d ∧ chainHasMonomial n d m

private def IsBadBruhatPermutation (n : Nat) (w : List Nat) : Prop :=
  ∃ u : List Nat, u.Perm (List.range' 1 n) ∧ IsBadBruhatPair n u w

private def ContainsPermutationPattern (k n : Nat) (pat w : List Nat) : Prop :=
  ∃ positions : Fin k → Fin n, StrictMono positions ∧
    ∀ i j : Fin k, pat.getD i.val 0 < pat.getD j.val 0 ↔
      w.getD (positions i).val 0 < w.getD (positions j).val 0

def wishpool_target_prop : Prop :=
  ∀ (k n : Nat) (pat w : List Nat),
    pat.Perm (List.range' 1 k) → w.Perm (List.range' 1 n) →
    ContainsPermutationPattern k n pat w → IsBadBruhatPermutation k pat →
    IsBadBruhatPermutation n w
