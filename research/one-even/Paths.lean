import Std

/-!
Raw relaxed Collatz paths. A multiplication at an even state is
counted as one violation. The analytic density and distance bounds
are separate written arguments.
-/
namespace Collatz.Relaxed

def U (x : Nat) := 3*x + 1

inductive Raw : Nat → Nat → Nat → Prop
  | stop (x) : Raw x x 0
  | half {w y k} : Raw w y k → Raw (2*w) y k
  | odd {x y k} : x % 2 = 1 → Raw (U x) y k → Raw x y k
  | extra {x y k} : x % 2 = 0 → Raw (U x) y k → Raw x y (k+1)

theorem join {x y z k l} (a : Raw x y k) (b : Raw y z l) : Raw x z (k+l) := by
  induction a with
  | stop => simpa using b
  | half _ ih => exact .half (ih b)
  | odd h _ ih => exact .odd h (ih b)
  | extra h _ ih => rw [Nat.succ_add]; exact .extra h (ih b)

theorem oneExtra {x y} :
    Raw x y 1 ↔ ∃ w, Raw x (2*w) 0 ∧ Raw (6*w+1) y 0 := by
  constructor
  · intro a
    generalize hk : 1 = k at a
    induction a with
    | stop => omega
    | half _ ih =>
      obtain ⟨w,h,g⟩ := ih hk
      exact ⟨w,.half h,g⟩
    | odd h _ ih =>
      obtain ⟨w,a,g⟩ := ih hk
      exact ⟨w,.odd h a,g⟩
    | @extra x y k h a _ =>
      have e : k = 0 := by omega
      subst k
      have t : U x = 6*(x/2)+1 := by unfold U; omega
      rw [t] at a
      exact ⟨x/2,by rw [show 2*(x/2)=x by omega]; exact .stop x,a⟩
  · rintro ⟨w,a,b⟩
    have t : U (2*w) = 6*w+1 := by unfold U; omega
    rw [← t] at b
    exact join a (Raw.extra (by omega) b)

theorem splice {x y w} (a : Raw x (2*w) 0) (b : Raw (9*w+2) y 0) :
    Raw x y 1 := by
  apply oneExtra.mpr
  refine ⟨w,a,.odd (by omega) ?_⟩
  rw [show U (6*w+1) = 2*(9*w+2) by unfold U; omega]
  exact .half b

/-- A forward path with counts of all multiplications and divisions and a peak cap. -/
inductive Bounded (n P : Nat) : Nat → Nat → Nat → Prop
  | start : n ≤ P → Bounded n P n 0 0
  | up {x a d} : Bounded n P x a d → U x ≤ P → Bounded n P (U x) (a+1) d
  | down {w a d} : Bounded n P (2*w) a d → Bounded n P w a (d+1)

theorem cap {n P x a d} (p : Bounded n P x a d) : x ≤ P := by
  induction p with
  | start h => exact h
  | up _ h _ => exact h
  | down _ ih => omega

/-- The comparison state is the absolute value of the negative shadow.
    The last inequality tracks the decreasing ratio of the shadow to x. -/
