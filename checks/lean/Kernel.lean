import Mathlib.Topology.Compactness.Compact

/-!
# Three steps in V §2.3

Passages: `def:domain-sequence-kernel` and
`pt:caratheodory-kernel-convergence`.

In the first theorem K denotes the book's closed bounded F, G n the
domains G_n, and localInclusion the neighbourhood property inherited
from the kernel. Compactness of F is an explicit hypothesis; its
Heine–Borel derivation in the complex plane is outside this file.

In the last two theorems A is the subsequence kernel, B the unit disk,
f the limiting f̃ and g the limiting φ̃. The book establishes mapsF and
mapsG before applying Schwarz's lemma; that lemma yields rightInverse.
Injectivity of f is obtained from the univalent-limit theorem and
nonconstancy. The image equalities themselves are not hypotheses.

Only these topological and set-image steps are proved. Analytic limits,
Rouché's theorem, Schwarz's lemma and the full Carathéodory theorem are
not formalized here.
-/

set_option autoImplicit false

namespace Markushevich.Kernel

/-- A compact set has a common eventual inclusion threshold when each
point has an open neighbourhood with an eventual inclusion threshold. -/
theorem compact_eventually_subset {X : Type*} [TopologicalSpace X]
    (K : Set X) (hK : IsCompact K) (G : ℕ → Set X)
    (localInclusion : ∀ x ∈ K, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∃ N : ℕ, ∀ n, N ≤ n → U ⊆ G n) :
    ∃ N : ℕ, ∀ n, N ≤ n → K ⊆ G n := by
  classical
  let Cover := {U : Set X // IsOpen U ∧ ∃ N : ℕ, ∀ n, N ≤ n → U ⊆ G n}
  have covered : K ⊆ ⋃ U : Cover, U.val := by
    intro x hx
    obtain ⟨U, hU, hxU, N, hN⟩ := localInclusion x hx
    exact Set.mem_iUnion.mpr ⟨⟨U, hU, N, hN⟩, hxU⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun U : Cover => U.val)
    (fun U => U.property.1) covered
  choose threshold thresholdSpec using fun U : Cover => U.property.2
  refine ⟨t.sup threshold, ?_⟩
  intro n hn x hx
  obtain ⟨U, hxU⟩ := Set.mem_iUnion.mp (ht hx)
  obtain ⟨hUt, hxU⟩ := Set.mem_iUnion.mp hxU
  exact thresholdSpec U n (le_trans (Finset.le_sup hUt) hn) hxU

/-- A right inverse whose values lie in A proves that f maps A onto B. -/
theorem image_eq_of_right_inverse {X Y : Type*} (A : Set X) (B : Set Y)
    (f : X → Y) (g : Y → X) (mapsF : Set.MapsTo f A B)
    (mapsG : Set.MapsTo g B A)
    (rightInverse : ∀ y ∈ B, f (g y) = y) : f '' A = B := by
  apply Set.Subset.antisymm
  · rintro y ⟨x, hx, rfl⟩
    exact mapsF hx
  · intro y hy
    exact ⟨g y, mapsG hy, rightInverse y hy⟩

/-- Injectivity of f makes the same right inverse cover all of A. -/
theorem inverse_image_eq {X Y : Type*} (A : Set X) (B : Set Y)
    (f : X → Y) (g : Y → X) (mapsF : Set.MapsTo f A B)
    (mapsG : Set.MapsTo g B A) (injectiveF : Set.InjOn f A)
    (rightInverse : ∀ y ∈ B, f (g y) = y) : g '' B = A := by
  apply Set.Subset.antisymm
  · rintro x ⟨y, hy, rfl⟩
    exact mapsG hy
  · intro x hx
    refine ⟨f x, mapsF hx, ?_⟩
    exact injectiveF (mapsG (mapsF hx)) hx (rightInverse (f x) (mapsF hx))

end Markushevich.Kernel

#print axioms Markushevich.Kernel.compact_eventually_subset
#print axioms Markushevich.Kernel.image_eq_of_right_inverse
#print axioms Markushevich.Kernel.inverse_image_eq
