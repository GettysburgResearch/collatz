import Linear
import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Field.GeomSum

/-!
Exact energy for a primitive quadratic phase after revealing the
shortcut grade and every remaining endpoint bit. QUADRATIC §2.
-/
namespace Erasure.Quadratic
noncomputable section
open Finset Linear
open scoped ComplexConjugate

def label (l b x : ℕ) := (oddCount l x, steps T l x % 2^b)

theorem label_period (l b x : ℕ) :
    label l b (x+2^(l+b)) = label l b x := by
  rw [pow_add]
  unfold label
  rw [(block l x (2^b)).1,(block l x (2^b)).2,Nat.add_mul_mod_self_right]

theorem label_shift (l b x y k : ℕ) :
    label l b (x+2^l*k) = label l b (y+2^l*k) ↔ label l b x = label l b y := by
  unfold label
  rw [(block l x k).1,(block l y k).1,(block l x k).2,(block l y k).2]
  simp only [Prod.mk.injEq]
  constructor
  · rintro ⟨h,h'⟩
    rw [h] at h'
    exact ⟨h,Nat.ModEq.add_right_cancel (Nat.ModEq.refl _) h'⟩
  · rintro ⟨h,h'⟩
    rw [h]
    exact ⟨rfl,Nat.ModEq.add_right _ h'⟩

theorem injective_pair {l b x y : ℕ} (hx : x < 2^(l+b)) (hy : y < 2^(l+b))
    (h : label l b x = label l b y) (hd : x ≡ y [MOD 2^l]) : x = y := by
  have h1 := Nat.mod_add_div x (2^l)
  have h2 := Nat.mod_add_div y (2^l)
  have he := congrArg Prod.snd h
  change steps T l x % 2^b = steps T l y % 2^b at he
  let r := x % 2^l
  let u := x / 2^l
  let v := y / 2^l
  have hu : r + 2^l*u = x := h1
  have hv : r + 2^l*v = y := by dsimp [r,v]; rw [show x%2^l=y%2^l from hd]; exact h2
  rw [←hu,←hv,(block l r u).2,(block l r v).2] at he
  have hg : 3^(oddCount l r)*u ≡ 3^(oddCount l r)*v [MOD 2^b] :=
    Nat.ModEq.add_left_cancel (Nat.ModEq.refl _) he
  have cp : Nat.Coprime (2^b) (3^(oddCount l r)) :=
    Nat.Coprime.pow_right _ (Nat.Coprime.pow_left _ (by decide))
  have huv := Nat.ModEq.cancel_left_of_coprime cp hg
  have hu' : u < 2^b := (Nat.div_lt_iff_lt_mul (by positivity)).mpr (by
    rw [mul_comm,←pow_add]; exact hx)
  have hv' : v < 2^b := (Nat.div_lt_iff_lt_mul (by positivity)).mpr (by
    rw [mul_comm,←pow_add]; exact hy)
  rw [←hu,←hv,huv.eq_of_lt_of_lt hu' hv']

def phase (z w : ℂ) (x : ℕ) := z^(x^2)*w^x

def F (l b : ℕ) (z w : ℂ) (x y : ℕ) :=
  if label l b x = label l b y then phase z w x * conj (phase z w y) else 0

def freq (l : ℕ) (z : ℂ) (x y : ℕ) :=
  z^(2*2^l*x) * conj (z^(2*2^l*y))

theorem unit_pow {z : ℂ} (h : z * conj z = 1) (n : ℕ) :
    z^n * conj (z^n) = 1 := by rw [map_pow,← mul_pow,h,one_pow]

theorem unit_phase {z w : ℂ} (hz : z * conj z = 1) (hw : w * conj w = 1) (x : ℕ) :
    phase z w x * conj (phase z w x) = 1 := by
  rw [phase,map_mul,mul_mul_mul_comm,unit_pow hz, unit_pow hw,one_mul]