theorem shadow {n P x a d k : Nat} (p : Bounded n P x a d)
    (hn : 0 < n) (hk : 2^k ∣ n+1) (hd : d ≤ k) :
    ∃ z, 0 < z ∧ 2^(k-d) ∣ x+z ∧ n*z ≤ x ∧ 2^d*z ≤ 3^a ∧
      n*a*x + P*n*z ≤ P*x := by
  induction p with
  | start =>
    exact ⟨1,by decide,by simpa using hk,by simp,by simp,by simp⟩
  | @up x a d p hp ih =>
    obtain ⟨z,hz,hdiv,hmin,hcount,hpeak⟩ := ih hd
    refine ⟨3*z-1,by omega,?_,?_,?_,?_⟩
    · rw [show U x + (3*z-1) = 3*(x+z) by unfold U; omega]
      exact Nat.dvd_mul_left_of_dvd hdiv _
    · calc
        n*(3*z-1) ≤ n*(3*z) := Nat.mul_le_mul_left _ (by omega)
        _ = 3*(n*z) := by ac_rfl
        _ ≤ U x := by unfold U; omega
    · calc
        2^d*(3*z-1) ≤ 2^d*(3*z) := Nat.mul_le_mul_left _ (by omega)
        _ = 3*(2^d*z) := by ac_rfl
        _ ≤ 3^(a+1) := by rw [Nat.pow_succ]; omega
    · have hnx : 0 < x := Nat.lt_of_lt_of_le (Nat.mul_pos hn hz) hmin
      have ha : n*a ≤ P := Nat.le_of_mul_le_mul_right (by omega : n*a*x ≤ P*x) hnx
      have hb := Nat.mul_le_mul_left n hp
      have hc : P*n*(3*z-1)+P*n = 3*(P*n*z) := by
        rw [← Nat.mul_succ, show (3*z-1).succ = 3*z by omega]
        ac_rfl
      have he : n*(a+1)*U x = 3*(n*a*x)+n*a+n*U x := by
        unfold U
        simp only [Nat.mul_add,Nat.add_mul,Nat.mul_one]
        rw [show n*a*(3*x)=3*(n*a*x) by ac_rfl]
        omega
      rw [he]
      rw [Nat.mul_comm n P] at hb
      rw [show P*U x=3*(P*x)+P by unfold U; rw [Nat.mul_add, Nat.mul_one, show P*(3*x)=3*(P*x) by ac_rfl]]
      omega
  | @down w a d p ih =>
    obtain ⟨z,hz,hdiv,hmin,hcount,hpeak⟩ := ih (by omega)
    rw [show k-d=k-(d+1)+1 by omega, Nat.pow_succ] at hdiv
    obtain ⟨u,hu⟩ := hdiv
    have he : z = 2*(z/2) := by
      rw [show 2^(k-(d+1))*2*u = 2*(2^(k-(d+1))*u) by ac_rfl] at hu
      omega
    rw [he] at hmin hcount hpeak
    refine ⟨z/2,by omega,?_,?_,?_,?_⟩
    · refine ⟨u,?_⟩
      rw [show 2^(k-(d+1))*2*u = 2*(2^(k-(d+1))*u) by ac_rfl] at hu
      omega
    · rw [show n*(2*(z/2))=2*(n*(z/2)) by ac_rfl] at hmin
      omega
    · rw [Nat.pow_succ, Nat.mul_assoc]
      exact hcount
    · rw [show n*a*(2*w)=2*(n*a*w) by ac_rfl,
          show P*n*(2*(z/2))=2*(P*n*(z/2)) by ac_rfl,
          show P*(2*w)=2*(P*w) by ac_rfl] at hpeak
      omega

theorem prefixAt {n P x a d k : Nat} (p : Bounded n P x a d) (hd : k ≤ d) :
    ∃ t y, t ≤ a ∧ Bounded n P y t k := by
  induction p with
  | start h =>
    rw [show k = 0 by omega]
    exact ⟨0,n,by omega,.start h⟩
  | up _ _ ih =>
    obtain ⟨t,y,h,p⟩ := ih hd
    exact ⟨t,y,by omega,p⟩
  | @down w a d p ih =>
    by_cases e : k = d+1
    · rw [e]
      exact ⟨a,w,by omega,.down p⟩
    · exact ih (by omega)

/-- Even with unlimited extra moves, the first k divisions cannot
    suffice for descent and already force a large peak. -/
theorem descent {n P x a d k : Nat} (p : Bounded n P x a d)
    (hn : 0 < n) (hk : 2^k ∣ n+1) (hx : x < n) :
    k < d ∧ ∃ t ≤ a, 2^k ≤ 3^t ∧ n*t < P := by
  have hd : k < d := by
    by_cases h : d ≤ k
    case neg => omega
    obtain ⟨z,hz,_,hle,_,_⟩ := shadow p hn hk (by omega)
    have := Nat.mul_le_mul_left n (show 1 ≤ z by omega)
    simp only [Nat.mul_one] at this
    omega
  obtain ⟨t,y,ht,q⟩ := prefixAt p (Nat.le_of_lt hd)
  obtain ⟨z,hz,_,hle,hcount,hpeak⟩ := shadow q hn hk (Nat.le_refl k)
  have hy := Nat.lt_of_lt_of_le (Nat.mul_pos hn hz) hle
  have hp := Nat.lt_of_lt_of_le hy (cap q)
  have hpos := Nat.mul_pos (Nat.mul_pos hp hn) hz
  have hc := Nat.mul_le_mul_left (2^k) (show 1 ≤ z by omega)
  rw [Nat.mul_one] at hc
  exact ⟨hd,t,ht,Nat.le_trans hc hcount,
    Nat.lt_of_mul_lt_mul_right (by omega : n*t*y < P*y)⟩

#print axioms descent
#print axioms oneExtra
#print axioms splice
#print axioms shadow

end Collatz.Relaxed
