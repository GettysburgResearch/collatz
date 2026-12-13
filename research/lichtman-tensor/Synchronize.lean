import Contacts
import Mathlib.Data.Nat.ModEq

/-!
The ordinary triple implication in Synchronization.md, using the affine
word from ../lichtman-traces/Contacts.lean. The hypotheses are the three
integer identities after the algebraic lift and clearing negative powers
with a common shift h. No modular lift theorem is assumed formalized.
-/

namespace WordSync

open Contact TraceEight

/-- The smallest exponent in an equality cannot be isolated on an odd term. -/
lemma isolated {a b c p q r : ℕ} (ha : a % 2 = 1)
    (hp : p < q) (hr : p < r)
    (h : a*2^p + b*2^q = c*2^r) : False := by
  induction p generalizing q r with
  | zero =>
    cases q with
    | zero => omega
    | succ q =>
      cases r with
      | zero => omega
      | succ r =>
        rw [pow_zero, mul_one, pow_succ, pow_succ,
          ← mul_assoc b, ← mul_assoc c] at h
        omega
  | succ p ih =>
    cases q with
    | zero => omega
    | succ q =>
      cases r with
      | zero => omega
      | succ r =>
        rw [pow_succ, pow_succ, pow_succ, ← mul_assoc, ← mul_assoc b,
          ← mul_assoc c] at h
        exact ih (q:=q) (r:=r) (by omega) (by omega) (by omega)

lemma aligned {x t a b u v p q r : ℕ}
    (hb : Block x t a b) (ht : 0 < t) (hx : x % 2 = 1)
    (hu : u % 2 = 1) (hv : v ≤ u)
    (h : a*u*2^p + b*2^q = v*2^r) : p = q := by
  have ha : a%2=1 := by have := coeff hb; omega
  have hc : b%2=1 := by have := coeff hb; omega
  have hu' : (a*u)%2=1 := by rw [Nat.mul_mod, ha, hu]
  have hs : p < r := by
    by_contra! hr
    have hp : 0 < b*2^q := Nat.mul_pos (by omega) (by positivity)
    have : v*2^r ≤ a*u*2^p :=
      Nat.mul_le_mul (le_trans hv (Nat.le_mul_of_pos_left _ (by omega)))
        (Nat.pow_le_pow_right (by decide) hr)
    omega
  rcases lt_trichotomy p q with hlt | he | hgt
  · exact False.elim (isolated hu' hlt hs h)
  · exact he
  · rw [add_comm] at h
    exact False.elim (isolated hc hgt (lt_trans hgt hs) h)

/-- If the power equals the actual length, every prescribed bit is right. -/
theorem decode {x s a b u v : ℕ} (hb : Block x s a b)
    (he : a*u + b = 2^s*v) :
    T^[s] u = v ∧ ∀ i < s, (T^[i] u)%2 = (T^[i] x)%2 := by
  induction hb generalizing u with
  | nil => simp_all
  | @even x s a b hx h ih =>
    have ha : a%2=1 := by have := coeff h; omega
    rw [pow_succ] at he
    have hu : u%2=0 := by
      have hm := congrArg (· % 2) he
      simp [Nat.add_mod, Nat.mul_mod, ha] at hm
      omega
    have ht : 2*T u = u := by unfold T; split <;> omega
    have hs : a*T u+b = 2^s*v := by
      apply Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2)
      calc
        _ = a*(2*T u)+2*b := by ring
        _ = _ := by rw [ht, he]; ring
    obtain ⟨hval,hbits⟩ := ih hs
    rw [Function.iterate_succ_apply]
    refine ⟨hval, ?_⟩
    intro i hi
    cases i with
    | zero => simp [hu,hx]
    | succ i =>
      rw [Function.iterate_succ_apply, Function.iterate_succ_apply]
      exact hbits i (by omega)
  | @odd x s a b hx h ih =>
    have ha : a%2=1 := by have := coeff h; omega
    rw [pow_succ] at he
    have hu : u%2=1 := by
      have hm := congrArg (· % 2) he
      simp [Nat.add_mod, Nat.mul_mod, ha] at hm
      omega
    have ht : 2*T u = 3*u+1 := by unfold T; split <;> omega
    have hs : a*T u+b = 2^s*v := by
      apply Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2)
      calc
        _ = a*(2*T u)+2*b := by ring
        _ = 3*a*u+(a+2*b) := by rw [ht]; ring
        _ = _ := by rw [he]; ring
    obtain ⟨hval,hbits⟩ := ih hs
    rw [Function.iterate_succ_apply]
    refine ⟨hval, ?_⟩
    intro i hi
    cases i with
    | zero => simp [hu,hx]
    | succ i =>
      rw [Function.iterate_succ_apply, Function.iterate_succ_apply]
      exact hbits i (by omega)

