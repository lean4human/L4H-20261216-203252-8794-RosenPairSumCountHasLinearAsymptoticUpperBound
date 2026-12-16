import Mathlib

/-- Count index pairs up to index `k` and sum bound `x`, with the diagonal
included and with the pair of two zero indices excluded. -/
def rosenPrefixPairCount (a : ℕ → ℕ) (k x : ℕ) : ℕ :=
  (((Finset.range (k + 1)).product (Finset.range (k + 1))).filter
    (fun p : ℕ × ℕ => p.1 ≤ p.2 ∧ 1 ≤ p.2 ∧ a p.1 + a p.2 ≤ x)).card

/-- Stage `k` contains indices from zero to `k + 1`, inclusive. -/
noncomputable def rosenPrefix : ℕ → List ℕ
  | 0 => [0, 1]
  | k + 1 =>
      let terms := rosenPrefix k
      let nextTerm := sInf {n : ℕ |
        rosenPrefixPairCount (fun i => (terms[i]?).getD 0) (k + 1) n < n}
      terms ++ [nextTerm]

noncomputable def rosenTerm (i : ℕ) : ℕ :=
  ((rosenPrefix i)[i]?).getD 0

/-- Strict increase from zero gives `j ≤ rosenTerm j`, so the bound on
the sum also bounds both indices. -/
noncomputable def rosenPairCount (x : ℕ) : ℕ :=
  rosenPrefixPairCount rosenTerm x x

def wishpool_target_prop : Prop :=
  ∀ δ : ℝ, 0 < δ → ∃ N : ℕ, ∀ x : ℕ, N ≤ x →
    (rosenPairCount x : ℝ) ≤ (1 + δ) * (x : ℝ)
