import Budget

/-!
Exact slicing of the *ordinary* odd trajectories used in MARKED.
The index of an odd integer n is (n-1)/2, at both ends.
-/
namespace Erasure

def Gap (x g y : ℕ) : Prop := 0 < g ∧ 3*(2*x+1)+1 = 2^g*(2*y+1)

def Gaps : ℕ → List ℕ → ℕ → Prop
  | x, [], y => x = y
  | x, g::gs, y => ∃ z, Gap x g z ∧ Gaps z gs y

def cost (g : ℕ) := (g-1)/2

def budget (gs : List ℕ) := (gs.map cost).sum

theorem gap1 (x y : ℕ) :
    Gap x 1 y ↔ ∃ k, x = 1+2*k ∧ y = 2+3*k := by
  simp only [Gap, pow_one]
  constructor
  · intro h
    exact ⟨x/2, by omega, by omega⟩
  · rintro ⟨k,rfl,rfl⟩
    omega

theorem gap2 (x y : ℕ) :
    Gap x 2 y ↔ ∃ k, x = 4*k ∧ y = 3*k := by
  norm_num [Gap]
  constructor
  · intro h
    exact ⟨x/4, by omega, by omega⟩
  · rintro ⟨k,rfl,rfl⟩
    omega

theorem gap_add_two (x g y : ℕ) (hg : 0 < g) :
    Gap x (g+2) y ↔ ∃ z, x = E z ∧ Gap z g y := by
  unfold Gap E
  rw [pow_add, mul_comm (2^g), mul_assoc]
  norm_num
  constructor
  · intro h
    have he : ∃ l, 2^g*(2*y+1) = 2*l := by
      obtain ⟨j,hj⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : g ≠ 0)
      exact ⟨2^j*(2*y+1), by rw [hj,pow_succ]; ring⟩
    obtain ⟨l,hl⟩ := he
    have hx : x%4 = 2 := by omega
    exact ⟨x/4, by omega, by omega⟩
  · rintro ⟨z,rfl,h⟩
    omega

theorem gap_exists (x : ℕ) : ∃ g y, Gap x g y := by
  induction x using Nat.strongRecOn with
  | ind x ih =>
    by_cases hb : x%2=1
    · exact ⟨1,2+3*(x/2), (gap1 ..).mpr ⟨x/2, by omega, rfl⟩⟩
    by_cases ha : x%4=0
    · exact ⟨2,3*(x/4), (gap2 ..).mpr ⟨x/4, by omega, rfl⟩⟩
    obtain ⟨g,y,h⟩ := ih (x/4) (by omega)
    exact ⟨g+2,y,(gap_add_two _ _ _ h.1).mpr ⟨x/4, by unfold E; omega,h⟩⟩

theorem gap_steps {x g y : ℕ} (h : Gap x g y) :
    steps F (cost g+1) x = y ∧ erased (cost g+1) x = cost g := by
  induction g using Nat.strongRecOn generalizing x with
  | ind g ih =>
    match g with
    | 0 => exact False.elim (Nat.lt_irrefl _ h.1)
    | 1 =>
      obtain ⟨k,rfl,rfl⟩ := (gap1 ..).mp h
      change F _ = _ ∧ (0 + if _ then 1 else 0) = 0
      unfold F
      repeat' first | omega | split
    | 2 =>
      obtain ⟨k,rfl,rfl⟩ := (gap2 ..).mp h
      change F _ = _ ∧ (0 + if _ then 1 else 0) = 0
      unfold F
      repeat' first | omega | split
    | j+3 =>
      obtain ⟨z,rfl,hz⟩ := (gap_add_two _ (j+1) _ (by omega)).mp h
      have h' := ih (j+1) (by omega) hz
      have hc : cost (j+3) = cost (j+1) + 1 := by unfold cost; omega
      have he : E z % 4 = 2 := by unfold E; omega
      rw [hc, steps, erased, (branches z).2.2, ite_eq_left he, h'.1,h'.2]
      exact ⟨rfl,rfl⟩

