import UpperRepresentative

namespace Collatz.LeastCoreCrossing

open Collatz.UpperRepresentative

def Good (n : Nat) : Prop := ∃ t, run t n = 1

theorem good_step (n : Nat) : Good (step n) ↔ Good n := by
  constructor
  · rintro ⟨t, ht⟩
    exact ⟨t+1, ht⟩
  · rintro ⟨t, ht⟩
    cases t with
    | zero =>
      have hn : n=1 := ht
      rw [hn]
      exact ⟨1, by decide⟩
    | succ t => exact ⟨t, ht⟩

private noncomputable def mark (n : Nat) : Nat := by
  classical
  exact if Good n then 1 else 0

private theorem mark_step (n : Nat) : mark (step n) = mark n := by
  classical
  simp only [mark, good_step]

private theorem same_good {n m : Nat} (h : mark n = mark m) : Good n ↔ Good m := by
  classical
  by_cases hn : Good n <;> by_cases hm : Good m <;> simp_all [mark]

/-- This floor follows from selecting the least core of an ordinary counterexample. -/
def SmoothFloor (u : Nat) : Prop :=
  ∀ a, 0 < a → a < u → ∀ j, Good (3^j * a)

private theorem odd_part (n : Nat) (hn : 0<n) :
    ∃ j a : Nat, 0<a ∧ a%2=1 ∧ n=2^j*a := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases odd : n%2=1
    · exact ⟨0,n,hn,odd,by simp⟩
    · obtain ⟨j,a,ha,ho,hv⟩ := ih (n/2) (by omega) (by omega)
      refine ⟨j+1,a,ha,ho,?_⟩
      have hn2 : n=2*(n/2) := by omega
      calc
        n = 2*(n/2) := hn2
        _ = 2*(2^j*a) := by rw [hv]
        _ = 2^(j+1)*a := by rw [Nat.pow_succ]; ac_rfl

structure OddRun (x : Nat) where
  d : Nat
  a : Nat
  pos : 0 < a
  odd : a%2=1
  shape : x+1=2^(d+1)*a

theorem has_odd_run {x : Nat} (hx : x%2=1) : Nonempty (OddRun x) := by
  obtain ⟨j,a,ha,ho,hv⟩ := odd_part ((x+1)/2) (by omega)
  refine ⟨⟨j,a,ha,ho,?_⟩⟩
  calc
    x+1 = 2*((x+1)/2) := by omega
    _ = 2*(2^j*a) := by rw [hv]
    _ = 2^(j+1)*a := by rw [Nat.pow_succ]; ac_rfl

def OddRun.top {x : Nat} (r : OddRun x) := 3^(r.d+1)*r.a
def OddRun.entry {x : Nat} (r : OddRun x) := (r.top-1)/2
def OddRun.single {x : Nat} (r : OddRun x) := r.top%4=3

private theorem odd_pow3 (d : Nat) : 3^d%2=1 := by
  induction d with
  | zero => decide
  | succ d ih => rw [Nat.pow_succ, Nat.mul_mod, ih]

private theorem top_odd {x : Nat} (r : OddRun x) : r.top%2=1 := by
  simp [OddRun.top, Nat.mul_mod, odd_pow3, r.odd]

private theorem run_last (k n : Nat) : run (k+1) n = step (run k n) := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih => exact ih (step n)

theorem actual_entry {x : Nat} (r : OddRun x) :
    run (r.d+2) x = r.entry := by
  have inp : x=2^(r.d+1)*r.a-1 := by have := r.shape; omega
  have hr : run (r.d+1) x = r.top-1 := (congrArg (run (r.d+1)) inp).trans (all_odd _ _ r.pos)
  rw [run_last, hr]
  change step (r.top-1) = (r.top-1)/2
  have := top_odd r
  unfold step
  split <;> omega

theorem entry_bad {x : Nat} (r : OddRun x) (hb : ¬Good x) : ¬Good r.entry := by
  have h := invariant_run mark_step (r.d+2) x
  rw [actual_entry r] at h
  exact fun he => hb ((same_good h).mp he)

