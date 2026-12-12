import Std

/-!
The finite sign propagation in Independent12Sign.md. The fields below
are the relevant part of the lifted rank data in Orbit12.Order.
No spectral, logarithmic or asymptotic estimate is part of this proof.
-/
namespace Independent12.Sign

def Tag (y c : Int) : Prop :=
  (y % 2 = 1 ∧ c = 1) ∨ (y % 4 = 2 ∧ c = 2)

def turn (p e r : Nat) : Nat :=
  if r + e < p then r + e else r + e - p

def stepBack (p e r : Nat) : Nat :=
  if r < e then p + r - e else r - e

def back (p e r : Nat) : Nat → Nat
  | 0 => r
  | n+1 => stepBack p e (back p e r n)

def forward (p e r : Nat) : Nat → Nat
  | 0 => r
  | n+1 => turn p e (forward p e r n)

def denom (p e r : Nat) : Int :=
  if r + e < p then 2 else 4

def compareLengths (Y : Nat → Int) (u h r : Nat) : Int :=
  Y r - 2 * Y (r+u) + Y (r+h)

def width (Y : Nat → Int) (u r : Nat) : Int := Y (r+u) - Y r

/-- Here h is the total length, with the middle label at offset u. -/
structure Board (p e u h N : Nat) (Y c : Nat → Int) : Prop where
  range : 0 < u ∧ u < h ∧ h ≤ e ∧ e < p
  tag : ∀ r, r < p → Tag (Y r) (c r)
  lift : ∀ i, Y (p+i) = 2 * Y i ∧ c (p+i) = 2 * c i
  update : ∀ i, 2 * Y (i+e) = 3 * Y i + c i
  transitive : ∀ i, i < p → ∀ j, j < p → ∃ n, forward p e i n = j
  size : ∀ r, r < p → 0 < width Y u r ∧ width Y u r < 3^N
  clear : ∀ r, r < p → p ≤ r+h → ∀ j, 1 ≤ j → j ≤ N →
      back p e r j + h < p

variable {p e u h N r : Nat} {Y c : Nat → Int}

theorem turn_lt (he : e < p) (hr : r < p) : turn p e r < p := by
  unfold turn
  split <;> omega

theorem back_lt (he : e < p) (hr : r < p) (n : Nat) : back p e r n < p := by
  induction n with
  | zero => exact hr
  | succ n ih =>
    rw [back]
    unfold stepBack
    split <;> omega

theorem turn_back (he : e < p) (hr : r < p) (n : Nat) :
    turn p e (back p e r (n+1)) = back p e r n := by
  have ht := back_lt he hr n
  rw [back]
  unfold turn stepBack
  split <;> split <;> omega

theorem forward_lt (he : e < p) (hr : r < p) (n : Nat) :
    forward p e r n < p := by
  induction n with
  | zero => exact hr
  | succ n ih => exact turn_lt he ih

theorem translate (b : Board p e u h N Y c) (i j : Nat) :
    denom p e i * Y (turn p e i+j) = 3 * Y (i+j) + c (i+j) := by
  have hu := b.update (i+j)
  unfold denom turn
  split
  · rwa [show i+e+j=i+j+e by omega]
  · have ht := (b.lift (i+e-p+j)).1
    rw [show p+(i+e-p+j)=i+j+e by omega] at ht
    omega

theorem recurrence (b : Board p e u h N Y c) (i : Nat) :
    denom p e i * compareLengths Y u h (turn p e i) =
      3 * compareLengths Y u h i + compareLengths c u h i := by
  have h0 := translate b i 0
  have h1 := translate b i u
  have h2 := translate b i h
  simp only [Nat.add_zero] at h0
  unfold compareLengths
  rw [Int.mul_add, Int.mul_sub, Int.mul_left_comm (denom p e i) 2]
  omega

theorem ordinary_tag (b : Board p e u h N Y c) {i : Nat} (hi : i < p) :
    1 ≤ c i ∧ c i ≤ 2 := by
  have ht := b.tag i hi
  unfold Tag at ht
  omega

theorem lifted_tag (b : Board p e u h N Y c) {i : Nat} (hi : i < p+p) :
    1 ≤ c i ∧ c i ≤ 4 := by
  by_cases ht : i < p
  · have hc := ordinary_tag b ht
    omega
  have hc := ordinary_tag b (i := i-p) (by omega)
  have he := (b.lift (i-p)).2
  rw [show p+(i-p) = i by omega] at he
  omega

/-- A zero propagates one step backwards before a cut.
All three tags coincide there, so the width scales without a remainder. -/
theorem backwards (b : Board p e u h N Y c) (hr : r+h < p)
    (hz : compareLengths Y u h (turn p e r) = 0) :
    compareLengths Y u h r = 0 ∧
       denom p e r * width Y u (turn p e r) = 3 * width Y u r := by
  have he := recurrence b r
  rw [hz,Int.mul_zero] at he
  have hrange := b.range
  have c0 := ordinary_tag b (i := r) (by omega)
  have c1 := ordinary_tag b (i := r+u) (by omega)
  have c2 := ordinary_tag b hr
  unfold compareLengths at he ⊢
  have t0 := translate b r 0
  simp only [Nat.add_zero] at t0
  have t1 := translate b r u
  unfold width
  rw [Int.mul_sub]
  omega

