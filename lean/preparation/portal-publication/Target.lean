import Mathlib

def wishpool_target_prop : Prop :=
  let encode := fun (n : ℕ) (π : Equiv.Perm (Fin n)) =>
    (n, List.ofFn (fun i : Fin n => (π i).val))
  let admissible := fun (n : ℕ) (π : Equiv.Perm (Fin n)) =>
    ∀ a b : Fin n, a.val % 2 = 0 → b.val = a.val + 1 →
      ∀ t : ℕ, 0 < t → t ≤ n →
        (∀ s : ℕ, 0 < s → s < t → b < Function.iterate (fun x => π x) s a) →
        Function.iterate (fun x => π x) t a ≠ b
  let cycleCount := fun (n : ℕ) (π : Equiv.Perm (Fin n)) =>
    ((Finset.univ : Finset (Fin n)).filter (fun a =>
      ∀ t : Fin (n + 1), a ≤ Function.iterate (fun x => π x) t.val a)).card
  ∃ (forward backward : ℕ × List ℕ → List ℕ)
      (statistic : ℕ × List ℕ → ℕ),
    Computable forward ∧ Computable backward ∧ Computable statistic ∧
      ∀ n : ℕ,
        (∀ π : Equiv.Perm (Fin n), Odd (orderOf π) →
          ∃ ρ : Equiv.Perm (Fin n),
            admissible n ρ ∧
              forward (encode n π) = (encode n ρ).2 ∧
              backward (encode n ρ) = (encode n π).2 ∧
              statistic (encode n π) = cycleCount n ρ) ∧
        (∀ ρ : Equiv.Perm (Fin n), admissible n ρ →
          ∃ π : Equiv.Perm (Fin n),
            Odd (orderOf π) ∧
              backward (encode n ρ) = (encode n π).2 ∧
              forward (encode n π) = (encode n ρ).2)
