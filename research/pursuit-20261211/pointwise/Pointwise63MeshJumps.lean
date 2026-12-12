import Std

/-!
The assigned denominator mesh in Pointwise63MeshJumps.md.
This file checks the exact effect of an initial multiple of three
and the modular identity before averaging over random clocks.
-/

namespace Pointwise63.MeshJumps

def part (n : Nat) : Nat :=
  if 0<n ∧ n%2=0 then part (n/2) else n
termination_by n
decreasing_by omega

def halves (n : Nat) : Nat :=
  if 0<n ∧ n%2=0 then 1 + halves (n/2) else 0
termination_by n
decreasing_by omega

theorem exact_scale (n : Nat) : 2^(halves n) * part n = n := by
  rw [halves,part]
  split
  · rw [Nat.pow_add,Nat.pow_one,Nat.mul_assoc,exact_scale (n/2)]
    omega
  · simp
termination_by n
decreasing_by omega

theorem triple_part (n : Nat) : part (3*n) = 3*part n := by
  rw [part.eq_1 (3*n),part.eq_1 n]
  split
  · split
    · rw [show 3*n/2=3*(n/2) by omega,triple_part (n/2)]
    · omega
  · split
    · omega
    · rfl
termination_by n
decreasing_by omega

/-- k updates, starting from an odd numerator at level m+k and reaching
    level m. The initial factors of two are dealt with separately. -/
def advance (m : Nat) (k x : Nat) : Nat :=
  match k with
  | 0 => x
  | j+1 => advance m j (part (x+3^(m+j)))

def duration (m : Nat) (k x : Nat) : Nat :=
  match k with
  | 0 => 0
  | j+1 => halves (x+3^(m+j)) + duration m j (part (x+3^(m+j)))

def A (m p : Nat) : Nat := advance 0 m (part p)
def U (x : Nat) : Nat := part (3*x+1)

theorem triple (m x : Nat) :
    advance 0 (m+1) (3*x) = U (advance 0 m x) := by
  induction m generalizing x with
  | zero => simp [advance,U]
  | succ m ih =>
    rw [advance.eq_2,advance.eq_2 0 x]
    rw [Nat.zero_add,Nat.zero_add,Nat.pow_succ',← Nat.mul_add,triple_part,ih]

theorem triple_endpoint (m p : Nat) :
    A (m+1) (3*p) = U (A m p) := by
  rw [A,triple_part,triple,A]

theorem congruence (m k x : Nat) :
    ∃ c, 2^(duration m k x) * advance m k x = x + 3^m*c := by
  induction k generalizing x with
  | zero => exact ⟨0,by simp [duration,advance]⟩
  | succ k ih =>
    let v := x+3^(m+k)
    obtain ⟨c,hc⟩ := ih (part v)
    refine ⟨3^k + 2^(halves v)*c,?_⟩
    rw [duration,advance,Nat.pow_add 2,Nat.mul_assoc]
    change 2^(halves v)*(2^(duration m k (part v))*advance m k (part v))=_
    rw [hc,Nat.mul_add,exact_scale]
    unfold v
    rw [Nat.pow_add]
    grind

theorem total_congruence (m k p : Nat) :
    (2^(halves p + duration m k (part p)) * advance m k (part p)) % 3^m =
        p % 3^m := by
  obtain ⟨c,hc⟩ := congruence m k (part p)
  rw [Nat.pow_add 2,Nat.mul_assoc,hc,Nat.mul_add,exact_scale,
      Nat.mul_left_comm (2^(halves p)),Nat.add_mul_mod_self_left]

theorem split (m k x : Nat) :
    advance 0 (m+k) x = advance 0 m (advance m k x) := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih =>
    rw [← Nat.add_assoc,advance.eq_2,advance.eq_2 m,Nat.zero_add,ih]

theorem omitted (y : Nat) (hy : 0<y) :
    ∃ e, 0<e ∧ 0<2^e*y-1 ∧ (2^e*y-1)%3≠0 := by
  by_cases h : (2*y-1)%3=0
  · exact ⟨2,by decide,by change 0<4*y-1; omega,by change (4*y-1)%3≠0; omega⟩
  · exact ⟨1,by decide,by change 0<2*y-1; omega,h⟩

end Pointwise63.MeshJumps

#print axioms Pointwise63.MeshJumps.triple_endpoint
#print axioms Pointwise63.MeshJumps.total_congruence
#print axioms Pointwise63.MeshJumps.split
#print axioms Pointwise63.MeshJumps.omitted