theorem three_cancel (k : Nat) (x : Int) (hd : (3 : Int)^k ∣ 2*x) :
    (3 : Int)^k ∣ x := by
  induction k generalizing x with
  | zero => simp
  | succ k ih =>
    rw [Int.pow_succ,Int.mul_comm] at hd ⊢
    have h3 := Int.dvd_trans (Int.dvd_mul_right 3 _) hd
    have hx : (3 : Int) ∣ x := by omega
    obtain ⟨v,hv⟩ := hx
    rw [hv, show 2*(3*v)=3*(2*v) by omega] at hd
    have hm := ih v (Int.dvd_of_mul_dvd_mul_left (by decide : (3 : Int) ≠ 0) hd)
    rw [hv]
    exact Int.mul_dvd_mul (Int.dvd_refl _) hm

theorem lift_divisibility {x y d : Int} (j : Nat) (hd : d = 2 ∨ d = 4)
    (hm : d*y = 3*x) (hx : (3 : Int)^j ∣ x) : (3 : Int)^(j+1) ∣ y := by
  have hh : (3 : Int)^(j+1) ∣ d*y := by
    rw [hm, Int.pow_succ, Int.mul_comm]
    exact Int.mul_dvd_mul (Int.dvd_refl _) hx
  rcases hd with hh2|hh4
  · rw [hh2] at hh
    exact three_cancel _ _ hh
  · rw [hh4, show 4*y = 2*(2*y) by omega] at hh
    exact three_cancel _ _ (three_cancel _ _ hh)

theorem zero_divisibility (b : Board p e u h N Y c) (hr : r < p)
    (hz : compareLengths Y u h r = 0)
    (m : Nat) (hclear : ∀ j, 1 ≤ j → j ≤ m → back p e r j + h < p) :
    (3 : Int)^m ∣ width Y u r := by
  have hc : ∀ k t : Nat, t+k ≤ m → compareLengths Y u h (back p e r t) = 0 →
      (3 : Int)^k ∣ width Y u (back p e r t) := by
    intro k
    induction k with
    | zero => intros; simp
    | succ k ih =>
      intro t ht hz'
      have hs := hclear (t+1) (by omega) (by omega)
      have hb := turn_back b.range.2.2.2 hr t
      have hn : compareLengths Y u h (turn p e (back p e r (t+1))) = 0 := by
        rwa [hb]
      obtain ⟨htu,hd⟩ := backwards b hs hn
      rw [hb] at hd
      exact lift_divisibility k (by unfold denom; split <;> omega) hd
        (ih (t+1) (by omega) htu)
  exact hc m 0 (by omega) hz

/-- Every equality is within N forward rotations after some cut. -/
theorem recent_cut (b : Board p e u h N Y c) (hr : r < p)
    (hz : compareLengths Y u h r = 0) :
    ∃ j, 1 ≤ j ∧ j ≤ N ∧ p ≤ back p e r j + h := by
  apply Classical.byContradiction
  intro hno
  have hc : ∀ j, 1 ≤ j → j ≤ N → back p e r j+h < p := by
    intro j hj hn
    apply Classical.byContradiction
    intro he
    exact hno ⟨j,hj,hn,by omega⟩
  have hsize := b.size r hr
  have hv := Int.le_of_dvd hsize.1 (zero_divisibility b hr hz N hc)
  omega

theorem nonzero_at_cut (b : Board p e u h N Y c) (hr : r < p)
    (hs : p ≤ r+h) : compareLengths Y u h r ≠ 0 := by
  intro hz
  obtain ⟨j,hj,hn,he⟩ := recent_cut b hr hz
  have hclear := b.clear r hr hs j hj hn
  omega

/-- A nonpositive comparison cannot become positive following one step. -/
theorem one_sided (b : Board p e u h N Y c) (hr : r < p)
    (hn : compareLengths Y u h r ≤ 0) : compareLengths Y u h (turn p e r) ≤ 0 := by
  have recu := recurrence b r
  have ran := b.range
  by_cases hs : r+h < p
  · have t0 := b.tag r hr
    have t1 := b.tag (r+u) (by omega)
    have t2 := b.tag (r+h) hs
    have hg : compareLengths c u h r ≤ 2 := by
      have h0 := ordinary_tag b hr
      have h1 := ordinary_tag b (i := r+u) (by omega)
      have h2 := ordinary_tag b hs
      unfold compareLengths
      omega
    have nap : compareLengths Y u h r = 0 → compareLengths c u h r ≠ 2 := by
      intro hz he
      unfold compareLengths at hz he
      unfold Tag at t0 t1 t2
      omega
    unfold denom at recu
    split at recu <;> omega
  · have hz := nonzero_at_cut b hr (by omega)
    have h0 := ordinary_tag b hr
    have h1 := lifted_tag b (i := r+u) (by omega)
    have h2 := lifted_tag b (i := r+h) (by omega)
    rw [show denom p e r = 4 by unfold denom; split <;> omega] at recu
    have hg : compareLengths c u h r ≤ 4 := by unfold compareLengths; omega
    omega

theorem sign_alternative (b : Board p e u h N Y c) :
    (∀ i, i < p → 0 < compareLengths Y u h i) ∨
    (∀ i, i < p → compareLengths Y u h i ≤ 0) := by
  by_cases hp : ∀ i, i < p → 0 < compareLengths Y u h i
  · exact Or.inl hp
  right
  obtain ⟨r,hr,hn⟩ : ∃ r, r < p ∧ compareLengths Y u h r ≤ 0 := by
    apply Classical.byContradiction
    intro hno
    apply hp
    intro i hi
    apply Classical.byContradiction
    intro hn
    exact hno ⟨i,hi,by omega⟩
  intro j hj
  obtain ⟨n,he⟩ := b.transitive r hr j hj
  rw [←he]
  clear he
  induction n with
  | zero => exact hn
  | succ n ih =>
    exact one_sided b (forward_lt b.range.2.2.2 hr n) ih

#print axioms backwards
#print axioms recent_cut
#print axioms one_sided
#print axioms sign_alternative
end Independent12.Sign