theorem residue {x s a b u v : ℕ} (hb : Block x s a b)
    (he : a*u + b = 2^s*v) (hv : v%2=1) (hx : (T^[s] x)%2=1) :
    x ≡ u [MOD 2^(s+1)] := by
  have ha : a%2=1 := by have := coeff hb; omega
  have hc : Nat.Coprime 2 a := by
    unfold Nat.Coprime
    rw [Nat.gcd_rec, ha]
    decide
  have hz : T^[s] x ≡ v [MOD 2] := hx.trans hv.symm
  apply Nat.ModEq.cancel_left_of_coprime (hc.pow_left (s+1))
  apply Nat.ModEq.add_right_cancel' b
  rw [← actual hb, he, pow_succ]
  exact hz.mul_left' (2^s)

lemma append {x s t a b c d : ℕ}
    (h : Block x s a b) (k : Block (T^[s] x) t c d) :
    Block x (s+t) (c*a) (c*b+2^s*d) := by
  induction h with
  | nil => simpa using k
  | @even x s a b hx h ih =>
    rw [Function.iterate_succ_apply] at k
    rw [Nat.succ_add, show c*(2*b)+2^(s+1)*d = 2*(c*b+2^s*d) by ring]
    exact Block.even hx (ih k)
  | @odd x s a b hx h ih =>
    rw [Function.iterate_succ_apply] at k
    rw [Nat.succ_add, show c*(3*a)=3*(c*a) by ring,
      show c*(a+2*b)+2^(s+1)*d=c*a+2*(c*b+2^s*d) by ring]
    exact Block.odd hx (ih k)

/-- The target w is at most both earlier targets. The two adjacent
dyadic equalities use the same interior shift q. The first gap is
forced with exact timing and all observed bits. -/
theorem synchronize {x s t a b c d u v w p q r h : ℕ}
    (first : Block x s a b) (last : Block (T^[s] x) t c d)
    (hs : 0 < s) (ht : 0 < t)
    (hx : x%2=1) (hx' : (T^[s] x)%2=1)
    (hu : u%2=1) (hv : v%2=1)
    (hwu : w ≤ u) (hwv : w ≤ v)
    (left : a*u*2^p+b*2^h = v*2^(s+q))
    (right : c*v*2^q+d*2^h = w*2^(t+r)) :
    p = h ∧ q = h ∧ T^[s] u = v ∧
    (∀ i < s, (T^[i] u)%2 = (T^[i] x)%2) ∧ x ≡ u [MOD 2^(s+1)] ∧
    ∃ n > 0, c*v+d = 2^n*w ∧ T^[s+n] u ≤ w := by
  have both : c*a*u*2^p+(c*b+2^s*d)*2^h = w*2^(s+(t+r)) := by
    calc
      _ = c*(a*u*2^p+b*2^h)+2^s*(d*2^h) := by ring
      _ = 2^s*(c*v*2^q+d*2^h) := by rw [left, pow_add]; ring
      _ = _ := by rw [right, pow_add 2 s]; ring
  have hp := aligned (append first last) (by omega) hx hu hwu both
  have hq := aligned last ht hx' hv hwv right
  have hreal : a*u+b = 2^s*v := by
    apply Nat.eq_of_mul_eq_mul_right (by positivity : 0 < 2^h)
    rw [hp, hq, pow_add] at left
    calc
      _ = a*u*2^h+b*2^h := by ring
      _ = _ := by rw [left]; ring
  obtain ⟨hval,hbits⟩ := decode first hreal
  obtain ⟨n,hn,ha,hdesc⟩ := descent last ht hx' hv hwv right
  refine ⟨hp,hq,hval,hbits,residue first hreal hv hx',n,hn,ha,?_⟩
  rw [Nat.add_comm s n, Function.iterate_add_apply, hval]
  exact hdesc

#print axioms synchronize
end WordSync
