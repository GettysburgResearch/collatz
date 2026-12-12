import Std

/-!
Numerators in a positive rational Collatz trajectory. At assigned
level r+1 the numerator p is odd. The first gap is a ≥ 1 exactly
when p+3^r = 2^a z with z odd. No coprimality with three is needed.
-/
namespace Transition

def shift (l : Nat) : List Nat → Nat
  | [] => 0
  | a::g => 3^(l+g.length) + 2^a * shift l g

def pos (g : List Nat) := ∀ i ∈ g, 0 < i

def travel (l p z : Nat) : List Nat → Prop
  | [] => p = z ∧ p%2=1
  | a::g => p%2=1 ∧ 0<a ∧ ∃ u, u%2=1 ∧
      p+3^(l+g.length) = 2^a*u ∧ travel l u z g

theorem low (l : Nat) (g : List Nat) (h : pos g) (ne : g≠[]) :
    shift l g % 2 = 1 := by
  cases g with
  | nil => contradiction
  | cons a g =>
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt (h a (by simp)))
    have b (n : Nat) : 3^n % 2 = 1 := by
      induction n with
      | zero => rfl
      | succ i ih => rw [Nat.pow_succ]; omega
    rw [shift,Nat.pow_succ,Nat.mul_right_comm (2^j)]
    have := b (l+g.length)
    omega

theorem realize (l p z : Nat) (g : List Nat) (h : pos g)
    (hz : z%2=1) (e : p+shift l g=2^g.sum*z) : travel l p z g := by
  induction g generalizing p with
  | nil =>
    simp only [shift,List.sum_nil,Nat.pow_zero,Nat.one_mul,Nat.add_zero] at e
    exact ⟨e,e.symm ▸ hz⟩
  | cons a g ih =>
    have hg : pos g := fun i hi => h i (by simp [hi])
    have ha := h a (by simp)
    rw [List.sum_cons,Nat.pow_add,shift,Nat.mul_assoc] at e
    have ht : shift l g ≤ 2^g.sum*z := by
      apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos (by decide : 0<2) : 0<2^a)
      exact Nat.le_trans (Nat.le_add_left _ _) (Nat.le_trans (Nat.le_add_left _ _) (Nat.le_of_eq e))
    let u := 2^g.sum*z-shift l g
    have eq : u+shift l g=2^g.sum*z := Nat.sub_add_cancel ht
    have step : p+3^(l+g.length)=2^a*u := by
      rw [←eq,Nat.mul_add] at e
      omega
    have up : u%2=1 := by
      cases g with
      | nil => simp [u,shift,hz]
      | cons i r =>
        have w := low l (i::r) hg (by simp)
        have m : 0<(i::r).sum := by
          have := hg i (by simp)
          simp;omega
        obtain ⟨k,hk⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt m)
        rw [hk,Nat.pow_succ,Nat.mul_right_comm] at eq
        omega
    have pp : p%2=1 := by
      have w := low l (a::g) h (by simp)
      rw [shift] at w
      obtain ⟨k,hk⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt ha)
      rw [hk,Nat.pow_succ,Nat.mul_right_comm] at step
      rw [hk,Nat.pow_succ,Nat.mul_right_comm] at w
      omega
    exact ⟨pp,ha,u,up,step,ih u hg eq⟩

theorem gap_unique {a b u v : Nat} (hu : u%2=1) (hv : v%2=1)
    (e : 2^a*u=2^b*v) : a=b ∧ u=v := by
  have order (a b u v : Nat) (hu : u%2=1) (h : 2^a*u=2^b*v) : b≤a := by
    apply Nat.le_of_not_gt
    intro lt
    obtain ⟨k,ek⟩ := Nat.exists_eq_add_of_le lt
    rw [ek,Nat.pow_add,Nat.pow_succ,Nat.mul_assoc,Nat.mul_assoc] at h
    have := Nat.eq_of_mul_eq_mul_left (Nat.pow_pos (by decide : 0<2)) h
    omega
  have h1 := order _ _ _ _ hu e
  have h2 := order _ _ _ _ hv e.symm
  have he : a=b := by omega
  rw [he] at e
  exact ⟨he,Nat.eq_of_mul_eq_mul_left (Nat.pow_pos (by decide : 0<2)) e⟩

theorem separated {l p z y : Nat} {g h : List Nat}
    (u : travel l p z g) (v : travel l p y h) (e : g.length=h.length) :
    g=h ∧ z=y := by
  induction g generalizing p h with
  | nil =>
    have : h=[] := by simpa using e.symm
    subst h
    simp only [travel] at u v
    exact ⟨rfl,u.1.symm.trans v.1⟩
  | cons a g ih =>
    cases h with
    | nil => simp at e
    | cons b h =>
      have len := Nat.succ.inj e
      obtain ⟨_,_,s,hs,es,us⟩ := u
      obtain ⟨_,_,t,ht,et,vt⟩ := v
      rw [len] at es
      obtain ⟨rfl,rfl⟩ := gap_unique hs ht (es.symm.trans et)
      obtain ⟨rfl,rfl⟩ := ih us vt len
      exact ⟨rfl,rfl⟩

end Transition
#print axioms Transition.low
#print axioms Transition.realize
#print axioms Transition.gap_unique
#print axioms Transition.separated