theorem upper_agrees {x : Nat} (r : OddRun x) (hs : r.single) :
    Good (2*x+1) ↔ Good x := by
  have hi := first_exit_labels mark mark_step (r.d+1) r.a r.pos hs
  have fac : 2^(r.d+1+1)*r.a=2*(2^(r.d+1)*r.a) := by
    rw [Nat.pow_succ]; ac_rfl
  rw [fac, ←r.shape] at hi
  exact same_good (by simpa [Nat.mul_add] using hi)

theorem lower_agrees {x : Nat} (r : OddRun x) (hs : ¬r.single) :
    Good ((x-1)/2) ↔ Good x := by
  have ht := top_odd r
  have hn : r.top%4≠3 := hs
  have fac : r.top = 3*(3^r.d*r.a) := by unfold OddRun.top; rw [Nat.pow_succ]; ac_rfl
  rw [fac] at ht hn
  have hi := first_exit_labels mark mark_step r.d r.a r.pos (by omega)
  have hfac : 2^(r.d+1)*r.a=2*(2^r.d*r.a) := by rw [Nat.pow_succ]; ac_rfl
  have hx := r.shape
  rw [hfac] at hx
  have heq : 2^(r.d+1)*r.a-1=x := by have := r.shape; omega
  rw [heq] at hi
  have hout : 2^r.d*r.a-1=(x-1)/2 := by omega
  rw [hout] at hi
  exact (same_good hi).symm

private theorem single_form {x : Nat} (r : OddRun x) (hs : r.single) :
    r.entry % 6=1 ∧ 2*r.entry+1=r.top := by
  have ht : r.top=3*(3^r.d*r.a) := by unfold OddRun.top; rw [Nat.pow_succ]; ac_rfl
  have h : r.top%4=3 := hs
  unfold OddRun.entry
  constructor <;> omega

/-- At a singleton with a paid cofactor the next physical run must cross. -/
theorem paid_crossing {x u : Nat} (floor : SmoothFloor u) (r : OddRun x)
    (hb : ¬Good x) (hs : r.single) (ha : r.a < u) :
    6*u < r.entry ∧ ∀ next : OddRun r.entry, ¬next.single := by
  have goodUp : Good (2*r.entry+1) := by
    rw [(single_form r hs).2]
    exact floor r.a r.pos ha (r.d+1)
  have hy := entry_bad r hb
  have stopped (next : OddRun r.entry) : ¬next.single :=
    fun sn => hy ((upper_agrees next sn).mp goodUp)
  refine ⟨?_,stopped⟩
  have hr := (single_form r hs).1
  obtain ⟨next⟩ := has_odd_run (x := r.entry) (by omega)
  have low := lower_agrees next (stopped next)
  apply Classical.byContradiction
  intro small
  have none : r.entry ≠ 1 := fun h => hy (h ▸ ⟨0,rfl⟩)
  have safe := floor (r.entry/6) (by omega) (by omega) 1
  apply hy
  apply low.mp
  have hnum : (r.entry-1)/2=3*(r.entry/6) := by omega
  simpa only [hnum, Nat.pow_one] using safe

private theorem half_cofactor {x : Nat} (r : OddRun x) : 2*r.a≤x+1 := by
  have hh : 0<2^r.d := Nat.pow_pos (by decide)
  have h := Nat.mul_le_mul_right r.a (show 2 ≤ 2^(r.d+1) by rw [Nat.pow_succ]; omega)
  simpa only [←r.shape] using h

theorem small_bad_crossing {x u : Nat} (floor : SmoothFloor u) (r : OddRun x)
    (hx : 1<x) (hb : ¬Good x) (small : x<2*u-1) :
    r.single ∧ 6*u < r.entry ∧ ∀ next : OddRun r.entry, ¬next.single := by
  have oddx : x%2=1 := by
    have hp := r.shape
    rw [Nat.pow_succ] at hp
    have he : 2^r.d*2*r.a=2*(2^r.d*r.a) := by ac_rfl
    omega
  have low := floor ((x-1)/2) (by omega) (by omega) 0
  have hs : r.single := by
    apply Classical.byContradiction
    intro no
    exact hb ((lower_agrees r no).mp (by simpa using low))
  have hm := half_cofactor r
  exact ⟨hs,paid_crossing floor r hb hs (by omega)⟩


/-- A chain records actual successive singleton exits. The terminal site crosses
    the threshold and its next maximal odd run has a nonsingleton exit. -/
