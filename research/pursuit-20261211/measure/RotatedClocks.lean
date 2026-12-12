import Gate
import Pointwise63Slide

/-!
For the actual integer x measure shortcut time t at odd endpoints,
and odd count d. The normalized clock phase is 4^d / 2^t.
We verify the early crossings of every exponent before a first visit,
a ternary residue test equivalent to convergence, and the cleared
arithmetic of the weighted lift.
-/
namespace RotatedClocks

open Pointwise63.Atoms

def atPhase (x t k : Nat) : Prop :=
  run x t % 2 = 1 ∧ 2 * odds x t = t + k

theorem cross {x t k : Nat} (ht : t+k < 2 * odds x t) :
    ∃ i, i < t ∧ atPhase x i k := by
  induction t with
  | zero => simp [odds] at ht
  | succ t ih =>
    by_cases p : t+k < 2 * odds x t
    · obtain ⟨i,a,b⟩ := ih p
      exact ⟨i,by omega,b⟩
    · rw [odds] at ht
      exact ⟨t,by omega,by omega,by omega⟩

theorem cover {x n j k : Nat} (hx : 0 < x) (small : x^4 ≤ 2^j)
    (miss : ∀ i, i ≤ n → run x i ≠ 1) (room : 7*k+2*j < n) :
    ∃ t, t < n ∧ atPhase x t k ∧ k ≤ odds x t ∧ odds x t ≤ 4*k+j := by
  have above : ∀ i, i ≤ n → 1 < run x i := by
    intro i hi
    have := Gate.positive hx i
    have := miss i hi
    omega
  have := OneBit.bias small above
  obtain ⟨t,lt,o,p⟩ := cross (x:=x) (t:=n) (k:=k) (by omega)
  have := Gate.through x t
  have := OneBit.bias (n:=t) small (fun i hi => above i (by omega))
  exact ⟨t,lt,⟨o,p⟩,by omega,by omega⟩

theorem turns {x : Nat} (hx : 0 < x) (miss : ∀ t, run x t ≠ 1)
    (h z K : Nat) (hz : z%3 ≠ 0) :
    ∃ t k, atPhase x t k ∧ K ≤ k ∧ k < K+2*3^h ∧
      K ≤ odds x t ∧ 2^k % 3^(h+1) = z % 3^(h+1) ∧
      4^(odds x t) = 2^t * 2^k := by
  have u : 2^K % 3 ≠ 0 := by
    intro hn
    have c : Nat.Coprime 3 2 := by decide
    have d := (c.pow_right K).dvd_of_dvd_mul_left
       (show 3 ∣ 2^K*1 from by simpa using Nat.dvd_of_mod_eq_zero hn)
    exact (by decide : ¬3∣1) d
  obtain ⟨i,hi,e⟩ := Pointwise63Slide.unit_grid h (2^K) z u hz
  have sm : x^4 ≤ 2^(x^4) := Nat.le_of_lt (Nat.lt_two_pow_self)
  obtain ⟨t,_,p,l,_⟩ := cover (n:=7*(K+i)+2*(x^4)+1) hx sm
    (fun t _ => miss t) (k:=K+i) (by omega)
  refine ⟨t,K+i,p,by omega,by omega,by omega,?_,?_⟩
  · rw [Nat.add_comm K i,Nat.pow_add,e]
  · rw [← Nat.pow_mul (a:=2) (m:=2),p.2,Nat.pow_add]

def latePhase (x t : Nat) : Prop :=
  ∃ d, ∀ i, d ≤ odds x i → run x i % 2 = 1 → i%2 = t%2

theorem stabilizes {x : Nat} (hx : 0 < x) :
    (∃ n, run x n = 1) ↔ ∃ t, latePhase x t := by
  constructor
  · rintro ⟨n,h⟩
    refine ⟨n,n,?_⟩
    intro i hi o
    obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_trans hi (Gate.through x i))
    rw [(Gate.add _ _ _).1,h] at o
    rcases Gate.alternating m with a|a <;> omega
  · rintro ⟨t,d,st⟩
    apply Classical.byContradiction
    intro neg
    have miss : ∀ i, run x i ≠ 1 := fun i hi => neg ⟨i,hi⟩
    have out (k : Nat) (hk : d ≤ k) : t%2=k%2 := by
      have sm : x^4 ≤ 2^(x^4) := Nat.le_of_lt (Nat.lt_two_pow_self)
      obtain ⟨i,_,p,l,_⟩ := cover (n:=7*k+2*(x^4)+1) hx sm
        (fun i _ => miss i) (k:=k) (by omega)
      have := st i (by omega) p.1
      have := p.2
      omega
    have := out d (by omega)
    have := out (d+1) (by omega)
    omega

#print axioms cross
#print axioms cover
#print axioms turns
#print axioms stabilizes