theorem join_steps (n m x : ℕ) :
    steps F (n+m) x = steps F m (steps F n x) ∧
    erased (n+m) x = erased n x + erased m (steps F n x) := by
  induction n generalizing x with
  | zero => simp [steps, erased]
  | succ n ih =>
    rw [Nat.succ_add, steps, erased, steps, erased, (ih (F x)).1, (ih (F x)).2]
    exact ⟨rfl,by omega⟩

theorem gaps_steps {x gs y} (h : Gaps x gs y) :
    steps F (gs.length + budget gs) x = y ∧
    erased (gs.length + budget gs) x = budget gs := by
  induction gs generalizing x with
  | nil => exact ⟨h,rfl⟩
  | cons g gs ih =>
    obtain ⟨z,hg,hs⟩ := h
    have h1 := gap_steps hg
    have h2 := ih hs
    have hc : budget (g::gs) = cost g + budget gs := by simp [budget]
    rw [hc,List.length_cons,show gs.length + 1 + (cost g + budget gs) =
            cost g+1 + (gs.length + budget gs) by omega,
        (join_steps ..).1, (join_steps ..).2,h1.1,h1.2,h2.1,h2.2]
    exact ⟨rfl,rfl⟩

/-- A full odd-gap branch is one progression, with no missing outputs. -/
theorem gap_lattice (g : ℕ) (hg : 0 < g) :
    ∃ a b : ℕ, a < 2^g ∧ b < 3 ∧
      ∀ x y, Gap x g y ↔ ∃ k, x = a + 2^g*k ∧ y = b + 3*k := by
  induction g using Nat.strongRecOn with
  | ind g ih =>
    match g with
    | 0 => omega
    | 1 => exact ⟨1,2,by decide,by decide,fun x y => gap1 x y⟩
    | 2 =>
      refine ⟨0,0,by decide,by decide, fun x y => ?_⟩
      simpa using gap2 x y
    | j+3 =>
      obtain ⟨a,b,ha,hb,h⟩ := ih (j+1) (by omega) (by omega)
      have hp : 2^(j+3) = 4 * 2^(j+1) := by rw [pow_succ,pow_succ]; ring
      refine ⟨E a,b,by unfold E; omega,hb,fun x y => ?_⟩
      rw [gap_add_two _ (j+1) _ (by omega)]
      constructor
      · rintro ⟨z,rfl,hz⟩
        obtain ⟨k,rfl,hk⟩ := (h _ _).mp hz
        exact ⟨k, by rw [hp]; unfold E; ring,hk⟩
      · rintro ⟨k,rfl,hk⟩
        exact ⟨a+2^(j+1)*k,by rw [hp]; unfold E; ring,(h ..).mpr ⟨k,rfl,hk⟩⟩

end Erasure

namespace Erasure

