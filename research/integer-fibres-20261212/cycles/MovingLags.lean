import EntropyLags
import HalfEntropy

/-! Finite grid and entropy estimates used in MovingLags.md. -/
namespace MovingLags
open PolynomialPackets

/-- Invertibility modulo three of the restriction to four lattice points. -/
theorem grid_invert (x y z w : ℤ) (h0 : 3 ∣ x+z) (h1 : 3 ∣ x+y)
    (h2 : 3 ∣ x+2*y) (h3 : 3 ∣ z-w) :
    3 ∣ x ∧ 3 ∣ y ∧ 3 ∣ z ∧ 3 ∣ w := by omega

/-- The substitution of the time translate on an overlapping row. -/
theorem shear (x y z w U V W Z L : ℚ)
    (h₁ : U*V=L) (h₂ : W*Z=L) (j k : ℕ) :
    L^k*((x+j*y)*U^j+(z+j*w)*W^j) =
    (x+((j+k:ℕ)- (k:ℚ))*y)*U^(j+k)*V^k +
    (z+((j+k:ℕ)- (k:ℚ))*w)*W^(j+k)*Z^k := by
  push_cast
  rw [add_sub_cancel_right,pow_add,pow_add,mul_add]
  congr 1
  · rw [← h₁,mul_pow]; ring
  · rw [← h₂,mul_pow]; ring

/-- Five trits suffice to suppress a linear trend on either axis. -/
theorem suppress {M : ℕ} (P : Pairs 5 M) (size : 64 ≤ M)
    (x y : ℤ) (model : ∀ i < M, (3:ℤ)^5 ∣ P.D 0 i - (x+i*y)) :
    9 ∣ y := by
  by_contra bad
  obtain ⟨a,ha,Y,hy,hY⟩ : ∃ a : ℕ, a ≤ 1 ∧ ∃ Y : ℤ,
      y=3^a*Y ∧ ¬3 ∣ Y := by
    by_cases h : 3 ∣ y
    · obtain ⟨Y,hY⟩ := h
      exact ⟨1,by decide,Y,by simpa using hY,by omega⟩
    · exact ⟨0,by decide,y,by simp,h⟩
  obtain ⟨b,hb,h1,h2⟩ := P.triangle a (by omega)
  let J (i : Fin 8) := 3^b*i.val
  have good (i : Fin 8) : J i < M := by
    have hp : (3:ℕ)^b ≤ 9 := Nat.pow_le_pow_right (by decide) hb
    have h := Nat.mul_le_mul hp (show i.val ≤ 7 by omega)
    unfold J
    omega
  refine P.no_eight (by omega) h1 h2 J good ?_
  intro i j hij
  apply EntropyLags.change_representatives (by omega : a+b+2 ≤ 5)
    _ (model _ (good j)) (model _ (good i))
  refine ⟨(j.val-(i.val:ℤ))*Y,?_,?_⟩
  · unfold J
    push_cast
    rw [hy,pow_add]
    ring
  · have hv : (j.val-(i.val:ℤ))=1 ∨ (j.val-(i.val:ℤ))=2 ∨
        (j.val-(i.val:ℤ))=3 ∨ (j.val-(i.val:ℤ))=4 ∨ (j.val-(i.val:ℤ))=5 ∨
        (j.val-(i.val:ℤ))=6 ∨ (j.val-(i.val:ℤ))=7 := by omega
    rcases hv with h|h|h|h|h|h|h <;> rw [h] <;> omega

/-- If both arms and the corner are constant on each of two launches,
the common difference at the corner must vanish. -/
theorem corner (x y : ℤ) (a : ℕ) (h : a=3 ∨ a=9)
    (hx : (a:ℤ) ∣ (x+y)-x) (hy : (a:ℤ) ∣ (x+y)-y) :
    (a:ℤ) ∣ x ∧ (a:ℤ) ∣ y ∧ (a:ℤ) ∣ x+y := by
  rcases h with rfl|rfl <;> norm_num at * <;> omega

noncomputable def Hb (x : ℝ) :=
  (-(x*Real.log x)- (1-x)*Real.log (1-x))/Real.log 2

theorem Hb_symm (x : ℝ) : Hb (1-x) = Hb x := by
  unfold Hb
  rw [sub_sub_cancel]
  ring

