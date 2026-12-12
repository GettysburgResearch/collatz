import Std

/-!
An exact signed trajectory over an unmarked run fits in a short
interval once the terminal remainder and both counts are given.
The bound is independent of the size and sign of the terminal remainder.
-/

namespace ReverseRemainder

/-- A signed trajectory with increment D and given odd and even counts. -/
inductive Run (D : Int) : Int → Int → Nat → Nat → Prop where
  | nil (x : Int) : Run D x x 0 0
  | even {x y z : Int} {q u : Nat} (h : Run D x y q u)
      (e : 2*z=y) : Run D x z q (u+1)
  | odd {x y z : Int} {q u : Nat} (h : Run D x y q u)
      (e : 2*z=3*y+D) : Run D x z (q+1) u

theorem carry {D x y : Int} {q u : Nat} (h : Run D x y q u) :
    ∃ c : Int, 0 ≤ c ∧ c+2^u*2^q ≤ 2^u*3^q ∧
      2^u*2^q*y=3^q*x+D*c := by
  induction h with
  | nil => exact ⟨0,by decide,by decide,by simp⟩
  | @even y z q u h e ih =>
    obtain ⟨c,hc,hu,ha⟩ := ih
    refine ⟨c,hc,?_,?_⟩
    · rw [Int.pow_succ',Int.mul_assoc,Int.mul_assoc (2:Int) ((2:Int)^u) (3^q)]
      omega
    · rw [Int.pow_succ',Int.mul_assoc,Int.mul_assoc,
         Int.mul_left_comm (2:Int),Int.mul_left_comm (2:Int) ((2:Int)^q),e]
      rw [Int.mul_assoc] at ha
      exact ha
  | @odd y z q u h e ih =>
    obtain ⟨c,hc,hu,ha⟩ := ih
    have hp : (0 : Int) < 2^u*2^q :=
      Int.mul_pos (Int.pow_pos (by decide)) (Int.pow_pos (by decide))
    refine ⟨3*c+2^u*2^q,by omega,?_,?_⟩
    · rw [Int.pow_succ',Int.pow_succ',Int.mul_left_comm ((2:Int)^u) 2,
           Int.mul_left_comm ((2:Int)^u) 3]
      omega
    · rw [Int.pow_succ, Int.pow_succ', ← Int.mul_assoc,
          Int.mul_assoc _ 2 z,e,Int.mul_add,
          Int.mul_left_comm _ 3 y,ha,Int.mul_add 3,Int.mul_assoc 3,
          Int.mul_add D, Int.mul_left_comm D 3, Int.mul_comm D ((2:Int)^u * 2^q)]
      omega

theorem width {D x z y : Int} {q u : Nat} (hD : 0 ≤ D)
    (h : Run D x y q u) (g : Run D z y q u) : x-z ≤ D*2^u := by
  obtain ⟨c,hc,_,hx⟩ := carry h
  obtain ⟨d,_,hd,hz⟩ := carry g
  have hp : (0 : Int) < 2^u*2^q :=
    Int.mul_pos (Int.pow_pos (by decide)) (Int.pow_pos (by decide))
  have ha := Int.mul_nonneg hD hc
  have hb := Int.mul_le_mul_of_nonneg_left (show d ≤ 2^u*3^q by omega) hD
  have hs : (3:Int)^q * (x-z) ≤ (3:Int)^q * (D*2^u) := by
    rw [Int.mul_sub,Int.mul_comm ((3:Int)^q) (D*2^u),Int.mul_assoc]
    omega
  exact Int.le_of_mul_le_mul_left hs (Int.pow_pos (by decide))

/-- P/Q bounds the inverse multiplier at every prefix before an odd edge. -/
inductive Controlled (D P Q : Int) : Int → Int → Nat → Nat → Prop where
  | nil (x : Int) : Controlled D P Q x x 0 0
  | even {x y z : Int} {q n : Nat} (h : Controlled D P Q x y q n)
      (e : 2*z=y) : Controlled D P Q x z q (n+1)
  | odd {x y z : Int} {q n : Nat} (h : Controlled D P Q x y q n)
      (b : Q*2^n ≤ P*3^q) (e : 2*z=3*y+D) : Controlled D P Q x z (q+1) (n+1)

theorem peak_carry {D P Q x y : Int} {q n : Nat} (hp : 0 ≤ P)
    (h : Controlled D P Q x y q n) :
    ∃ c : Int, 0 ≤ c ∧ Q*c ≤ q*(P*3^q) ∧ 2^n*y=3^q*x+D*c := by
  induction h with
  | nil => exact ⟨0,by decide,by simp,by simp⟩
  | @even y z q n h e ih =>
    obtain ⟨c,hc,hu,ha⟩ := ih
    refine ⟨c,hc,hu,?_⟩
    rw [Int.pow_succ,Int.mul_assoc,e,ha]
  | @odd y z q n h b e ih =>
    obtain ⟨c,hc,hu,ha⟩ := ih
    have hpo := Int.mul_nonneg hp (show 0 ≤ (3:Int)^q from Int.le_of_lt (Int.pow_pos (by decide)))
    have ht : (0:Int) < 2^n := Int.pow_pos (by decide)
    refine ⟨3*c+2^n,by omega,?_,?_⟩
    · rw [Int.mul_add, Int.mul_left_comm Q 3, Int.natCast_succ,
        Int.pow_succ', Int.mul_left_comm P 3, Int.add_mul,Int.one_mul,
        Int.mul_left_comm (q:Int) 3]
      omega
    · rw [Int.pow_succ,Int.pow_succ',Int.mul_assoc,e,Int.mul_add,Int.mul_left_comm _ 3 y,
        ha,Int.mul_add 3,Int.mul_assoc 3,Int.mul_add D,Int.mul_left_comm D 3,
        Int.mul_comm D ((2:Int)^n)]
      omega

theorem peak_width {D P Q x z y : Int} {q n : Nat}
    (hD : 0 ≤ D) (hp : 0 ≤ P) (hq : 0 ≤ Q)
    (h : Controlled D P Q x y q n) (g : Controlled D P Q z y q n) :
    Q*(x-z) ≤ D*((q:Int)*P) := by
  obtain ⟨c,hc,_,hx⟩ := peak_carry hp h
  obtain ⟨d,_,hd,hz⟩ := peak_carry hp g
  have ha := Int.mul_nonneg hD (Int.mul_nonneg hq hc)
  have hb := Int.mul_le_mul_of_nonneg_left hd hD
  have he : Q*(3^q*x+D*c)=Q*(3^q*z+D*d) := by rw [← hx, ← hz]
  rw [Int.mul_add,Int.mul_add,Int.mul_left_comm Q D,Int.mul_left_comm Q D d,
    Int.mul_left_comm Q ((3:Int)^q) x,Int.mul_left_comm Q ((3:Int)^q) z] at he
  have hs : (3:Int)^q * (Q*(x-z)) ≤ (3:Int)^q * (D*((q:Int)*P)) := by
    rw [Int.mul_sub,Int.mul_sub,Int.mul_comm ((3:Int)^q) (D*((q:Int)*P)),
      Int.mul_assoc D,Int.mul_assoc (q:Int)]
    omega
  exact Int.le_of_mul_le_mul_left hs (Int.pow_pos (by decide))

/-- Exact product of the forward price, inverse scale and grade. -/
theorem price (k s r t : Nat) :
    (2^k * 4^s) * (2^k * 3^(r+t)) = 4^(k+s) * (3^r * 3^t) := by
  rw [Nat.pow_add, Nat.pow_add, Nat.mul_mul_mul_comm,
    ← Nat.mul_pow,Nat.mul_assoc (4^k)]

#print axioms peak_carry
#print axioms peak_width
#print axioms price
#print axioms carry
#print axioms width

end ReverseRemainder
