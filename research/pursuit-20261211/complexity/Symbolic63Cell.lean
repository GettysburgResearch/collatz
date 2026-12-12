import Std

/-!
Overlapping equal factors force the next cell to consist of at most 32 copies
of one short initial segment. The final copy may be incomplete. All coordinates
are zero-based. No assumption is needed about the number of distinct symbols.
-/

namespace Symbolic63

theorem next_cell_period {α : Type} (w : Nat → α) (a m u v : Nat)
    (hu : u < v) (hv : v < m)
    (heq : ∀ j < 3*m, w (a+u+j) = w (a+v+j)) :
    ∀ i, i+(v-u) < m → w (a+m+i) = w (a+m+(i+(v-u))) := by
  intro i hi
  have h := heq (m+i-u) (by omega)
  rw [show a+u+(m+i-u) = a+m+i by omega,
      show a+v+(m+i-u) = a+m+(i+(v-u)) by omega] at h
  exact h

theorem period_remainder {α : Type} (w : Nat → α) (m r : Nat) (hr : 0 < r)
    (hp : ∀ i, i+r < m → w i = w (i+r)) :
    ∀ i < m, w i = w (i%r) := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi
    by_cases h : i < r
    · rw [Nat.mod_eq_of_lt h]
    have ha := hp (i-r) (by omega)
    have hb := ih (i-r) (by omega) (by omega)
    have hm := Nat.add_mod_right (i-r) r
    rw [show i-r+r = i by omega] at ha hm
    exact ha.symm.trans (hb.trans (congrArg w hm.symm))

theorem largest_small_multiple (m r : Nat) (hr : 0 < r) (h : r ≤ m/16) :
    ∃ s, r ∣ s ∧ 16*s ≤ m ∧ m < 32*s ∧ m < 16*(s+r) ∧
      (∀ t, r ∣ t → 16*t ≤ m → t ≤ s) := by
  let q := m/16/r
  let s := r*q
  have hq : 0 < q := Nat.div_pos h hr
  have hlow : r ≤ s := by
    have hh := Nat.mul_le_mul_left r (show 1 ≤ q by omega)
    simpa [s] using hh
  have hup : s ≤ m/16 := by
    unfold s q
    rw [Nat.mul_comm]
    exact Nat.div_mul_le_self _ _
  have hnext : m/16 < s+r := by
    have hh := Nat.lt_mul_div_succ (m/16) hr
    rw [Nat.mul_add,Nat.mul_one] at hh
    exact hh
  refine ⟨s,⟨q,rfl⟩,by omega,by omega,by omega,?_⟩
  rintro t ⟨k,rfl⟩ ht
  have hk : k ≤ q := (Nat.le_div_iff_mul_le hr).mpr (by
    rw [Nat.mul_comm]
    omega)
  exact Nat.mul_le_mul_left r hk

/-- `u` and `v` are distinct starts in the cell beginning at `a`.
The next cell begins at `a+m`. A position `i` in that cell belongs to
copy number `i/s` and uses symbol `i%s` from its initial segment. -/
theorem next_cell_copies {α : Type} (w : Nat → α) (a m u v : Nat)
    (hu : u < v) (hv : v < m)
    (heq : ∀ j < 3*m, w (a+u+j) = w (a+v+j))
    (hsmall : v-u ≤ m/16) :
    ∃ s, s % (v-u) = 0 ∧ 16*s ≤ m ∧ m < 32*s ∧ m < 16*(s+(v-u)) ∧
      (∀ t, (v-u) ∣ t → 16*t ≤ m → t ≤ s) ∧
      (∀ i < m, w (a+m+i) = w (a+m+i%s) ∧ i/s < 32) := by
  have hp := next_cell_period w a m u v hu hv heq
  have hr := period_remainder (fun i => w (a+m+i)) m (v-u) (by omega) hp
  obtain ⟨s,hd,hl,hb,hn,hm⟩ := largest_small_multiple m (v-u) (by omega) hsmall
  have hs : 0 < s := by omega
  refine ⟨s,Nat.mod_eq_zero_of_dvd hd,hl,hb,hn,hm,?_⟩
  intro i hi
  have ht := Nat.mod_lt i hs
  have hx := hr (i%s) (by omega)
  rw [Nat.mod_mod_of_dvd i hd] at hx
  exact ⟨(hr i hi).trans hx.symm,(Nat.div_lt_iff_lt_mul hs).mpr (by omega)⟩

end Symbolic63

#print axioms Symbolic63.next_cell_period
#print axioms Symbolic63.largest_small_multiple
#print axioms Symbolic63.next_cell_copies
