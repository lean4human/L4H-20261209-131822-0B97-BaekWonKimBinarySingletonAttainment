import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Tactic.Ring

open scoped BigOperators

/-- The position and momentum bits at each of the `n` qubits. -/
abbrev BinaryEAWord (n : ℕ) := (Fin n → ZMod 2) × (Fin n → ZMod 2)

def binaryEASymplecticPairing {n : ℕ} (u v : BinaryEAWord n) : ZMod 2 :=
  ∑ i, (u.1 i * v.2 i + u.2 i * v.1 i)

def binaryEASymplecticForm (n : ℕ) : LinearMap.BilinForm (ZMod 2) (BinaryEAWord n) := by
  refine LinearMap.mk₂ (ZMod 2) binaryEASymplecticPairing ?_ ?_ ?_ ?_
  · intro u v w
    simp only [binaryEASymplecticPairing, Prod.fst_add, Prod.snd_add, Pi.add_apply]
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    ring
  · intro a u w
    simp only [binaryEASymplecticPairing, Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul]
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    ring
  · intro u v w
    simp only [binaryEASymplecticPairing, Prod.fst_add, Prod.snd_add, Pi.add_apply]
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    ring
  · intro a u w
    simp only [binaryEASymplecticPairing, Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul]
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    ring

def binaryEARadical {n : ℕ} (U : Submodule (ZMod 2) (BinaryEAWord n)) :
    Submodule (ZMod 2) (BinaryEAWord n) :=
  U ⊓ (binaryEASymplecticForm n).orthogonal U

/-- Symplectic weight counts sites whose pair of bits is nonzero. -/
def binaryEAWeight {n : ℕ} (v : BinaryEAWord n) : ℕ :=
  n - ((Finset.univ : Finset (Fin n)).filter fun i => (v.1 i, v.2 i) = 0).card

/-- The binary attainment question of Baek–Won–Kim, §5, p. 10. -/
def wishpool_target_prop : Prop :=
  ∃ (n : ℕ), 6 ≤ n ∧ ∃ U : Submodule (ZMod 2) (BinaryEAWord n),
    Module.finrank (ZMod 2) U = 8 ∧
    Module.finrank (ZMod 2) (binaryEARadical U) = 4 ∧
    (∀ v ∈ U, v ∉ binaryEARadical U → n - 3 ≤ binaryEAWeight v) ∧
    (∃ v ∈ U, v ∉ binaryEARadical U ∧ binaryEAWeight v = n - 3)