private theorem link (s r b : ℕ) (hr : r < 2^s) (hb : b < 3) :
    ∃ i₀ j₀ : ℕ, i₀ < 2^s ∧ j₀ < 3 ∧
    ∀ i j : ℕ, b + 3*i = r + 2^s*j ↔
          ∃ k, i = i₀ + 2^s*k ∧ j = j₀ + 3*k := by
  have hco : Nat.Coprime 3 (2^s) :=
    Nat.Coprime.pow_right _ (by decide : Nat.Coprime 3 2)
  have hc : 2^s % 3 = 1 ∨ 2^s % 3 = 2 := by
    by_contra h
    have hd : 3 ∣ 2^s := Nat.dvd_of_mod_eq_zero (by omega)
    have h' := Nat.gcd_eq_left hd
    unfold Nat.Coprime at hco
    omega
  obtain ⟨j₀,hj₀,hj⟩ : ∃ j₀ : ℕ, j₀ < 3 ∧ (r+2^s*j₀)%3 = b := by
    have h1 := Nat.mul_mod (2^s) 2 3
    have h2 := Nat.add_mod r (2^s) 3
    have h3 := Nat.add_mod r (2^s*2) 3
    rcases hc with hh|hh
    · rw [hh] at h1 h2
      rw [h1] at h3
      by_cases he : r%3=b
      · exact ⟨0,by decide,by simpa⟩
      by_cases he' : (r+2^s)%3=b
      · exact ⟨1,by decide,by simpa⟩
      exact ⟨2,by decide,by omega⟩
    · rw [hh] at h1 h2
      rw [h1] at h3
      by_cases he : r%3=b
      · exact ⟨0,by decide,by simpa⟩
      by_cases he' : (r+2^s)%3=b
      · exact ⟨1,by decide,by simpa⟩
      exact ⟨2,by decide,by omega⟩
  let i₀ := (r+2^s*j₀)/3
  have eq : b + 3*i₀ = r+2^s*j₀ := by unfold i₀; omega
  have hi : i₀ < 2^s := by
    have hj' := Nat.mul_le_mul_left (2^s) (show j₀ ≤ 2 by omega)
    omega
  refine ⟨i₀,j₀,hi,hj₀,fun i j => ?_⟩
  constructor
  · intro e
    have em : r + 2^s*j₀ ≡ r + 2^s*j [MOD 3] := by
      rw [← eq,← e]
      simp [Nat.ModEq]
    have ej : j₀ ≡ j [MOD 3] :=
      Nat.ModEq.cancel_left_of_coprime hco (em.add_left_cancel' r)
    have hj' : j₀ = j%3 := by simpa [Nat.ModEq,Nat.mod_eq_of_lt hj₀] using ej
    have ej' : j = j₀ + 3*(j/3) := by omega
    refine ⟨j/3,?_,ej'⟩
    apply Nat.eq_of_mul_eq_mul_left (by decide : 0 < 3)
    have ht : b + 3*i = b + 3*(i₀+2^s*(j/3)) := by
      calc
        _ = r+2^s*(j₀ + 3*(j/3)) := by rw [e,← ej']
        _ = (r+2^s*j₀) + 3*(2^s*(j/3)) := by ring
        _ = _ := by rw [← eq]; ring
    omega
  · rintro ⟨k,rfl,rfl⟩
    calc
      _ = (b+3*i₀) + 3*(2^s*k) := by ring
      _ = _ := by rw [eq]; ring

/-- One residue class of physical starts for every word of positive gaps.
The output progression is exact in the same parameter, starting at k=0. -/
theorem gaps_lattice (gs : List ℕ) (hp : ∀ g ∈ gs, 0 < g) :
    ∃ a b : ℕ, a < 2^gs.sum ∧ ∀ x y,
       Gaps x gs y ↔ ∃ k, x = a + 2^gs.sum*k ∧ y = b + 3^gs.length*k := by
  induction gs with
  | nil =>
    refine ⟨0,0,by decide,fun x y => ?_⟩
    simp [Gaps,eq_comm]
  | cons g gs ih =>
    obtain ⟨a,b,ha,hb,hab⟩ := gap_lattice g (hp g (by simp))
    obtain ⟨r,v,hr,hrv⟩ := ih (fun g hg => hp g (by simp [hg]))
    obtain ⟨i,j,hi,_,hij⟩ := link gs.sum r b hr hb
    refine ⟨a+2^g*i,v+3^gs.length*j,?_,fun x y => ?_⟩
    · rw [List.sum_cons,pow_add]
      have hi' := Nat.mul_le_mul_left (2^g) hi
      rw [Nat.mul_succ] at hi'
      omega
    rw [Gaps,List.sum_cons,List.length_cons,pow_add,pow_succ]
    constructor
    · rintro ⟨z,hg,hs⟩
      obtain ⟨l,hx,hz⟩ := (hab ..).mp hg
      obtain ⟨m,hz',hy⟩ := (hrv ..).mp hs
      obtain ⟨k,rfl,rfl⟩ := (hij ..).mp (hz.symm.trans hz')
      exact ⟨k,by rw [hx]; ring,by rw [hy]; ring⟩
    · rintro ⟨k,hx,hy⟩
      have h := (hij (i+2^gs.sum*k) (j+3*k)).mpr ⟨k,rfl,rfl⟩
      exact ⟨_,(hab ..).mpr ⟨i+2^gs.sum*k,by rw [hx]; ring,rfl⟩,
           (hrv ..).mpr ⟨j+3*k,h,by rw [hy]; ring⟩⟩

#print axioms gap_exists
#print axioms gaps_steps
#print axioms gaps_lattice
end Erasure
