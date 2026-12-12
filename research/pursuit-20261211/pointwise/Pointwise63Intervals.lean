import Std

/-!
Finite ingredients of the interval argument in Pointwise63Intervals.md.
Index labels allow two contributions of the same numerical value.
The signed values may be multiplied by any common denominator. Costs
can be in any common positive integral units per bit.
-/

namespace Pointwise63.Intervals

def total (a : Nat → Int) (s : List Nat) : Int := (s.map a).sum

def charge (cost : Nat → Nat) (s : List Nat) : Nat := (s.map cost).sum

def partialSum (a : Nat → Int) (u : Nat → Nat) (s : List Nat) (t : Nat) : Int :=
  total (fun i => if u i ≤ t then a i else 0) s

def mass (a : Nat → Int) (u : Nat → Nat) (s : List Nat) : Nat → Nat
  | 0 => 0
  | t+1 => mass a u s t + if partialSum a u s t = 0 then 0 else 1

def atom (a : Nat → Int) (s : List Nat) : Prop :=
  0 < s.length ∧ total a s = 0 ∧ ∀ p : Nat → Bool,
    total a (s.filter p) = 0 → (s.filter p).length = 0 ∨
      (s.filter (fun i => !(p i))).length = 0

theorem total_split (a : Nat → Int) (p : Nat → Bool) (s : List Nat) :
    total a s = total a (s.filter p) + total a (s.filter (fun i => !(p i))) := by
  induction s with
  | nil => simp [total]
  | cons i s ih =>
    cases he : p i <;> simp [total, he] at * <;> omega

theorem charge_split (cost : Nat → Nat) (p : Nat → Bool) (s : List Nat) :
    charge cost s = charge cost (s.filter p) + charge cost (s.filter (fun i => !(p i))) := by
  induction s with
  | nil => simp [charge]
  | cons i s ih =>
    cases he : p i <;> simp [charge, he] at * <;> omega

theorem length_split (p : Nat → Bool) (s : List Nat) :
    s.length = (s.filter p).length + (s.filter (fun i => !(p i))).length := by
  induction s with
  | nil => simp
  | cons i s ih =>
    cases he : p i <;> simp [he] at * <;> omega

theorem mass_split (a : Nat → Int) (u : Nat → Nat) (p : Nat → Bool) (s : List Nat) (m : Nat) :
    mass a u s m ≤ mass a u (s.filter p) m + mass a u (s.filter (fun i => !(p i))) m := by
  induction m with
  | zero => simp [mass]
  | succ t ih =>
    have h : partialSum a u s t = partialSum a u (s.filter p) t +
        partialSum a u (s.filter (fun i => !(p i))) t :=
      total_split _ _ _
    simp only [mass]
    split <;> split <;> split <;> omega

theorem full_mass (a : Nat → Int) (u : Nat → Nat) (s : List Nat) (m : Nat)
    (hn : ∀ t < m, partialSum a u s t ≠ 0) : mass a u s m = m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [mass, ite_eq_right (hn m (by omega)), ih (by intro t ht; exact hn t (by omega))]

theorem mass_range (a : Nat → Int) (u : Nat → Nat) (s : List Nat) (m low high : Nat)
    (h : total a s = 0) (hl : low ≤ high)
    (hu : ∀ i ∈ s, low ≤ u i ∧ u i ≤ high) :
    mass a u s m ≤ high - low := by
  suffices mass a u s m + min m low ≤ min m high by omega
  induction m with
  | zero => simp [mass]
  | succ m ih =>
    simp only [mass]
    by_cases hm : m < low
    · have hn : partialSum a u s m = 0 := by
        unfold partialSum total
        have eq : s.map (fun i => if u i ≤ m then a i else 0) = s.map (fun _ => (0 : Int)) :=
          List.map_congr_left (by
            intro i hi
            have hli := (hu i hi).1
            exact ite_eq_right (by omega))
        rw [eq]
        clear ih hu h
        induction s <;> simp_all
      rw [ite_eq_left hn]
      omega
    by_cases hm' : high ≤ m
    · have hn : partialSum a u s m = total a s := by
        unfold partialSum total
        rw [List.map_congr_left (g := a) (by
          intro i hi
          have hhi := (hu i hi).2
          exact ite_eq_left (by omega))]
      rw [ite_eq_left (hn.trans h)]
      omega
    split <;> omega