inductive CrossesIn (u : Nat) : Nat → Nat → Prop
  | first {x} (r : OddRun x) (hs : r.single) (crosses : 6*u<r.entry)
      (stops : ∀ next : OddRun r.entry, ¬next.single) : CrossesIn u x 1
  | later {x k} (r : OddRun x) (hs : r.single)
      (rest : CrossesIn u r.entry k) : CrossesIn u x (k+1)

private theorem paid_first {u x : Nat} (floor : SmoothFloor u) (r : OddRun x)
    (hb : ¬Good x) (hs : r.single) (ha : r.a<u) : CrossesIn u x 1 := by
  obtain ⟨cross,stop⟩ := paid_crossing floor r hb hs ha
  exact .first r hs cross stop

private theorem singleton_short {x : Nat} (r : OddRun x) (hs : r.single)
    (h : r.d=0) : 4*r.entry=3*x+1 := by
  have ht := (single_form r hs).2
  have hx := r.shape
  simp [OddRun.top,h] at ht
  simp [h] at hx
  omega

private theorem long_cofactor {x : Nat} (r : OddRun x) (h : r.d≠0) : 4*r.a≤x+1 := by
  cases hd : r.d with
  | zero => exact False.elim (h hd)
  | succ d =>
    have hx := r.shape
    rw [hd, Nat.pow_succ, Nat.pow_succ] at hx
    have hp : 0<2^d := Nat.pow_pos (by decide)
    have h4 : 4≤2^d*2*2 := by omega
    have hh := Nat.mul_le_mul_right r.a h4
    omega

private theorem low_entry_single {x u : Nat} (floor : SmoothFloor u) (r : OddRun x)
    (hb : ¬Good x) (hr : x%6=1) (h : x≤6*u) : r.single := by
  apply Classical.byContradiction
  intro no
  have hn : x≠1 := fun he => hb (he ▸ ⟨0,rfl⟩)
  have low := floor (x/6) (by omega) (by omega) 1
  have ha : (x-1)/2 = 3*(x/6) := by omega
  apply hb
  apply (lower_agrees r no).mp
  simpa [ha] using low

/-- Direct PR205 launch under the least smooth-core floor. -/
theorem direct_crossing {u : Nat} (floor : SmoothFloor u) (big : 5<u)
    (r : OddRun (3*u)) (hb : ¬Good (3*u)) (hs : r.single) :
    ∃ k, 1≤k ∧ k≤3 ∧ CrossesIn u (3*u) k := by
  by_cases hm : r.d=0
  · have h1 := singleton_short r hs hm
    have b1 := entry_bad r hb
    have res1 := (single_form r hs).1
    obtain ⟨q⟩ := has_odd_run (x:=r.entry) (by omega)
    have s1 := low_entry_single floor q b1 res1 (by omega)
    by_cases hq : q.d=0
    · have h2 := singleton_short q s1 hq
      have b2 := entry_bad q b1
      have res2 := (single_form q s1).1
      obtain ⟨v⟩ := has_odd_run (x:=q.entry) (by omega)
      obtain ⟨s2,cr,st⟩ := small_bad_crossing floor v (by omega) b2 (by omega)
      exact ⟨3,by decide,by decide,.later r hs (.later q s1 (.first v s2 cr st))⟩
    · have co := long_cofactor q hq
      exact ⟨2,by decide,by decide,.later r hs (paid_first floor q b1 s1 (by omega))⟩
  · have co := long_cofactor r hm
    exact ⟨1,by decide,by decide,paid_first floor r hb hs (by omega)⟩

/-- Recentered PR205 launch from its actual bad odd entry. -/
theorem recentered_crossing {u : Nat} (floor : SmoothFloor u) (big : 5<u)
    (odd : ((3*u-1)/2)%2=1) (bad : ¬Good ((3*u-1)/2)) :
    CrossesIn u ((3*u-1)/2) 1 := by
  obtain ⟨r⟩ := has_odd_run odd
  obtain ⟨hs,cr,st⟩ := small_bad_crossing floor r (by omega) bad (by omega)
  exact .first r hs cr st

#print axioms actual_entry
#print axioms small_bad_crossing
#print axioms direct_crossing
#print axioms recentered_crossing

end Collatz.LeastCoreCrossing
