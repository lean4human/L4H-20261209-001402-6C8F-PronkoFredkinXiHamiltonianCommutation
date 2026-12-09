import Mathlib

open scoped BigOperators Matrix

abbrev FredkinWord (N : ℕ) := Fin N → Fin 2
abbrev FredkinOperator (N : ℕ) := Matrix (FredkinWord N) (FredkinWord N) ℂ

/-- Site labels 0 and 1 in the one-site spin basis denote up and down. -/
def fredkinPauliZ : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, -1]

noncomputable def fredkinUp : Matrix (Fin 2) (Fin 2) ℂ :=
  (1 / 2 : ℂ) • (1 + fredkinPauliZ)

noncomputable def fredkinDown : Matrix (Fin 2) (Fin 2) ℂ :=
  (1 / 2 : ℂ) • (1 - fredkinPauliZ)

def fredkinTensor (N : ℕ) (A : Fin N → Matrix (Fin 2) (Fin 2) ℂ) :
    FredkinOperator N :=
  fun row col => ∏ j, A j (row j) (col j)

def fredkinSite (N : ℕ) (j : Fin N) (A : Matrix (Fin 2) (Fin 2) ℂ) :
    FredkinOperator N :=
  fredkinTensor N fun i => if i = j then A else 1

/-- Swap the tensor factors at j and its cyclic successor. -/
def fredkinSwap (N : ℕ) (j : Fin N) : FredkinOperator N :=
  Equiv.Perm.permMatrix ℂ
    ((Equiv.swap j (finRotate N j)).arrowCongr (Equiv.refl (Fin 2)))

noncomputable def fredkinSingletProjection (N : ℕ) (j : Fin N) :
    FredkinOperator N :=
  (1 / 2 : ℂ) • (1 - fredkinSwap N j)

/-- The periodic three-site density in (2.2). -/
noncomputable def fredkinDensity (N : ℕ) (j : Fin N) : FredkinOperator N :=
  fredkinSite N j fredkinUp * fredkinSingletProjection N (finRotate N j) +
    fredkinSingletProjection N j *
      fredkinSite N (finRotate N (finRotate N j)) fredkinDown

/-- The periodic Fredkin Hamiltonian in (2.3). -/
noncomputable def fredkinHamiltonian (N : ℕ) : FredkinOperator N :=
  ∑ j, fredkinDensity N j

def fredkinPrefixHeight {N : ℕ} (w : FredkinWord N) (i : ℕ) : ℤ :=
  ∑ j ∈ Finset.univ.filter (fun j : Fin N => j.val < i), if w j = 0 then 1 else -1

/-- Start at a, stay nonnegative, touch zero, and finish at b. -/
def fredkinDyckClass (N a b : ℕ) (w : FredkinWord N) : Prop :=
  (∀ i ≤ N, 0 ≤ (a : ℤ) + fredkinPrefixHeight w i) ∧
    (∃ i ≤ N, (a : ℤ) + fredkinPrefixHeight w i = 0) ∧
    (a : ℤ) + fredkinPrefixHeight w N = b

open Classical in
/-- The signed sum of the projectors onto the balanced Dyck classes in (4.1). -/
noncomputable def fredkinXi (N : ℕ) : FredkinOperator N :=
  ∑ k ∈ Finset.range (N / 2 + 1), (-1 : ℂ) ^ k •
    ∑ w ∈ Finset.univ.filter (fredkinDyckClass N k k),
      fredkinTensor N fun j => if w j = 0 then fredkinUp else fredkinDown

/-- First displayed relation after (4.1), for even chains with distinct local sites. -/
def wishpool_target_prop : Prop :=
  ∀ N : ℕ, 3 ≤ N → Even N →
    fredkinXi N * fredkinHamiltonian N = fredkinHamiltonian N * fredkinXi N
