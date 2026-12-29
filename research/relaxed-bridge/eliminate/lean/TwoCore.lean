import Init

/-! Kernel-checkable dyadic certificates for two edited Collatz shortcuts. -/

namespace RelaxedBridge

def U (n : Nat) := 3 * n + 1

def T (n : Nat) := if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

def jump (n : Nat) := (27 * n + 13) / 2

def orbit : Nat → Nat → Nat
  | 0, n => n
  | l+1, n => orbit l (T n)

def oddInputs : Nat → Nat → Nat
  | 0, _ => 0
  | l+1, n => n % 2 + oddInputs l (T n)

def Good (n : Nat) : Prop := ∃ l, orbit l n = 1

/-- Forward shortcuts, with edits permitted only at odd departures.
    The third index counts halvings, the fourth counts extra moves. -/
inductive Walk : Nat → Nat → Nat → Nat → Prop
  | stop (n) : Walk n n 0 0
  | usual {n z l e} : Walk (T n) z l e → Walk n z (l+1) e
  | edit {n z l e} : n % 2 = 1 → Walk (jump n) z l e → Walk n z (l+1) (e+1)

/-- Raw relaxed operations, with the same two counters. -/
inductive Raw : Nat → Nat → Nat → Nat → Prop
  | stop (n) : Raw n n 0 0
  | halve {n z l e} : n % 2 = 0 → Raw (n/2) z l e → Raw n z (l+1) e
  | oddUp {n z l e} : n % 2 = 1 → Raw (U n) z l e → Raw n z l e
  | evenUp {n z l e} : n % 2 = 0 → Raw (U n) z l e → Raw n z l (e+1)

theorem Walk.raw {n z l e} (p : Walk n z l e) : Raw n z l e := by
  induction p with
  | stop x => exact .stop x
  | @usual x z l e _ ih =>
    rcases Nat.mod_two_eq_zero_or_one x with he | ho
    · apply Raw.halve he
      simpa [T, he] using ih
    · apply Raw.oddUp ho
      apply Raw.halve (by unfold U; omega)
      simpa [T, U, ho] using ih
  | @edit x z l e ho _ ih =>
    apply Raw.oddUp ho
    apply Raw.evenUp (by unfold U; omega)
    apply Raw.oddUp (by simp only [U]; omega)
    apply Raw.halve (by simp only [U]; omega)
    have h : U (U (U x)) / 2 = jump x := by simp only [U, jump]; omega
    rw [h]
    exact ih

def Meeting (n : Nat) : Prop :=
  ∃ m b e l, 0 < m ∧ 50 * m ≤ 49 * n ∧ b ≤ 55 ∧ e ≤ 2 ∧ l ≤ 30 ∧
    oddInputs l m ≤ 10 ∧ Walk n (orbit l m) b e

/-- Evaluate an affine segment w*k+x. One low bit of mask per halving.
    The budgets bound edits and ordinary odd departures, respectively. -/
def scan : Nat → Nat → Nat → Nat → Nat → Nat → (Nat → Nat → Bool) → Bool
  | 0, _, w, x, _, _, finish => finish w x
  | b+1, mask, w, x, e, q, finish =>
    if w % 2 = 0 then
      if mask % 2 = 0 then
        if x % 2 = 0 then scan b (mask/2) (w/2) (x/2) e q finish
        else if q = 0 then false
        else scan b (mask/2) (3*(w/2)) ((3*x+1)/2) e (q-1) finish
      else if x % 2 = 1 then
        if e = 0 then false
        else scan b (mask/2) (27*(w/2)) (jump x) (e-1) q finish
      else false
    else false

