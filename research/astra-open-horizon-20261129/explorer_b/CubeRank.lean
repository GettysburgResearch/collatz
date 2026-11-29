import Std

namespace CollatzHorizon.CubeRank

private def bit (b : Bool) : Int := if b then 1 else 0

private theorem distinctCoordinate {ι : Type} (u v : ι → Bool) (h : u ≠ v) :
    ∃ i, u i ≠ v i := by
  classical
  apply Classical.byContradiction
  intro h'
  apply h
  funext i
  exact Classical.byContradiction (fun h'' => h' ⟨i, h''⟩)

def det (u v w : Bool) (u' v' w' : Bool) : Int :=
  (bit v - bit u) * (bit w' - bit u') -
  (bit w - bit u) * (bit v' - bit u')

private theorem localMinor (u v w u' v' w' : Bool) (huv : u ≠ v)
    (h : (w = u ∧ w' ≠ u') ∨ (w = v ∧ w' ≠ v')) :
    det u v w u' v' w' = 1 ∨ det u v w u' v' w' = -1 := by
  revert huv h
  cases u <;> cases v <;> cases w <;> cases u' <;> cases v' <;> cases w' <;>
    decide

/-- Three distinct cube forms have a unimodular three-column minor
    using the common base-point column and two increment columns. -/
theorem cubeTripleMinor {ι : Type} (a b c : ι → Bool)
    (hab : a ≠ b) (hca : c ≠ a) (hcb : c ≠ b) :
    ∃ i j, det (a i) (b i) (c i) (a j) (b j) (c j) = 1 ∨
           det (a i) (b i) (c i) (a j) (b j) (c j) = -1 := by
  obtain ⟨i, hi⟩ := distinctCoordinate a b hab
  by_cases h : c i = a i
  · obtain ⟨j, hj⟩ := distinctCoordinate c a hca
    exact ⟨i, j, localMinor _ _ _ _ _ _ hi (Or.inl ⟨h, hj⟩)⟩
  · obtain ⟨j, hj⟩ := distinctCoordinate c b hcb
    have h' : c i = b i := by
      cases ha : a i <;> cases hb : b i <;> cases hc : c i <;> simp_all
    exact ⟨i, j, localMinor _ _ _ _ _ _ hi (Or.inr ⟨h', hj⟩)⟩

end CollatzHorizon.CubeRank

#print axioms CollatzHorizon.CubeRank.cubeTripleMinor