open Finset
/-- Binary entropy and the exact power tests for tangent intercepts. -/
theorem tangent (x : ℝ) (hx : 0 ≤ x) (hx' : x ≤ 1)
    (i B : ℕ) (check : (2^i+1)^1000 ≤ (2^i)^1000 * (2:ℕ)^B) :
    Hb x ≤ i*x + B/1000 := by
  let a := (2:ℝ)^i
  have ha : 0 < a := by unfold a; positivity
  have hc : 0 < a+1 := by positivity
  let p (b : Bool) := if b then x else 1-x
  let q (b : Bool) := if b then 1/(a+1) else a/(a+1)
  have h := HalfEntropy.gibbs {true,false} p q
    (by intro j _; cases j <;> simp [p,hx,hx'])
    (by intro j _; cases j <;> simp [q] <;> positivity)
    (by simp [p]) (by simp [q]; rw [← one_div,← add_div,add_comm,div_self hc.ne'])
  simp only [sum_insert (by simp : true ∉ ({false} : Finset Bool)), sum_singleton] at h
  simp [p,q, Real.log_div ha.ne' hc.ne'] at h
  have ch : (a+1)^1000 ≤ a^1000 * (2:ℝ)^B := by
    unfold a
    exact_mod_cast check
  have hh := Real.log_le_log (by positivity) ch
  rw [Real.log_mul (by positivity) (by positivity), Real.log_pow,
    Real.log_pow,Real.log_pow] at hh
  have hw : Real.log a = i * Real.log 2 := Real.log_pow 2 i
  have hg : 0 < Real.log 2 := Real.log_pos (by norm_num)
  unfold Hb
  apply (div_le_iff₀ hg).mpr
  rw [hw] at h
  rw [Real.log_pow] at hh
  norm_num at hh
  linarith


/-- An affine function attains an upper bound at one endpoint. -/
private lemma line {c d a b t T : ℝ} (lo : a ≤ t) (hi : t ≤ b)
    (h₁ : c*a + d ≤ T) (h₂ : c*b + d ≤ T) : c*t+d ≤ T := by
  rcases le_total c 0 with hc|hc
  · exact le_trans (add_le_add_left (mul_le_mul_of_nonpos_left lo hc) _) h₁
  · exact le_trans (add_le_add_left (mul_le_mul_of_nonneg_left hi hc) _) h₂

private theorem rect (x y α β A B g T : ℝ)
    (hx : 0 ≤ x) (hx' : x ≤ 1-α)
    (hy : α ≤ y) (hy' : y ≤ β)
    (i j : ℝ)
    (tx : Hb x ≤ i*x + A) (ty : Hb y ≤ j*y + B)
    (lo : (j-3*g)*α + (A+B) ≤ T)
    (hi : (j-3*g)*β + (A+B) ≤ T)
    (lo' : (j-3*g+9*g*(1-α))*α + ((i-6*g)*(1-α)+A+B) ≤ T)
    (hi' : (j-3*g+9*g*(1-α))*β + ((i-6*g)*(1-α)+A+B) ≤ T) :
    Hb x + Hb y - g*(6*x+3*y-9*x*y) ≤ T := by
  have left := line hy hy' lo hi
  have right := line hy hy' lo' hi'
  have hh : (i-6*g+9*g*y)*x + ((j-3*g)*y+A+B) ≤ T :=
    line hx hx' (by linarith only [left]) (by linarith only [right])
  linarith only [tx,ty,hh]

private theorem facts (x : ℝ) (lo : 0 ≤ x) (hi : x ≤ 1) :
    Hb x ≤ 0*x + 1000/1000 ∧ Hb x ≤ 1*x + 585/1000 ∧
    Hb x ≤ 2*x + 322/1000 ∧ Hb x ≤ 3*x + 170/1000 ∧
    Hb x ≤ 4*x + 88/1000 ∧ Hb x ≤ 5*x + 45/1000 ∧
    Hb x ≤ 8*x + 6/1000 := by
  have h := tangent x lo hi
  have a0 := h 0 1000 (by decide +kernel)
  have a1 := h 1 585 (by decide +kernel)
  have a2 := h 2 322 (by decide +kernel)
  have a3 := h 3 170 (by decide +kernel)
  have a4 := h 4 88 (by decide +kernel)
  have a5 := h 5 45 (by decide +kernel)
  have a8 := h 8 6 (by decide +kernel)
  simp only [Nat.cast_zero,Nat.cast_one,Nat.cast_ofNat] at a0 a1 a2 a3 a4 a5 a8
  exact ⟨a0,a1,a2,a3,a4,a5,a8⟩


set_option maxHeartbeats 1400000 in
private theorem table (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (ht : x+y ≤ 1) :
    Hb x + Hb y - 1*(6*x+3*y-9*x*y) ≤ 290/1000 ∧
    Hb x + Hb y - (1584/1000)*(6*x+3*y-9*x*y) ≤ 75/1000 := by
  obtain ⟨x0,x1,x2,x3,x4,x5,x8⟩ := facts x hx (by linarith)
  obtain ⟨y0,y1,y2,y3,y4,y5,y8⟩ := facts y hy (by linarith)
  constructor
  · by_cases c22 : y ≤ 22/100
    · refine rect x y (0/100) (22/100) _ _ _ _ hx (by linarith) (by linarith)
        (by linarith) 4 3 x4 y3 ?_ ?_ ?_ ?_ <;> norm_num
    by_cases c35 : y ≤ 35/100
    · refine rect x y (22/100) (35/100) _ _ _ _ hx (by linarith) (by linarith)
        (by linarith) 3 2 x3 y2 ?_ ?_ ?_ ?_ <;> norm_num
    by_cases c55 : y ≤ 55/100
    · refine rect x y (35/100) (55/100) _ _ _ _ hx (by linarith) (by linarith)
        (by linarith) 2 0 x2 y0 ?_ ?_ ?_ ?_ <;> norm_num
    by_cases c90 : y ≤ 90/100
    · refine rect x y (55/100) (90/100) _ _ _ _ hx (by linarith) (by linarith)
        (by linarith) 1 0 x1 y0 ?_ ?_ ?_ ?_ <;> norm_num
    refine rect x y (90/100) (100/100) _ _ _ _ hx (by linarith) (by linarith)
        (by linarith) 4 0 x4 y0 ?_ ?_ ?_ ?_ <;> norm_num
  · by_cases c8 : y ≤ 8/100
    · refine rect x y (0/100) (8/100) _ _ _ _ hx (by linarith) (by linarith)
        (by linarith) 8 5 x8 y5 ?_ ?_ ?_ ?_ <;> norm_num
    by_cases c35 : y ≤ 35/100
    · refine rect x y (8/100) (35/100) _ _ _ _ hx (by linarith) (by linarith)
        (by linarith) 5 3 x5 y3 ?_ ?_ ?_ ?_ <;> norm_num
    by_cases c85 : y ≤ 85/100
    · refine rect x y (35/100) (85/100) _ _ _ _ hx (by linarith) (by linarith)
        (by linarith) 1 0 x1 y0 ?_ ?_ ?_ ?_ <;> norm_num
    refine rect x y (85/100) (100/100) _ _ _ _ hx (by linarith) (by linarith)
        (by linarith) 3 0 x3 y0 ?_ ?_ ?_ ?_ <;> norm_num

private theorem ordered (u v ℓ T : ℝ) (hu : 0 ≤ u) (hv : v ≤ 1)
    (hs : u ≤ v)
    (ha : (ℓ=1 ∧ T=290/1000) ∨ (1584/1000 ≤ ℓ ∧ T=75/1000)) :
    Hb u + Hb v + 3*(1-u)*(1-v)*ℓ ≤
    6*((1-u)*(1-v)+u*v)*ℓ + T := by
  have hh := table u (1-v) hu (by linarith) (by linarith)
  rw [Hb_symm] at hh
  rcases ha with ⟨rfl,rfl⟩|⟨hl,rfl⟩
  · linarith only [hh.1]
  · have hnn : 0 ≤ 3*(1-u)*(1-v)+6*u*v := by
      have h1 : 0 ≤ 1-u := by linarith
      have h2 : 0 ≤ 1-v := by linarith
      have h3 : 0 ≤ v := by linarith
      positivity
    linarith only [hh.2,mul_le_mul_of_nonneg_left hl hnn]

/-- The two-axis entropy bound in (18), including the endpoints. -/
theorem dual (u v ℓ T : ℝ) (hu : 0 ≤ u ∧ u ≤ 1) (hv : 0 ≤ v ∧ v ≤ 1)
    (ha : (ℓ=1 ∧ T=290/1000) ∨ (1584/1000 ≤ ℓ ∧ T=75/1000)) :
    Hb u + Hb v + 3*(1-u)*(1-v)*ℓ ≤
    6*((1-u)*(1-v)+u*v)*ℓ + T := by
  rcases le_total u v with h|h
  · exact ordered u v ℓ T hu.1 hv.2 h ha
  · linarith only [ordered v u ℓ T hv.1 hu.2 h ha]

theorem margins (g h : ℝ) (lo : 1054/665 ≤ g) (hi : g ≤ 485/306)
    (he : h=(2-g)*g+2*g-3) :
    6*(2001/1000*h-g)+290/1000*(2*g-3)+75/1000*(2-g) < 511/1000 ∧
    528/1000 < g/3 := by
  have u := mul_le_mul_of_nonneg_left hi (show 0 ≤ 2-g by linarith)
  constructor <;> linarith

#print axioms grid_invert
#print axioms shear
#print axioms suppress
#print axioms corner
#print axioms dual
#print axioms margins
end MovingLags