/-- If a zero sum has sufficient mass compared to its length and charge,
some minimal zero subsum still has that property. -/
theorem extract (a : Nat → Int) (u cost : Nat → Nat) (m unit k : Nat) (s : List Nat)
    (hz : total a s = 0)
    (hb : 32 * k * charge cost s + m * unit * s.length < 30 * k * unit * mass a u s m) :
    ∃ b, b.Sublist s ∧ atom a b ∧
      32 * k * charge cost b + m * unit * b.length < 30 * k * unit * mass a u b m := by
  classical
  have hlen : 0 < s.length := by
    apply Classical.byContradiction
    intro he
    have hs := List.length_eq_zero_iff.mp (show s.length = 0 by omega)
    have hn : mass a u [] m = 0 := by
      clear hb
      induction m <;> simp_all [mass, partialSum, total]
    rw [hs, hn] at hb
    omega
  by_cases hcut : ∃ p : Nat → Bool, total a (s.filter p) = 0 ∧
      0 < (s.filter p).length ∧ 0 < (s.filter (fun i => !(p i))).length
  · obtain ⟨p, hp, h1, h2⟩ := hcut
    have hq : total a (s.filter (fun i => !(p i))) = 0 := by
      have := total_split a p s
      omega
    have hl := length_split p s
    have hm := Nat.mul_le_mul_left (30 * k * unit) (mass_split a u p s m)
    rw [Nat.mul_add] at hm
    rw [charge_split cost p s, hl, Nat.mul_add, Nat.mul_add] at hb
    by_cases hleft : 32 * k * charge cost (s.filter p) + m * unit * (s.filter p).length <
        30 * k * unit * mass a u (s.filter p) m
    · obtain ⟨b, hb1, hb2, hb3⟩ := extract a u cost m unit k (s.filter p) hp hleft
      exact ⟨b, hb1.trans List.filter_sublist, hb2, hb3⟩
    · obtain ⟨b, hb1, hb2, hb3⟩ :=
        extract a u cost m unit k (s.filter (fun i => !(p i))) hq (by omega)
      exact ⟨b, hb1.trans List.filter_sublist, hb2, hb3⟩
  · refine ⟨s, List.Sublist.refl _, ⟨hlen, hz, ?_⟩, hb⟩
    intro p hp
    by_cases hl : (s.filter p).length = 0
    · exact Or.inl hl
    · right
      apply Classical.byContradiction
      intro hn
      exact hcut ⟨p, hp, by omega, by omega⟩
termination_by s.length
decreasing_by all_goals omega

/-- Natural costs may stand for rational upper approximations to log heights.
The final compensating term has zero cost and is included in k. -/
theorem long_atom (a : Nat → Int) (u cost : Nat → Nat) (m unit k : Nat) (s : List Nat)
    (hm : 0 < m) (hw : 0 < unit) (hk : 0 < k) (hlen : s.length ≤ k)
    (hz : total a s = 0) (hc : 8 * charge cost s ≤ 7 * unit * m)
    (hn : ∀ t < m, partialSum a u s t ≠ 0) :
    ∃ b, b.Sublist s ∧ atom a b ∧ ∀ low high, low ≤ high →
      (∀ i ∈ b, low ≤ u i ∧ u i ≤ high) →
      m < 30 * k * (high - low) ∧ 16 * charge cost b < 15 * unit * (high - low) := by
  have hb : 32 * k * charge cost s + m * unit * s.length < 30 * k * unit * mass a u s m := by
    rw [full_mass a u s m hn]
    have hm1 := Nat.mul_le_mul_left (4 * k) hc
    have hm2 := Nat.mul_le_mul_left (m * unit) hlen
    have hpos := Nat.mul_pos (Nat.mul_pos hm hw) hk
    grind
  obtain ⟨b, hs, ha, h⟩ := extract a u cost m unit k s hz hb
  refine ⟨b, hs, ha, ?_⟩
  intro low high hl hu
  have hmr := Nat.mul_le_mul_left (30 * k * unit) (mass_range a u b m low high ha.2.1 hl hu)
  have hle := Nat.mul_le_mul_left (m * unit) ha.1
  constructor
  · apply Nat.lt_of_mul_lt_mul_left (a := unit)
    grind
  · apply Nat.lt_of_mul_lt_mul_left (a := 2 * k)
    grind

