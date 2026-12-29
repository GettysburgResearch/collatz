import TwoData

/-! Ordinary consequences of the bounded meeting theorem. -/

namespace RelaxedBridge

theorem orbit_add (i j x : Nat) : orbit (i+j) x = orbit j (orbit i x) := by
  induction i generalizing x with
  | zero => simp [orbit]
  | succ i ih => rw [Nat.succ_add, orbit, orbit, ih]

theorem Good.prev {x} (h : Good (T x)) : Good x := by
  obtain ⟨i, hi⟩ := h
  exact ⟨i+1, hi⟩

theorem Good.next {x} (h : Good x) : Good (T x) := by
  obtain ⟨i, hi⟩ := h
  cases i with
  | zero =>
    rw [orbit] at hi
    rw [hi]
    exact ⟨1, rfl⟩
  | succ i => exact ⟨i, hi⟩

theorem Good.forward {x} (h : Good x) (l) : Good (orbit l x) := by
  induction l generalizing x with
  | zero => exact h
  | succ l ih => exact ih h.next

theorem Walk.zero {x z l e} (p : Walk x z l e) (h : e = 0) : orbit l x = z := by
  induction p with
  | stop x => rfl
  | usual _ ih => exact ih h
  | edit => contradiction

theorem Walk.append {x z l e} (p : Walk x z l e) (j) : Walk x (orbit j z) (l+j) e := by
  induction p with
  | stop x =>
    rw [Nat.zero_add]
    induction j generalizing x with
    | zero => exact .stop _
    | succ j ih => exact .usual (ih (T x))
  | usual _ ih => rw [Nat.succ_add]; exact .usual ih
  | edit ho _ ih => rw [Nat.succ_add]; exact .edit ho ih

theorem jump_eq (x) (h : x % 2 = 1) : jump x = T (9*x+4) := by
  unfold T jump
  split <;> omega

theorem Walk.erase {x z l e} (p : Walk x z l e) (gz : Good z)
    (test : ∀ n, n % 2 = 1 → Good (9*n+4) → Good n) : Good x := by
  induction p with
  | stop => exact gz
  | usual _ ih => exact (ih gz).prev
  | @edit n z l e hn _ ih =>
    have hg := ih gz
    rw [jump_eq n hn] at hg
    exact test n hn hg.prev

theorem smaller_orbit {n} (gt : 1 < n)
    (prior : ∀ m, 0 < m → m < n → Good m) :
    ∃ b e z, b ≤ 55 ∧ e ≤ 2 ∧ Walk n z b e ∧ Good z := by
  obtain ⟨m, b, e, l, hm, hmn, hb, he, _, _, p⟩ := two_edit_meeting n gt
  exact ⟨b, e, orbit l m, hb, he, p, (prior m hm (by omega)).forward l⟩

/-- The forward path starts at n itself. Its first 55 halvings include
    every edit. No smaller starting integer is substituted on that path. -/
theorem least_counterexample_repair {n : Nat} (hn : 0 < n) (bad : ¬ Good n)
    (prior : ∀ m, 0 < m → m < n → Good m) :
    ∃ b e z j, b ≤ 55 ∧ 1 ≤ e ∧ e ≤ 2 ∧ Walk n z b e ∧ orbit j z = 1 ∧
      Raw n 1 (b+j) e := by
  have h1 : n ≠ 1 := by intro he; apply bad; exact ⟨0, he⟩
  obtain ⟨b, e, z, hb, he, p, j, hj⟩ := smaller_orbit (n := n) (by omega) prior
  have hpos : 1 ≤ e := by
    by_cases h : e = 0
    · exact False.elim (bad ⟨b+j, by rw [orbit_add, p.zero h, hj]⟩)
    omega
  have raw := (p.append j).raw
  rw [hj] at raw
  exact ⟨b, e, z, j, hb, hpos, he, p, hj, raw⟩

/-- G(9n+4) means that starting at odd n, one extra multiplication at
    the very first raw even site is sufficient. -/
theorem collatz_iff_first_even :
    (∀ n, 0 < n → Good n) ↔ (∀ n, n % 2 = 1 → Good (9*n+4) → Good n) := by
  constructor
  · intro all n odd _
    exact all n (by omega)
  · intro test n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro hn
      by_cases h : n = 1
      · exact ⟨0, h⟩
      obtain ⟨_, _, _, _, _, p, hz⟩ :=
        smaller_orbit (n := n) (by omega) (fun m hm lt => ih m lt hm)
      exact p.erase hz test

#print axioms two_edit_meeting
#print axioms least_counterexample_repair
#print axioms collatz_iff_first_even

end RelaxedBridge
