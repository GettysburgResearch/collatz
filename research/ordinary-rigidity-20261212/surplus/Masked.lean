import Window
import Mathlib.Data.Int.ModEq

/-!
# Scattered projections, integer part

Use real shortcut trajectories throughout. 'num' is the integral numerator
C at an actual grade, before reducing modulo a power of three.
In PAIRS.md a collision on two masked tapes produces four inputs.
The two unknown residues may be different. Only the differences of their
integer quotient digits enter the final congruence.
-/
namespace Scattered

open OrdinaryWindow

def num (n x : ℕ) : ℤ := 2^n * (run n x : ℤ) - 3^(grade n x)*(x:ℤ)

theorem append_bit (n x : ℕ) :
    num (n+1) x =
      3^(run n x % 2) * num n x + 2^n * ((run n x % 2 : ℕ):ℤ) := by
  have hs (z : ℕ) :
      2 * (step z : ℤ) = 3^(z%2) * (z:ℤ) + ((z%2 : ℕ):ℤ) := by
    have hx : z%2 = 0 ∨ z%2 = 1 := by omega
    rcases hx with hx | hx <;> simp [step, hx] <;> omega
  rw [num, num, run_add, grade_add]
  change 2^(n+1) * (step (run n x) : ℤ) - 3^(grade n x + (0 + run n x % 2)) * (x:ℤ) = _
  rw [zero_add, pow_succ, pow_add, mul_assoc, hs]
  ring

theorem remove_power {j s : ℕ} {x y : ℤ}
    (h : 3^s * x ≡ 3^s * y [ZMOD (2:ℤ)^j]) :
    x ≡ y [ZMOD (2:ℤ)^j] := by
  have hp : 0 < (2:ℤ)^j := by positivity
  have he : Int.gcd ((2:ℤ)^j) ((3:ℤ)^s) = 1 := by
    have h2 : Nat.Coprime (2^j) (3^s) :=
      ((show Nat.Coprime 2 3 by decide).pow_left j).pow_right s
    simpa [Int.gcd, Nat.Coprime] using h2
  have hh := Int.ModEq.cancel_left_div_gcd hp h
  simpa [he] using hh

theorem endpoints {n j r x y : ℕ} (h : j ≤ n)
    (hx : grade n x = r) (hy : grade n y = r) :
    num n x - num n y ≡ 3^r * ((y:ℤ)-x) [ZMOD (2:ℤ)^j] := by
  rw [num, num, hx, hy, Int.modEq_iff_dvd]
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le h
  refine ⟨(2:ℤ)^d*((run n y:ℤ)-run n x), ?_⟩
  rw [show (2:ℤ)^n = 2^j * (2:ℤ)^d by rw [← pow_add, ← hd]]
  ring

theorem masked {n i l x y r : ℕ} (hi : i+l ≤ n)
    (hx : grade n x = r) (hy : grade n y = r)
    (ha : grade i x = grade i y)
    (hb : bits l (run i x) = bits l (run i y)) :
    num n x - num n y ≡
      3^(r-grade i x) * (num i x - num i y) [ZMOD (2:ℤ)^(i+l)] := by
  have hir : grade i x ≤ r := by
    obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le (show i ≤ n by omega)
    rw [← hx, hd, grade_add]
    omega
  apply (endpoints hi hx hy).trans
  have hr : (run i x:ℤ) ≡ (run i y:ℤ) [ZMOD (2:ℤ)^l] := by
    have hu := Int.natCast_modEq_iff.mpr (bits_mod hb)
    simpa using hu
  rw [num, num, ← ha, Int.modEq_iff_dvd]
  obtain ⟨m,hm⟩ := hr.symm.dvd
  refine ⟨3^(r-grade i x)*m, ?_⟩
  rw [show (3:ℤ)^r = 3^(r-grade i x) * 3^(grade i x) by
        rw [← pow_add, Nat.sub_add_cancel hir], pow_add]
  rw [show (run i x:ℤ) = (run i y:ℤ) + 2^l*m by omega]
  ring