open Fiber Decode Symbolic63.Horizon

structure Row (x d : Nat) (g : List Nat) (y : Nat) : Prop where
  pos : Positive g
  count : g.length = d
  odd : y % 2 = 1
  eqn : 2^g.sum*y = 3^g.length*x + num g

variable {x d y z : Nat} {g u : List Nat}

theorem lift (hd : 0 < d) (pos : Positive g) (len : g.length=d)
    (odd : y%2=1) (cong : Diagonal.congruent g y) :
    ∃ x, x%2=1 ∧ Row x d g y ∧ ∀ z, Row z d g y → x=z := by
  obtain ⟨x,hx,eq⟩ := Diagonal.source g y (by omega) pos cong
  have ht : 0 < g.sum := by
    cases g with
    | nil => simp at len; omega
    | cons a g => have := pos a (by simp); simp; omega
  have p := LocalHit.realize hx (by omega) g pos eq
  have o := (Parity.first_bit p
    (show good g.sum g.length (num g) g from ⟨pos,rfl,by omega,by simp⟩) ht).mpr rfl
  refine ⟨x,o,⟨pos,len,odd,eq⟩,?_⟩
  intro z row
  apply Nat.eq_of_mul_eq_mul_left (show 0<3^g.length from Nat.pow_pos (by decide))
  have := row.eqn
  omega

theorem realize (hx : x%2=1) (hd : 0<d) : ∃ g y, Row x d g y := by
  obtain ⟨t,o,c⟩ := Gate.endpoint (x:=x) (by omega) d
  obtain ⟨a,h⟩ := Gate.make (x:=x) (by omega) t
  have ht : 0<t := by have := Gate.through x t; omega
  obtain ⟨g,p,l,tg,e,_⟩ := (LocalHit.path_iff (by omega) (Gate.positive (by omega) _) ht).mp ⟨h,hx⟩
  exact ⟨g,run x t,p,l.trans c,o,by rw [tg,l,e]⟩

theorem end_time {t r : Nat} (a : run x t%2=1) (b : run x r%2=1)
    (count : odds x t=odds x r) : t=r := by
  have up (i j : Nat) (p : run x i%2=1) (lt : i<j) :
      odds x i < odds x j := by
    obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le lt
    rw [(Gate.add _ _ _).2,odds,p]
    omega
  by_cases e : t < r
  · have := up _ _ a e
    omega
  · by_cases l : r < t
    · have := up _ _ b l
      omega
    · omega

theorem read (hx : 0<x) (h : Row x d g y) :
    run x g.sum = y ∧ odds x g.sum = d := by
  have := h.odd
  obtain ⟨r,q⟩ := Gate.read (LocalHit.realize hx (by omega) g h.pos h.eqn)
  exact ⟨r,q.trans h.count⟩

theorem unique (hx : 0<x) (h : Row x d g y) (r : Row x d u z) :
    g=u ∧ y=z := by
  obtain ⟨a,b⟩ := read hx h
  obtain ⟨c,e⟩ := read hx r
  have eq : g.sum=u.sum := end_time (x:=x)
    (by rw [a,h.odd]) (by rw [c,r.odd]) (b.trans e.symm)
  have yz : y=z := by rw [←a,←c,eq]
  exact ⟨LocalHit.unique h.pos r.pos (h.count.trans r.count.symm)
    eq h.eqn (by rw [yz]; exact r.eqn),yz⟩

theorem cutoff (hx : 0<x) (size : x≤2^d) (h : Row x d g y) :
    g.sum ≤ 3*d ∧ y ≤ 2^(3*d) := by
  have := h.odd
  have b := Diagonal.scale (LocalHit.realize hx (by omega) g h.pos h.eqn)
  rw [h.count] at b
  have c : 2^g.sum*y ≤ 2^(3*d) := by
    rw [show 3*d=2*d+d by omega, Nat.pow_add,Nat.pow_mul]
    exact Nat.le_trans b (Nat.mul_le_mul_left _ size)
  exact ⟨(Nat.pow_le_pow_iff_right (by decide : 1<2)).mp
      (Nat.le_trans (Nat.le_mul_of_pos_right _ (by omega)) c),
    Nat.le_trans (Nat.le_mul_of_pos_left _ (Nat.two_pow_pos _)) c⟩

/-- Cleared denominator and square weight at tilt 2. -/
theorem square (h : Row x d g y) :
    (2^g.sum*y - num g)^2 = 9^d * x^2 := by
  rw [h.eqn, Nat.add_sub_cancel, h.count,Nat.mul_pow,← Nat.pow_mul,
    Nat.mul_comm d 2,Nat.pow_mul]

#print axioms lift
#print axioms realize
#print axioms unique
#print axioms cutoff
#print axioms square

end RotatedClocks
