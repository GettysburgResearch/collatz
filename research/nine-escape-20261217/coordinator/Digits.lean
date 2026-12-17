import Std

/-! Select between the two odd factors at each positive odd-return date.
The odd states and their transport identities are hypotheses. -/

namespace OffsetDigits

structure Row where
  date : Nat
  clock : Nat
  state : Int
  offset : Int

def Valid (X : Int) : Nat → List Row → Prop
  | _, [] => True
  | lo, r :: rs =>
    lo ≤ r.clock ∧ 0 < r.clock ∧ r.state % 2 = 1 ∧
    r.offset + 3 ^ r.date * X = 2 ^ r.clock * r.state ∧
    Valid X (r.clock + 1) rs

abbrev Pick := Nat → Bool

def factor (X : Int) (s : Pick) (r : Row) : Int :=
  if s r.date then r.offset else -(3 ^ r.date * X)

def code (X : Int) (s : Pick) : List Row → Int
  | [] => 1
  | r :: rs => factor X s r * code X s rs

theorem oddMul {a b : Int} (ha : a % 2 = 1) (hb : b % 2 = 1) :
    a*b % 2 = 1 := by rw [Int.mul_emod, ha, hb]; rfl

theorem oddThree (n : Nat) : (3 : Int)^n % 2 = 1 := by
  induction n with
  | zero => decide
  | succ n ih => rw [Int.pow_succ]; exact oddMul ih (by decide)

theorem oddFactor {X : Int} (hx : X % 2 = 1) (s : Pick) (r : Row)
    (hp : 0 < r.clock)
    (he : r.offset + 3 ^ r.date * X = 2 ^ r.clock * r.state) :
    factor X s r % 2 = 1 := by
  have h := oddMul (oddThree r.date) hx
  obtain ⟨k,hk⟩ : ∃ k, r.clock = k + 1 := ⟨r.clock-1, by omega⟩
  rw [hk, Int.pow_succ] at he
  have hz : r.offset + 3 ^ r.date * X = 2 * (2^k*r.state) := by grind
  unfold factor
  split <;> omega

theorem oddCode {X : Int} (hx : X % 2 = 1) (s : Pick) {lo : Nat}
    {rs : List Row} (h : Valid X lo rs) : code X s rs % 2 = 1 := by
  induction rs generalizing lo with
  | nil => rfl
  | cons r rs ih =>
    obtain ⟨_,hp,_,he,ht⟩ := h
    exact oddMul (oddFactor hx s r hp he) (ih ht)

theorem raised {l j : Nat} (h : l ≤ j) : (2:Int)^l ∣ 2^j := by
  refine ⟨2^(j-l), ?_⟩
  rw [← Int.pow_add, Nat.add_sub_of_le h]

theorem common {X : Int} {lo : Nat} {rs : List Row} (h : Valid X lo rs) (s t : Pick) :
    (2:Int)^lo ∣ code X s rs - code X t rs := by
  induction rs generalizing lo with
  | nil => exact ⟨0, by simp [code]⟩
  | cons r rs ih =>
    obtain ⟨hl,_,_,he,ht⟩ := h
    have h1 : (2:Int)^r.clock ∣ factor X s r - factor X t r := by
      unfold factor
      split <;> split
      · exact ⟨0, by simp⟩
      · exact ⟨r.state, by omega⟩
      · exact ⟨-r.state, by rw [Int.mul_neg]; omega⟩
      · exact ⟨0, by simp⟩
    obtain ⟨a,ha⟩ := Int.dvd_trans (raised hl) h1
    obtain ⟨b,hb⟩ := Int.dvd_trans (raised (show lo ≤ r.clock+1 by omega)) (ih ht)
    refine ⟨a * code X s rs + factor X t r * b, ?_⟩
    simp only [code]
    grind

theorem separate {X : Int} (hx : X % 2 = 1) (s t : Pick)
    {lo : Nat} {rs : List Row} (h : Valid X lo rs)
    (eq : code X s rs = code X t rs) :
    ∀ r ∈ rs, s r.date = t r.date := by
  induction rs generalizing lo with
  | nil => simp
  | cons r rs ih =>
    obtain ⟨_,hp,hs,he,ht⟩ := h
    simp only [code] at eq
    have same : s r.date = t r.date := by
      apply Classical.byContradiction
      intro hne
      have diff : ∃ u : Int, u % 2 = 1 ∧
          factor X s r - factor X t r = 2^r.clock * u := by
        unfold factor
        split <;> split
        · grind
        · exact ⟨r.state, hs, by omega⟩
        · exact ⟨-r.state, by omega, by rw [Int.mul_neg]; omega⟩
        · grind
      obtain ⟨u,hu,hd⟩ := diff
      obtain ⟨a,ha⟩ := common ht s t
      rw [Int.pow_succ] at ha
      have cancel : (2:Int)^r.clock * (u * code X s rs) =
          2^r.clock * (-2 * (factor X t r * a)) := by grind
      have nz : (2:Int)^r.clock ≠ 0 := Int.pow_ne_zero (by decide)
      have odd := oddMul hu (oddCode hx s ht)
      have bad : u * code X s rs = -2 * (factor X t r * a) := Int.eq_of_mul_eq_mul_left nz cancel
      omega
    have agree : factor X s r = factor X t r := by simp [factor, same]
    have odd := oddFactor hx s r hp he
    have tails : code X s rs = code X t rs := by
      have nz : factor X s r ≠ 0 := by omega
      rw [← agree] at eq
      exact Int.eq_of_mul_eq_mul_left nz eq
    intro r' hr
    rcases List.mem_cons.mp hr with h' | h'
    · exact h' ▸ same
    · exact ih ht tails r' h'


def raw (s : Pick) : List Row → Int
  | [] => 1
  | r :: rs => (if s r.date then r.offset else 1) * raw s rs

def skipped (s : Pick) : List Row → Nat
  | [] => 0
  | r :: rs => skipped s rs + (if s r.date then 0 else 1)

def missingDates (s : Pick) : List Row → Nat
  | [] => 0
  | r :: rs => missingDates s rs + (if s r.date then 0 else r.date)

theorem decode (X : Int) (s : Pick) (rs : List Row) :
    code X s rs = raw s rs * (-X)^(skipped s rs) * 3^(missingDates s rs) := by
  induction rs with
  | nil => simp [code, raw, skipped, missingDates]
  | cons r rs ih =>
    simp only [code, factor, raw, skipped, missingDates, ih]
    split
    · simp only [Nat.add_zero]
      grind
    · rw [Int.pow_succ, Int.pow_add]
      grind

theorem equal_selection {X : Int} (hx : X % 2 = 1) (s t : Pick)
    {lo : Nat} {rs : List Row} (h : Valid X lo rs)
    (hp : raw s rs = raw t rs) (hn : skipped s rs = skipped t rs)
    (hd : missingDates s rs = missingDates t rs) :
    ∀ r ∈ rs, s r.date = t r.date := by
  apply separate hx s t h
  rw [decode, decode, hp, hn, hd]

#print axioms separate
#print axioms equal_selection

end OffsetDigits