theorem scan_sound {b mask w x e q : Nat} {finish}
    (checked : scan b mask w x e q finish = true) (k : Nat) :
    ∃ v y i, i ≤ e ∧ finish v y = true ∧ Walk (w*k+x) (v*k+y) b i ∧
      (i = 0 → orbit b (w*k+x) = v*k+y ∧ oddInputs b (w*k+x) ≤ q) := by
  induction b generalizing mask w x e q with
  | zero =>
    exact ⟨w, x, 0, Nat.zero_le _, checked, .stop _, by simp [orbit, oddInputs]⟩
  | succ b ih =>
    rw [scan] at checked
    split at checked
    case isFalse => contradiction
    case isTrue hw =>
      have hs : w*k = 2*(w/2*k) := by
        rw [← Nat.mul_assoc, show 2*(w/2) = w by omega]
      split at checked
      · split at checked
        · rename_i hx
          obtain ⟨v, y, i, hi, hf, hp, hq⟩ := ih checked
          have hz : (w*k+x)%2 = 0 := by omega
          have hz' : T (w*k+x) = w/2*k+x/2 := by simp only [T, hz, if_true]; omega
          refine ⟨v, y, i, hi, hf, .usual (hz'.symm ▸ hp), ?_⟩
          intro h
          simpa [orbit, oddInputs, hz, hz'] using hq h
        · rename_i hx
          split at checked
          · contradiction
          · rename_i hpos
            obtain ⟨v, y, i, hi, hf, hp, hq⟩ := ih checked
            have hz : (w*k+x)%2 = 1 := by omega
            have hz' : T (w*k+x) = 3*(w/2)*k+(3*x+1)/2 := by
              simp [T, hz, Nat.mul_assoc]; omega
            refine ⟨v, y, i, hi, hf, .usual (hz'.symm ▸ hp), ?_⟩
            intro h
            obtain ⟨ha, hb⟩ := hq h
            rw [orbit, oddInputs, hz, hz', ha]
            omega
      · split at checked
        case isFalse => contradiction
        case isTrue hx =>
          split at checked
          · contradiction
          · rename_i hpos
            obtain ⟨v, y, i, hi, hf, hp, _⟩ := ih checked
            have hz : (w*k+x)%2 = 1 := by omega
            have hz' : jump (w*k+x) = 27*(w/2)*k+jump x := by
              simp only [jump, Nat.mul_assoc]; omega
            refine ⟨v, y, i+1, by omega, hf, .edit hz (hz'.symm ▸ hp), by omega⟩


inductive Cover where
  | leaf (mask slope constant length : Nat)
  | fork (lo hi : Cover)

def row (b w x mask a c l : Nat) : Bool :=
  decide (b ≤ 55) && decide (l ≤ 30) && decide (0 < c) &&
  decide (50*a ≤ 49*w) &&
  (if x = 1 then decide (50*(a+c) ≤ 49*(w+x)) else decide (50*c ≤ 49*x)) &&
  scan b mask w x 2 55 (fun v y =>
    scan l 0 a c 0 10 (fun u z => v == u && y == z))

theorem row_sound {b w x mask a c l} (h : row b w x mask a c l = true)
    (k : Nat) (hgt : 1 < w*k+x) : Meeting (w*k+x) := by
  simp only [row, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨hb, hl⟩, hc⟩, hs⟩, hr⟩, hleft⟩ := h
  obtain ⟨v, y, i, hi, hright, hp, _⟩ := scan_sound hleft k
  obtain ⟨u, z, j, hj, heq, _, hq⟩ := scan_sound hright k
  obtain ⟨he, ho⟩ := hq (by omega)
  simp only [Bool.and_eq_true, beq_iff_eq] at heq
  obtain ⟨rfl, rfl⟩ := heq
  refine ⟨a*k+c, b, i, l, by omega, ?_, hb, hi, hl, ho, he.symm ▸ hp⟩
  split at hr
  · rename_i hx
    simp only [decide_eq_true_eq] at hr
    cases k with
    | zero => simp [hx] at hgt
    | succ k =>
      have hmul := Nat.mul_le_mul_right k hs
      simp only [Nat.mul_assoc] at hmul
      simp only [Nat.mul_succ]
      omega
  · simp only [decide_eq_true_eq] at hr
    have hmul := Nat.mul_le_mul_right k hs
    simp only [Nat.mul_assoc] at hmul
    omega

def check : Cover → Nat → Nat → Nat → Bool
  | .leaf mask a c l, b, w, x => row b w x mask a c l
  | .fork lo hi, b, w, x =>
    check lo (b+1) (2*w) x && check hi (b+1) (2*w) (w+x)

theorem check_sound {tree b w x} (h : check tree b w x = true)
    (k : Nat) (hgt : 1 < w*k+x) : Meeting (w*k+x) := by
  induction tree generalizing b w x k with
  | leaf => exact row_sound h k hgt
  | fork lo hi ihl ihr =>
    rw [check, Bool.and_eq_true] at h
    have heq : w*k = 2*w*(k/2) + w*(k%2) := by
      conv => lhs; rw [← Nat.mod_add_div k 2]
      rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm w 2, Nat.add_comm]
    rcases Nat.mod_two_eq_zero_or_one k with he | ho
    · have hg : w*k+x = 2*w*(k/2)+x := by rw [heq, he]; simp
      rw [hg] at hgt ⊢
      exact ihl h.1 (k/2) hgt
    · have hg : w*k+x = 2*w*(k/2)+(w+x) := by rw [heq, ho]; simp [Nat.add_assoc]
      rw [hg] at hgt ⊢
      exact ihr h.2 (k/2) hgt

theorem all_meet {tree} (h : check tree 1 2 1 = true)
    (n : Nat) (hgt : 1 < n) : Meeting n := by
  rcases Nat.mod_two_eq_zero_or_one n with he | ho
  · refine ⟨n/2, 1, 0, 0, by omega, by omega, by omega, by omega, by omega, ?_, ?_⟩
    · simp [oddInputs]
    · rw [orbit]
      exact .usual (by rw [T, if_pos he]; exact .stop _)
  · have hrep : n = 2*(n/2)+1 := by omega
    rw [hrep] at hgt ⊢
    exact check_sound h (n/2) hgt

def Ticket (b w x : Nat) : Prop := ∃ tree, check tree b w x = true

theorem combineTickets {b w x : Nat}
    (lo : Ticket (b+1) (2*w) x) (hi : Ticket (b+1) (2*w) (w+x)) : Ticket b w x := by
  obtain ⟨l, hl⟩ := lo
  obtain ⟨r, hr⟩ := hi
  exact ⟨.fork l r, by rw [check, hl, hr]; rfl⟩

end RelaxedBridge