/-- The simultaneous test used to recover z without the individual residues. -/
theorem four {n i l r h x y u v q : ℕ} {w : ℤ}
    (hi : i+l ≤ n) (hh : r ≤ h)
    (hx : grade n x = r) (hy : grade n y = r)
    (hu : grade n u = r) (hv : grade n v = r)
    (ha : grade i x = grade i u) (hb : grade i y = grade i v)
    (hc : bits l (run i x) = bits l (run i u))
    (hd : bits l (run i y) = bits l (run i v))
    (hq : q = max (grade i x) (grade i y))
    (hw : 3^h*w = (num n x - num n y) - (num n u - num n v)) :
    3^(h-r+q)*w ≡
       3^(q-grade i x)*(num i x - num i u) -
       3^(q-grade i y)*(num i y - num i v) [ZMOD (2:ℤ)^(i+l)] := by
  have bound {a : ℕ} (ga : grade n a = r) : grade i a ≤ r := by
    obtain ⟨d,hd'⟩ := Nat.exists_eq_add_of_le (show i ≤ n by omega)
    rw [← ga, hd', grade_add]
    omega
  have bx := bound hx
  have by' := bound hy
  have hz := (masked hi hx hu ha hc).sub (masked hi hy hv hb hd)
  rw [show num n x - num n u - (num n y - num n v) = 3^h*w by
        rw [hw]; ring] at hz
  apply remove_power (s := r-q)
  rw [← mul_assoc, ← pow_add, show r-q+(h-r+q)=h by omega, mul_sub,
      ← mul_assoc, ← mul_assoc, ← pow_add, ← pow_add,
      show r-q+(q-grade i x)=r-grade i x by omega,
      show r-q+(q-grade i y)=r-grade i y by omega]
  exact hz

#print axioms append_bit
#print axioms masked
#print axioms four

end Scattered

namespace Scattered

open OrdinaryWindow

theorem shift {n r h x y : ℕ} {z : ℤ}
    (hx : grade n x = r) (hy : grade n y = r) (hh : r ≤ h)
    (hz : num n x - num n y = 3^h * z) :
    3^(h-r)*z ≡ (y:ℤ)-x [ZMOD (2:ℤ)^n] := by
  apply remove_power (s := r)
  rw [← mul_assoc, ← pow_add, Nat.add_sub_cancel' hh, ← hz]
  exact endpoints le_rfl hx hy

theorem date_residue {i x y : ℕ} (hm : x ≡ y [MOD 2^(i+1)]) :
    run i x % 2 = run i y % 2 := by
  wlog h : x ≤ y generalizing x y
  · exact (this hm.symm (by omega)).symm
  obtain ⟨d,rfl⟩ := (Nat.modEq_iff_exists_eq_add h).mp hm
  rw [pow_succ, mul_assoc, (lift i x (2*d)).2.2]
  simp [Nat.add_mod, Nat.mul_mod]

theorem predictable_aux {i n x y u v : ℕ} (hi : i < n)
    (hm : (y:ℤ)-x ≡ (v:ℤ)-u [ZMOD (2:ℤ)^n])
    (hb : bits i x = bits i u) :
    (run i x%2 = run i y%2 ↔ run i u%2 = run i v%2) := by
  wlog h : x ≤ u generalizing x y u v
  · exact (this hm.symm hb.symm (by omega)).symm
  obtain ⟨k,rfl⟩ := (Nat.modEq_iff_exists_eq_add h).mp (bits_mod hb)
  have hh : y + 2^i*k ≡ v [MOD 2^(i+1)] := by
    apply Int.natCast_modEq_iff.mp
    push_cast
    apply Int.ModEq.of_dvd (pow_dvd_pow (2:ℤ) hi)
    have ht := hm.add_right ((x:ℤ)+2^i*k)
    push_cast at ht
    convert ht using 1 <;> ring
  rw [← date_residue hh, (lift i x k).2.2, (lift i y k).2.2]
  have odd (g : ℕ) : 3^g % 2 = 1 := by
    rw [Nat.pow_mod]
    simp
  have h1 : 3^(grade i x) * k % 2 = k % 2 := by
    rw [Nat.mul_mod, odd]; simp
  have h2 : 3^(grade i y) * k % 2 = k % 2 := by
    rw [Nat.mul_mod, odd]; simp
  omega

/-- For the same quotient difference z, the observed first arm's lower i
bits decide whether the two arms agree at date i, before its next bit. -/
theorem predictable {i n r h x y u v : ℕ} {z : ℤ}
    (hi : i < n) (hh : r ≤ h)
    (hx : grade n x = r) (hy : grade n y = r)
    (hu : grade n u = r) (hv : grade n v = r)
    (h₁ : num n x - num n y = 3^h * z)
    (h₂ : num n u - num n v = 3^h * z)
    (hb : bits i x = bits i u) :
    (run i x%2 = run i y%2 ↔ run i u%2 = run i v%2) :=
  predictable_aux hi ((shift hx hy hh h₁).symm.trans (shift hu hv hh h₂)) hb

#print axioms predictable

end Scattered