theorem phase_shift (l x k : ℕ) (z w : ℂ) :
    phase z w (x+2^l*k) = phase z w x * phase z w (2^l*k) * (z^(2*2^l*x))^k := by
  unfold phase
  rw [show (x+2^l*k)^2=x^2+(2^l*k)^2+2*2^l*x*k by ring,
      pow_add,pow_add,pow_mul z (2*2^l*x),pow_add]
  ring

theorem F_shift {z w : ℂ} (hz : z * conj z = 1) (hw : w * conj w = 1)
    (l b x y k : ℕ) :
    F l b z w (x+2^l*k) (y+2^l*k) = F l b z w x y * (freq l z x y)^k := by
  unfold F
  simp only [label_shift]
  split
  · rw [phase_shift,phase_shift,map_mul,map_mul,freq,mul_pow,map_pow]
    calc
      _ = (phase z w x * conj (phase z w y) *
            ((z^(2*2^l*x))^k * conj ((z^(2*2^l*y))^k))) *
          (phase z w (2^l*k) * conj (phase z w (2^l*k))) := by simp only [map_pow]; ring
      _ = _ := by rw [unit_phase hz hw,mul_one,map_pow]
  · simp

theorem freq_distinguishes {l b j : ℕ} (hj : 2*l < j)
    {z : ℂ} (hz : z * conj z = 1)
    (hp : ∀ x y : ℕ, z^x = z^y → x ≡ y [MOD 2^j])
    {x y : ℕ} (hx : x < 2^(l+b)) (hy : y < 2^(l+b))
    (he : label l b x = label l b y) (hf : freq l z x y = 1) : x = y := by
  have hu : z^(2*2^l*x) = z^(2*2^l*y) := by
    unfold freq at hf
    have h := congrArg (· * z^(2*2^l*y)) hf
    rw [mul_assoc, mul_comm (conj _),unit_pow hz, mul_one,one_mul] at h
    exact h
  have hr : 2*2^l*2^l ∣ 2^j := by
    rw [mul_assoc,←pow_add,←pow_succ']
    exact Nat.pow_dvd_pow 2 (by omega)
  exact injective_pair hx hy he (Nat.ModEq.mul_left_cancel' (by positivity)
    ((hp _ _ hu).of_dvd hr))

theorem phase_period {N : ℕ} {z w : ℂ} (hz : z^N = 1) (hw : w^N = 1)
    (x : ℕ) : phase z w (x+N) = phase z w x := by
  unfold phase
  rw [show (x+N)^2=x^2+N*(2*x+N) by ring,pow_add,pow_mul z N,hz,
      one_pow,mul_one,pow_add,hw,mul_one]

theorem periodic {N : ℕ} {a : ℕ → ℂ} (ha : ∀ x, a (x+N) = a x) (d : ℕ) :
    ∑ x ∈ range N, a (x+d) = ∑ x ∈ range N, a x := by
  have h := Finset.sum_range_add a d N
  rw [add_comm d N, Finset.sum_range_add] at h
  have h1 : ∑ x ∈ range d, a (N+x) = ∑ x ∈ range d, a x := by
    exact Finset.sum_congr rfl (fun x _ => by rw [add_comm N x, ha])
  rw [h1, add_comm] at h
  simpa only [add_comm d] using (add_left_cancel h).symm

theorem shifted_energy {l b : ℕ} {z w : ℂ} (hz : z^(2^(l+b)) = 1)
    (hw : w^(2^(l+b)) = 1) (d : ℕ) :
    ∑ x ∈ range (2^(l+b)), ∑ y ∈ range (2^(l+b)), F l b z w (x+d) (y+d) =
      ∑ x ∈ range (2^(l+b)), ∑ y ∈ range (2^(l+b)), F l b z w x y := by
  have h1 : ∀ x y, F l b z w (x+2^(l+b)) y = F l b z w x y := by
    intro x y
    rw [F,F,label_period,phase_period hz hw]
  have h2 : ∀ x y, F l b z w x (y+2^(l+b)) = F l b z w x y := by
    intro x y
    rw [F,F,label_period,phase_period hz hw]
  calc
    _ = ∑ x ∈ range (2^(l+b)), ∑ y ∈ range (2^(l+b)), F l b z w (x+d) y :=
      Finset.sum_congr rfl (fun x _ => periodic (h2 (x+d)) d)
    _ = _ := periodic (a := fun x => ∑ y ∈ range (2^(l+b)), F l b z w x y)
      (fun x => Finset.sum_congr rfl (fun y _ => h1 x y)) d

theorem avg {l b j : ℕ} (hj : 2*l < j) {z w : ℂ}
    (hz : z * conj z = 1) (hw : w * conj w = 1)
    (hp : ∀ x y : ℕ, z^x = z^y → x ≡ y [MOD 2^j])
    (hz' : z^(2^(l+b)) = 1)
    {x y : ℕ} (hx : x < 2^(l+b)) (hy : y < 2^(l+b)) :
    (∑ k ∈ range (2^(l+b)), F l b z w (x+2^l*k) (y+2^l*k)) =
        if x=y then ((2^(l+b) : ℕ) : ℂ) else 0 := by
  simp_rw [F_shift hz hw]
  rw [← Finset.mul_sum]
  by_cases he : x = y
  · subst y
    simp only [F, ite_true, freq, unit_phase hz hw,unit_pow hz,one_pow,
      Finset.sum_const, Finset.card_range,nsmul_eq_mul,mul_one,one_mul]
  rw [ite_eq_right he]
  by_cases h : label l b x = label l b y
  · have hne : freq l z x y ≠ 1 := fun h1 => he (freq_distinguishes hj hz hp hx hy h h1)
    have ht : (freq l z x y)^(2^(l+b)) = 1 := by
      rw [freq,mul_pow,←map_pow,←pow_mul,←pow_mul,
        mul_comm _ (2^(l+b)),pow_mul,hz',one_pow,one_mul,
        mul_comm _ (2^(l+b)),pow_mul,hz',one_pow,map_one]
    have hi := geom_sum_mul (freq l z x y) (2^(l+b))
    rw [ht,sub_self] at hi
    rw [eq_zero_of_ne_zero_of_mul_right_eq_zero (sub_ne_zero.mpr hne) hi, mul_zero]
  · rw [F,ite_eq_right h,zero_mul]

theorem energy {l b j : ℕ} (hj : 2*l < j) {z w : ℂ}
    (hz : z * conj z = 1) (hw : w * conj w = 1)
    (hp : ∀ x y : ℕ, z^x = z^y → x ≡ y [MOD 2^j])
    (hz' : z^(2^(l+b)) = 1) (hw' : w^(2^(l+b)) = 1) :
    (∑ x ∈ range (2^(l+b)), ∑ y ∈ range (2^(l+b)), F l b z w x y) =
        ((2^(l+b) : ℕ) : ℂ) := by
  let N := (2^(l+b) : ℕ)
  have hn : (N : ℂ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by unfold N; positivity)
  apply mul_left_cancel₀ hn
  have hd := fun k => shifted_energy hz' hw' (2^l*k)
  calc
    _ = ∑ _k ∈ range N, ∑ x ∈ range N, ∑ y ∈ range N, F l b z w x y := by
        rw [sum_const,card_range,nsmul_eq_mul]
    _ = ∑ k ∈ range N, ∑ x ∈ range N, ∑ y ∈ range N, F l b z w (x+2^l*k) (y+2^l*k) :=
       sum_congr rfl (fun k _ => (hd k).symm)
    _ = ∑ x ∈ range N, ∑ y ∈ range N, if x=y then (N:ℂ) else 0 := by
       rw [sum_comm]
       apply sum_congr rfl
       intro x hx
       rw [sum_comm]
       exact sum_congr rfl (fun _ hy =>
         avg hj hz hw hp hz' (mem_range.mp hx) (mem_range.mp hy))
    _ = _ := by
       have h : ∀ x ∈ range N, (∑ y ∈ range N, if x=y then (N:ℂ) else 0) = (N:ℂ) := by
         intro x hx
         rw [Finset.sum_ite_eq,ite_eq_left hx]
       rw [Finset.sum_congr (s₂ := range N) rfl h,sum_const,card_range,nsmul_eq_mul]

#print axioms energy
end
end Erasure.Quadratic