end Pointwise63.Intervals

namespace Pointwise63.Intervals

def step (x : Nat) : Nat :=
  if x % 2 = 0 then x / 2 else (3 * x + 1) / 2

def oddBit (x : Nat) : Nat :=
  if x % 2 = 0 then 0 else 1

theorem single (x : Nat) :
    2 * (step x + 1) = 3 ^ oddBit x * (x + 1) + if x % 2 = 0 then 1 else 0 := by
  unfold step oddBit
  split <;> simp <;> omega

def contribution (x q : Nat → Nat) (m i : Nat) : Nat :=
  2 ^ i * 3 ^ (q m - q i) * (if x i % 2 = 0 then 1 else 0)

def evenSum (x q : Nat → Nat) (m : Nat) : Nat :=
  ((List.range m).map (contribution x q m)).sum

theorem map_product (s : List Nat) (f g : Nat → Nat) (p : Nat)
    (h : ∀ i ∈ s, g i = p * f i) :
    (s.map g).sum = p * (s.map f).sum := by
  induction s with
  | nil => simp
  | cons i s ih =>
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    rw [h i (by simp), ih (by intro j hj; exact h j (by simp [hj]))]

theorem evenSum_succ (x q : Nat → Nat)
    (hq : ∀ i, q (i+1) = q i + oddBit (x i)) (m : Nat) :
    evenSum x q (m+1) = 3 ^ oddBit (x m) * evenSum x q m +
      2^m * (if x m % 2 = 0 then 1 else 0) := by
  have hmon : ∀ i ≤ m, q i ≤ q m := by
    induction m with
    | zero =>
      intro i hi
      have : i = 0 := by omega
      simp [this]
    | succ m ih =>
      intro i hi
      by_cases he : i = m+1
      · simp [he]
      have h := ih i (by omega)
      rw [hq]
      omega
  have hm := map_product (List.range m) (contribution x q m) (contribution x q (m+1))
    (3 ^ oddBit (x m)) (by
      intro i hi
      have hk := hmon i (Nat.le_of_lt (List.mem_range.mp hi))
      have hs : q (m+1) - q i = oddBit (x m) + (q m - q i) := by
        rw [hq]
        omega
      unfold contribution
      rw [hs, Nat.pow_add]
      grind)
  unfold evenSum
  rw [List.range_succ, List.map_append, List.sum_append, hm]
  simp [contribution, hq, Nat.add_sub_cancel_left, oddBit]
  split <;> simp_all [oddBit]

theorem even_expansion (x q : Nat → Nat)
    (hx : ∀ i, x (i+1) = step (x i)) (h0 : q 0 = 0)
    (hq : ∀ i, q (i+1) = q i + oddBit (x i)) (m : Nat) :
    2 ^ m * (x m + 1) = 3 ^ q m * (x 0 + 1) + evenSum x q m := by
  induction m with
  | zero => simp [h0, evenSum]
  | succ m ih =>
    rw [Nat.pow_succ, Nat.mul_assoc, hx, single, hq, Nat.pow_add, evenSum_succ x q hq]
    grind

/-- Subtract the prescribed signed trajectory from the physical trajectory. -/
theorem signed_transfer (x y u v A B C D : Int) (hx : B * y = A * x + C)
    (hu : B * v = A * u + D * C) :
    B * (D * y - v) = A * (D * x - u) := by
  grind

/-- An integer cost estimate. An upper bound J includes all
bounded expenses from the short pieces and the rounding at fixed positions. -/
theorem sparse_cost (m h Q G J z : Nat)
    (h0 : 16 * h ≤ m)
    (h1 : m ≤ h + 2 * Q)
    (h2 : 8 * Q + 7 * G ≤ 8 * m + 8 * J)
    (h3 : 4 * z ≤ 4 * h + 5 * G + 4 * J)
    (h4 : 64 * J ≤ m) :
    8 * z ≤ 7 * m := by
  omega

end Pointwise63.Intervals

#print axioms Pointwise63.Intervals.long_atom
#print axioms Pointwise63.Intervals.even_expansion
#print axioms Pointwise63.Intervals.signed_transfer
#print axioms Pointwise63.Intervals.sparse_cost
