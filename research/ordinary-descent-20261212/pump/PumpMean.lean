import PumpWalk
/-! Finite graph lemmas for signed max-plus ranks. -/
namespace OrdinaryDescent.Pump
variable {Q : Type} [Fintype Q] {E : Q → Q → ℤ → Prop}
def scale (Q : Type) [Fintype Q] : ℤ := (Fintype.card Q).factorial
theorem scale_pos : (0:ℤ) < scale Q := by
  unfold scale
  exact Int.natCast_pos.mpr (Nat.factorial_pos _)

def Rate (E : Q → Q → ℤ → Prop) (r : ℤ) :=
  ∃ (q : Q) (l : ℕ) (w : ℤ), Walk E q q l w ∧ 0<l ∧
    l≤Fintype.card Q ∧ scale Q*w = l*r

theorem ratio {q : Q} {n : ℕ} {w : ℤ} (p : Walk E q q n w)
    (hn : 0<n) (hb : n ≤ Fintype.card Q) :
    ∃ r, Rate E r ∧ scale Q*w=n*r := by
  obtain ⟨d,hd⟩ := Nat.dvd_factorial hn hb
  have h : scale Q*w=n*((d:ℤ)*w) := by unfold scale; rw [hd,Nat.cast_mul,mul_assoc]
  exact ⟨d*w,⟨q,n,w,p,hn,hb,h⟩,h⟩

theorem cap_rate {M : ℕ} (cost : ∀ x y w, E x y w → w ≤ M)
    {r : ℤ} (hr : Rate E r) : r ≤ scale Q*M := by
  obtain ⟨q,n,w,p,hn,_,e⟩ := hr
  have hh := mul_le_mul_of_nonneg_left (p.cap cost) (le_of_lt (scale_pos (Q:=Q)))
  apply le_of_mul_le_mul_left _ (Int.natCast_pos.mpr hn)
  rw [← e]
  convert hh using 1
  ring

theorem best {M : ℕ} (cost : ∀ x y w, E x y w → w ≤ M)
    {v : ℤ} (hv : Rate E v) :
    ∃ r, Rate E r ∧ ∀ s, Rate E s → s≤r := by
  classical
  let F (n : ℕ) := ∃ r : ℤ, Rate E r ∧ (scale Q*M-r).toNat=n
  have h : ∃ n, F n := ⟨_,v,hv,rfl⟩
  obtain ⟨r,hr,he⟩ := Nat.find_spec h
  refine ⟨r,hr,fun s hs => ?_⟩
  have hs' := cap_rate cost hs
  have hr' := cap_rate cost hr
  have hmin := Nat.find_min' h (m:=(scale Q*M-s).toNat) ⟨s,hs,rfl⟩
  omega

theorem control {M : ℕ} (cost : ∀ x y w, E x y w → w ≤ M)
    {r : ℤ} (top : ∀ s, Rate E s → s≤r)
    (n : ℕ) {x y : Q} {w : ℤ} (p : Walk E x y n w) :
    scale Q*w ≤ n*r+Fintype.card Q*(scale Q*M+r.natAbs) := by
  by_cases small : n < Fintype.card Q
  · have h1 := mul_le_mul_of_nonneg_left (p.cap cost) (le_of_lt (scale_pos (Q:=Q)))
    have h2 : -r ≤ ((-r).natAbs : ℤ) := Int.le_natAbs
    rw [Int.natAbs_neg] at h2
    have h3 := mul_le_mul_of_nonneg_left h2 (Int.natCast_nonneg n)
    have h4 := mul_le_mul_of_nonneg_right (Int.ofNat_le.mpr small.le)
      (show 0 ≤ scale Q*M+(r.natAbs:ℤ) from
        add_nonneg (mul_nonneg (le_of_lt scale_pos) (Int.natCast_nonneg _)) (Int.natCast_nonneg _))
    linarith
  obtain ⟨z,k,v,hk,hb,q,t⟩ := p.cut (by omega)
  have ih := control cost top _ t
  rw [Nat.cast_sub (by omega : k≤n)] at ih
  obtain ⟨a,ha,he⟩ := ratio q hk hb
  have hl := mul_le_mul_of_nonneg_left (top a ha) (Int.natCast_nonneg k)
  linarith
termination_by n
decreasing_by omega

#print axioms best
#print axioms control
end OrdinaryDescent.Pump
