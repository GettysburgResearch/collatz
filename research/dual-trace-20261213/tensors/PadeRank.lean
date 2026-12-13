import Std

/-! Finite kernels for PADE_RANK.md. We clear denominators, use
increasing degree order, and keep the quotient's terminal zero.
The rank estimate and its asymptotic consequences are written proofs. -/

namespace PadeRank

/-- For a nonempty list this is A^(length-1) times evaluation at B/A. -/
def scaled (A B : Nat) : List Int → Int
  | [] => 0
  | x :: p => (A : Int)^p.length * x + B * scaled A B p

/-- The backward coefficient bound for division by AX-B. -/
theorem backward (A B M : Nat) (u v x : Int) (ba : B < A)
    (e : (A : Int)*u = x + B*v) (hx : x.natAbs ≤ M) (hv : v.natAbs ≤ M) :
    u.natAbs ≤ M := by
  apply Nat.le_of_mul_le_mul_left (c := A) _ (by omega)
  have h := Int.natAbs_add_le x (B*v)
  rw [← e, Int.natAbs_mul, Int.natAbs_mul] at h
  simp only [Int.natAbs_natCast] at h
  have t := Nat.mul_le_mul_right M ba
  rw [Nat.succ_mul] at t
  have s := Nat.mul_le_mul_left B hv
  omega

/-- The quotient coefficients start with incoming coefficient u and
end with zero. The nontrivial division statement uses u=0. -/
def dividesBlock (A B M : Nat) : List Int → Int → Prop
  | [], u => u = 0
  | x :: p, u =>
      ∃ v : Int, v.natAbs ≤ M ∧ (A : Int)*u = x + B*v ∧ dividesBlock A B M p v

/-- Integral division with no increase in coefficient height. -/
theorem divide (A B M : Nat) (ba : B < A) (bp : 0 < B) (cp : B.Coprime A)
    (p : List Int) (u : Int) (small : ∀ x ∈ p, x.natAbs ≤ M)
    (ev : scaled A B p = (A : Int)^p.length * u) :
    u.natAbs ≤ M ∧ dividesBlock A B M p u := by
  induction p generalizing u with
  | nil =>
    simp only [scaled, List.length_nil, Int.pow_zero, Int.one_mul] at ev
    simp [dividesBlock, ← ev]
  | cons x p ih =>
    simp only [scaled, List.length_cons, Int.pow_succ] at ev
    have he : (A : Int)^p.length * ((A : Int)*u - x) =
        B * scaled A B p := by
      rw [Int.mul_sub, ← Int.mul_assoc, ← ev]
      omega
    have dv : (B : Int) ∣ (A : Int)*u - x := by
      have dh : (B : Int) ∣ (A : Int)^p.length * ((A : Int)*u - x) :=
        ⟨scaled A B p, he⟩
      rw [Int.ofNat_dvd_left, Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_natCast] at dh
      exact Int.ofNat_dvd_left.mpr ((cp.pow_right _).dvd_of_dvd_mul_left dh)
    obtain ⟨v, hv⟩ := dv
    rw [hv, Int.mul_left_comm] at he
    have es := Int.eq_of_mul_eq_mul_left (Int.ofNat_ne_zero.mpr (by omega)) he
    obtain ⟨s, d⟩ := ih v (by
      intro t ht
      exact small t (List.mem_cons_of_mem _ ht)) es.symm
    have e : (A : Int)*u = x + B*v := by omega
    exact ⟨backward A B M u v x ba e (small x (by simp)) s, v, s, e, d⟩

/-- Vanishing by coprimality and a strict height cutoff. The auxiliary
factor A^d accounts for denominators in the other blocks. -/
theorem vanishes (A B d l : Nat) (cp : B.Coprime A) (x : Int)
    (div : (B : Int)^l ∣ (A : Int)^d*x) (small : x.natAbs < B^l) : x = 0 := by
  rw [← Int.natAbs_dvd_natAbs, Int.natAbs_pow, Int.natAbs_natCast,
      Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_natCast] at div
  have v := ((cp.pow_left l).pow_right d).dvd_of_dvd_mul_left div
  exact Int.natAbs_eq_zero.mp (Nat.eq_zero_of_dvd_of_lt v small)

/-- The aligned grade identity with w and w' denoting powers of three,
C the multiplier of the current word, D its affine increment. -/
theorem aligned (A B C D X X' E E' w w' : Int)
    (step : B*X' = C*X+D) (weight : w'*C = w*A) :
    B*(w'*((A-B)*X'+E')) - A*(w*((A-B)*X+E)) =
      w'*((A-B)*D+B*E'-C*E) := by
  have s := congrArg (fun t => w'*(A-B)*t) step
  have t := congrArg (fun t => t*((A-B)*X+E)) weight
  grind

/-- A telescope for impulse coefficients f_j = B*Y_(j+1) - A*Y_j. -/
def accum (A B : Int) (f : Nat → Int) (u : Int) : Nat → Int
  | 0 => u
  | n+1 => A*accum A B f u n + A*B^n*f n

theorem telescope (A B : Int) (Y f : Nat → Int) (n : Nat)
    (step : ∀ j, j < n → f j = B*Y (j+1)-A*Y j) :
    accum A B f (A*Y 0) n = A*B^n*Y n := by
  induction n with
  | zero => simp [accum]
  | succ n ih =>
    rw [accum, ih (by intro j hj; exact step j (by omega)),
        step n (by omega), Int.pow_succ]
    grind

#print axioms divide
#print axioms vanishes
#print axioms aligned
#print axioms telescope

end PadeRank
