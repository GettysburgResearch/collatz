import Window

/-!
Actual positive orbits for the shortcut map, a small base verified by the kernel,
and the exact affine and distortion identities on a least failing orbit.
-/
namespace Collatz.Gaps

def T (x : Nat) : Nat := if x % 2 = 0 then x / 2 else (3*x+1) / 2

def iter (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => iter (T x) n

theorem iter_add (x a b : Nat) : iter x (a+b) = iter (iter x a) b := by
  induction a generalizing x with
  | zero => simp [iter]
  | succ a ih => rw [Nat.succ_add, iter, iter, ih]

theorem T_pos {x : Nat} (h : 0 < x) : 0 < T x := by
  unfold T
  split <;> omega

theorem iter_pos {x : Nat} (h : 0 < x) (n : Nat) : 0 < iter x n := by
  induction n generalizing x with
  | zero => exact h
  | succ n ih => exact ih (T_pos h)

def Hit (x : Nat) := ∃ n, iter x n = 1

/-- The ordinary positive-integer conjecture with the odd step followed by one halving. -/
def ReachesOne := ∀ x : Nat, 0 < x → Hit x

theorem hit_of_iter {x n : Nat} (h : Hit (iter x n)) : Hit x := by
  obtain ⟨j,hj⟩ := h
  exact ⟨n+j, by rw [iter_add,hj]⟩

private def hits (x : Nat) : Nat → Bool
  | 0 => decide (x = 1)
  | n+1 => decide (x = 1) || hits (T x) n

private theorem hits_sound {x n : Nat} (h : hits x n = true) : Hit x := by
  induction n generalizing x with
  | zero =>
    simp [hits] at h
    exact ⟨0,h⟩
  | succ n ih =>
    simp [hits] at h
    rcases h with h | h
    · exact ⟨0,h⟩
    · exact hit_of_iter (n := 1) (ih h)

private def small : Nat → Bool
  | 0 => true
  | n+1 => small n && hits (n+1) 160

private theorem small_sound {n : Nat} (h : small n = true) (x : Nat)
    (hx : 0 < x) (hl : x ≤ n) : Hit x := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp [small] at h
    by_cases hh : x = n+1
    · subst x
      exact hits_sound h.2
    exact ih h.1 (by omega)

set_option maxRecDepth 4000 in
set_option maxHeartbeats 3000000 in
theorem small_checked (x : Nat) (hx : 0 < x) (hl : x ≤ 200) : Hit x :=
  small_sound (n := 200) (by decide +kernel) x hx hl

structure First (m : Nat) : Prop where
  pos : 0 < m
  fails : ¬ Hit m
  below : ∀ x, 0 < x → x < m → Hit x

theorem first_failure (h : ¬ ReachesOne) : ∃ m, First m := by
  apply Classical.byContradiction
  intro hc
  apply h
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    intro hm
    apply Classical.byContradiction
    intro hf
    exact hc ⟨m,hm,hf,fun x hx hxm => ih x hxm hx⟩

theorem First.large {m : Nat} (h : First m) : 200 < m := by
  exact Nat.lt_of_not_ge (fun hl => h.fails (small_checked m h.pos hl))

theorem First.floor {m : Nat} (h : First m) (n : Nat) : m ≤ iter m n := by
  exact Nat.le_of_not_gt (fun hn => h.fails
    (hit_of_iter (h.below _ (iter_pos h.pos n) hn)))

theorem First.odd {m : Nat} (h : First m) : m % 2 = 1 := by
  have hf : m ≤ T m := h.floor 1
  have hm := h.pos
  unfold T at hf
  split at hf <;> omega

private theorem peel (x : Nat) (hx : 0 < x) :
    ∃ a y, y % 2 = 1 ∧ iter x a = y ∧ 2^a*y = x := by
  induction x using Nat.strongRecOn with
  | ind x ih =>
    by_cases h : x % 2 = 1
    · exact ⟨0,x,h,rfl,by simp⟩
    obtain ⟨a,y,hy,hi,he⟩ := ih (x/2) (by omega) (by omega)
    have ht : T x = x/2 := by simp [T, show x%2=0 by omega]
    exact ⟨a+1,y,hy, by rw [iter,ht,hi], by
      rw [Nat.pow_succ, Nat.mul_comm (2^a) 2, Nat.mul_assoc,he]
      omega⟩

theorem next_odd (x : Nat) (hx : x%2 = 1) :
    ∃ a y, 0 < a ∧ y%2 = 1 ∧ iter x a = y ∧ 2^a*y = 3*x+1 := by
  obtain ⟨a,y,hy,hi,he⟩ := peel (T x) (T_pos (by omega))
  have ht : T x = (3*x+1)/2 := by simp [T,hx]
  exact ⟨a+1,y,by omega,hy,hi,by
    rw [Nat.pow_succ, Nat.mul_comm (2^a) 2, Nat.mul_assoc, he, ht]
    omega⟩

/-- The numerator of Z with common denominator 2^w.sum.
The gaps are in reverse order, most recent first. -/
def offset : List Nat → Nat
  | [] => 0
  | _::w => 2^w.sum + 3*offset w

structure Trace (m g : Nat) (w : List Nat) (y : Nat) : Prop where
  len : w.length = g
  positive : ∀ a ∈ w, 0 < a
  odd : y % 2 = 1
  reach : iter m w.sum = y
  affine : 2^w.sum * y = offset w + 3^g * m
  distortion : 2^w.sum * y * m^g ≤ (3*m+1)^g * m
  height : 2^g * (y+1) ≤ 3^g * (m+1)

theorem Trace.extend {m g y z a : Nat} {w : List Nat} (h : Trace m g w y)
    (hy : m ≤ y) (ha : 0 < a) (hz : z%2 = 1) (hi : iter y a = z)
    (he : 2^a*z = 3*y+1) : Trace m (g+1) (a::w) z := by
  have hstep : 2^(a::w).sum*z = 2^w.sum * (3*y+1) := by
    rw [List.sum_cons, Nat.add_comm a, Nat.pow_add, Nat.mul_assoc, he]
  refine ⟨by simp [h.len], ?_,hz,?_,?_,?_,?_⟩
  · intro b hb
    rcases List.mem_cons.mp hb with hba | hb
    · exact hba ▸ ha
    · exact h.positive b hb
  · rw [List.sum_cons, Nat.add_comm a, iter_add, h.reach, hi]
  · rw [hstep, offset, Nat.pow_succ]
    calc
      _ = 2^w.sum + 3*(2^w.sum*y) := by grind
      _ = _ := by rw [h.affine]; grind
  · rw [hstep, Nat.pow_succ, Nat.pow_succ]
    have hmul : (3*y+1)*m ≤ (3*m+1)*y := by grind
    calc
      _ = (2^w.sum*m^g)*((3*y+1)*m) := by ac_rfl
      _ ≤ (2^w.sum*m^g)*((3*m+1)*y) := Nat.mul_le_mul_left _ hmul
      _ = (2^w.sum*y*m^g)*(3*m+1) := by ac_rfl
      _ ≤ ((3*m+1)^g*m)*(3*m+1) := Nat.mul_le_mul_right _ h.distortion
      _ = _ := by ac_rfl
  · have hh := Nat.mul_le_mul_right z (Nat.pow_le_pow_right (by decide : 0 < 2)
      (show 1 ≤ a by omega))
    rw [he] at hh
    have hmul : 2*(z+1) ≤ 3*(y+1) := by omega
    rw [Nat.pow_succ,Nat.pow_succ]
    calc
      _ = 2^g*(2*(z+1)) := Nat.mul_assoc _ _ _
      _ ≤ 2^g*(3*(y+1)) := Nat.mul_le_mul_left _ hmul
      _ = 2^g*(y+1)*3 := by ac_rfl
      _ ≤ 3^g*(m+1)*3 := Nat.mul_le_mul_right _ h.height
      _ = _ := by ac_rfl

theorem First.trace {m : Nat} (h : First m) (g : Nat) : ∃ w y, Trace m g w y := by
  induction g with
  | zero =>
    exact ⟨[],m,rfl,by simp,h.odd,rfl,by simp [offset],by simp,by simp⟩
  | succ g ih =>
    obtain ⟨w,y,hw⟩ := ih
    obtain ⟨a,z,ha,hz,hi,he⟩ := next_odd y hw.odd
    have hy : m ≤ y := by rw [← hw.reach]; exact h.floor _
    exact ⟨a::w,z,hw.extend hy ha hz hi he⟩

end Collatz.Gaps
