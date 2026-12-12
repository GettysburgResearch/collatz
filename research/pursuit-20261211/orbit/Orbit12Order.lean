import Std

/-!
Finite ordered-cycle lemma for the ordinary odd Collatz problem.
The external application supplies a sorted integer lift, a transitive
rank rotation, and a short interval avoiding the two sides of the cut.
See ORDER.md for the reduction.
-/
namespace Orbit12.Order

def tag (x c : Int) : Prop :=
  (x % 2 = 1 ∧ c = 1) ∨ (x % 4 = 2 ∧ c = 2)

def gap (y : Nat → Int) (i : Nat) : Int :=
  y (i + 1) - y i

def bend (y : Nat → Int) (i : Nat) : Int :=
  gap y (i + 1) - gap y i

def turn (p e i : Nat) : Nat :=
  if i + e < p then i + e else i + e - p

def scale (p e i : Nat) : Int :=
  if i + e < p then 2 else 4

def orbit (p e i : Nat) : Nat → Nat
  | 0 => i
  | n+1 => turn p e (orbit p e i n)

structure Deck (p e m : Nat) (y c : Nat → Int) : Prop where
  wide : 2 ≤ e ∧ e + 2 ≤ p
  label : ∀ i, i < p → tag (y i) (c i)
  first : c 0 = 2
  rising : ∀ i, i < p → y i < y (i+1)
  lift : ∀ i, y (p+i) = 2 * y i ∧ c (p+i) = 2 * c i
  collatz : ∀ i, 2 * y (i+e) = 3 * y i + c i
  transitive : ∀ i, i < p → ∀ j, j < p → ∃ n, orbit p e i n = j
  corridor : ∀ t, t ≤ m → 2 ≤ orbit p e e t ∧ orbit p e e t + 2 ≤ p
  budget : gap y (e-1) < 2^m

variable {p e m : Nat} {y c : Nat → Int}

theorem turn_lt {i : Nat} (hi : i < p) (he : e < p) : turn p e i < p := by
  unfold turn
  split <;> omega

theorem along {i : Nat} (hi : i < p) (he : e < p) (n : Nat) :
    orbit p e i n < p := by
  induction n with
  | zero => exact hi
  | succ n ih => exact turn_lt ih he

theorem boundary (a : Deck p e m y c) (P : Nat → Prop)
    {i j : Nat} (hi : i < p) (hj : j < p) (h : P i) (k : ¬ P j) :
    ∃ r, r < p ∧ P r ∧ ¬ P (turn p e r) := by
  apply Classical.byContradiction
  intro hb
  obtain ⟨n,hn⟩ := a.transitive i hi j hj
  have h' : ∀ t, P (orbit p e i t) := by
    intro t
    induction t with
    | zero => exact h
    | succ t ih =>
      apply Classical.byContradiction
      intro hn'
      exact hb ⟨_, along hi (by have := a.wide; omega) t, ih, hn'⟩
  exact k (hn ▸ h' n)

theorem exchange (a : Deck p e m y c) (i j : Nat) :
    scale p e i * y (turn p e i + j) = 3 * y (i+j) + c (i+j) := by
  have h := a.collatz (i+j)
  unfold scale turn
  split
  · rwa [show i + e + j = i + j + e by omega]
  · have h' := (a.lift (i+e-p+j)).1
    rw [show p + (i+e-p+j) = i+j+e by omega] at h'
    omega

theorem first_exchange (a : Deck p e m y c) (i : Nat) :
    scale p e i * gap y (turn p e i) =
      3 * gap y i + gap c i := by
  have h := exchange a i 0
  simp only [Nat.add_zero] at h
  have k := exchange a i 1
  unfold gap
  rw [Int.mul_sub]
  omega

theorem second_exchange (a : Deck p e m y c) (i : Nat) :
    scale p e i * bend y (turn p e i) =
      3 * bend y i + bend c i := by
  have h := exchange a i 0
  simp only [Nat.add_zero] at h
  have k := exchange a i 1
  have l := exchange a i 2
  unfold bend gap
  simp only [Int.mul_sub, Nat.add_assoc, Nat.reduceAdd]
  omega

theorem charge (a : Deck p e m y c) {i : Nat} (hi : i < p) :
    1 ≤ c i ∧ c i ≤ 2 := by
  have h := a.label i hi
  unfold tag at h
  omega

theorem crossing (a : Deck p e m y c) (i : Nat) (hi : i < p) :
    (0 < bend y i → bend y (turn p e i) ≤ 0 → bend y (e-1) = 0) ∧
    (bend y i < 0 → 0 ≤ bend y (turn p e i) → bend y (e-2) = 0) := by
  have h := second_exchange a i
  have v := a.wide
  have cp : c p = 4 := by
    have h0 := (a.lift 0).2
    simp only [Nat.add_zero] at h0
    have h1 := a.first
    omega
  have h0 := charge a hi
  have hh : bend c i = c (i+2) - c (i+1) - (c (i+1) - c i) := rfl
  by_cases hl : i + 2 < p
  · have h1 := charge a (i := i+1) (by omega)
    have h2 := charge a hl
    unfold scale at h
    split at h <;> omega
  rw [show scale p e i = 4 by unfold scale; split <;> omega] at h
  by_cases hm : i + 2 = p
  · have h1 := charge a (i := i+1) (by omega)
    have ho : turn p e i = e-2 := by unfold turn; split <;> omega
    rw [ho] at h ⊢
    rw [hm] at hh
    omega
  · have cp1 := (a.lift 1).2
    have h1 := charge a (i := 1) (by omega)
    have ho : turn p e i = e-1 := by unfold turn; split <;> omega
    rw [ho] at h ⊢
    rw [show i+2 = p+1 by omega, show i+1=p by omega] at hh
    omega

theorem some_positive (a : Deck p e m y c) : ∃ i, i < p ∧ 0 < bend y i := by
  apply Classical.byContradiction
  intro h
  have dec : ∀ i, i ≤ p → gap y i ≤ gap y 0 := by
    intro i
    induction i with
    | zero => intro _; omega
    | succ i ih =>
      intro hi
      have hz : bend y i ≤ 0 := by
        apply Int.le_of_not_gt
        intro h'
        exact h ⟨i, by omega, h'⟩
      unfold bend at hz
      specialize ih (by omega)
      omega
  have h0 := (a.lift 0).1
  have h1 := (a.lift 1).1
  have h2 := dec p (by omega)
  have h3 := a.rising 0 (by have := a.wide; omega)
  unfold gap at h2
  simp only [Nat.add_zero, Nat.reduceAdd] at h0 h2 h3
  omega

def flat (p : Nat) (y : Nat → Int) (i : Nat) : Prop :=
  bend y (i-1) = 0 ∧
    ((∀ k, k < p → 0 ≤ bend y k) ∨ bend y (i-2) = 0)

theorem entry (a : Deck p e m y c) {i : Nat} (hi : i < p) (h : bend y i ≤ 0) :
    flat p y e := by
  obtain ⟨j,hj,hpos⟩ := some_positive a
  obtain ⟨k,hk,hk1,hk2⟩ :=
    boundary a (fun d => 0 < bend y d) hj hi hpos (Int.not_lt.mpr h)
  refine ⟨(crossing a k hk).1 hk1 (Int.not_lt.mp hk2), ?_⟩
  by_cases hn : ∃ r, r < p ∧ bend y r < 0
  · right
    obtain ⟨r,hr,hrn⟩ := hn
    obtain ⟨d,hd,hd1,hd2⟩ :=
      boundary a (fun b => bend y b < 0) hr hj hrn (by omega)
    exact (crossing a d hd).2 hd1 (Int.not_lt.mp hd2)
  · left
    intro k hk'
    exact Int.not_lt.mp (fun hf => hn ⟨k,hk',hf⟩)

theorem three_tags {x y z a b c s w : Int}
    (tx : tag x a) (ty : tag y b) (tz : tag z c)
    (ap : z-y = y-x) (ds : s = 2 ∨ s = 4) (hw : 0 ≤ w)
    (eq : s*w = c-b-(b-a)) : a = b ∧ b = c := by
  unfold tag at *
  rcases ds with rfl | rfl <;> omega

theorem four_tags {x y z w a b c d : Int}
    (tx : tag x a) (ty : tag y b) (tz : tag z c) (tw : tag w d)
    (ap : z-y = y-x) (ap' : w-z = z-y) : a = b ∧ b = c ∧ c = d := by
  unfold tag at *
  omega

theorem step_eq {i : Nat} (a : Deck p e m y c) (h : bend y i = 0)
    (h' : c i = c (i+1)) (h'' : c (i+1) = c (i+2)) :
    bend y (turn p e i) = 0 ∧
    scale p e i * gap y (turn p e i) = 3 * gap y i := by
  have h1 := first_exchange a i
  have h2 := second_exchange a i
  have hc : bend c i = 0 := by
    change c (i+2)-c (i+1) - (c (i+1)-c i) = 0
    omega
  have hc' : gap c i = 0 := by unfold gap; omega
  unfold scale at h1 h2 ⊢
  split <;> split at h1 <;> split at h2 <;> omega

theorem flat_step {q : Nat} (a : Deck p e m y c) (band : 2 ≤ q ∧ q + 2 ≤ p)
    (next : 2 ≤ turn p e q) (h : flat p y q) :
    flat p y (turn p e q) ∧
    scale p e (q-1) * gap y (turn p e q - 1) = 3 * gap y (q-1) := by
  have t1 : turn p e (q-1) = turn p e q - 1 := by
    unfold turn at *
    split at next <;> split <;> omega
  have t2 : turn p e (q-2) = turn p e q - 2 := by
    unfold turn at *
    split at next <;> split <;> omega
  have h1 := a.label (q-1) (by omega)
  have h2 := a.label (q-1+1) (by omega)
  have h3 := a.label (q-1+2) (by omega)
  obtain ⟨hz,hu⟩ := h
  have ap : y (q-1+2)-y (q-1+1) = y (q-1+1)-y (q-1) := by
    change y (q-1+2)-y (q-1+1) - (y (q-1+1)-y (q-1)) = 0 at hz
    omega
  rcases hu with hpos | hd
  · have he := second_exchange a (q-1)
    rw [hz] at he
    have hc : bend c (q-1) = c (q-1+2)-c (q-1+1) - (c (q-1+1)-c (q-1)) := rfl
    have hp := hpos (turn p e (q-1)) (turn_lt (by omega) (by have := a.wide; omega))
    have hs : scale p e (q-1) = 2 ∨ scale p e (q-1) = 4 := by unfold scale; split <;> omega
    obtain ⟨hc1,hc2⟩ := three_tags h1 h2 h3 ap hs hp (by omega)
    obtain ⟨hzero,hgap⟩ := step_eq a hz hc1 hc2
    rw [t1] at hzero hgap
    exact ⟨⟨hzero,.inl hpos⟩,hgap⟩
  · have h0 := a.label (q-2) (by omega)
    have q1 : q-2+1 = q-1 := by omega
    have q2 : q-2+2 = q-1+1 := by omega
    have ap' : y (q-1+1)-y (q-1) = y (q-1)-y (q-2) := by
      change y (q-2+2)-y (q-2+1) - (y (q-2+1)-y (q-2)) = 0 at hd
      rw [q1,q2] at hd
      omega
    obtain ⟨hc0,hc1,hc2⟩ := four_tags h0 h1 h2 h3 ap' ap
    obtain ⟨hzero,hgap⟩ := step_eq a hz hc1 hc2
    have hzero' := (step_eq a hd (by rwa [q1]) (by rwa [q1,q2])).1
    rw [t1] at hzero hgap
    rw [t2] at hzero'
    exact ⟨⟨hzero,.inr hzero'⟩,hgap⟩

theorem cancel_three (k : Nat) (g : Int) (h : (2:Int)^k ∣ 3*g) :
    (2:Int)^k ∣ g := by
  induction k generalizing g with
  | zero =>
    simp
  | succ k ih =>
    rw [Int.pow_succ, Int.mul_comm] at h ⊢
    have hd : (2:Int) ∣ 3*g := Int.dvd_trans (Int.dvd_mul_right _ _) h
    have he : (2:Int) ∣ g := by omega
    obtain ⟨u,hu⟩ := he
    rw [hu, show 3*(2*u) = 2*(3*u) by omega] at h
    have h' := ih u (Int.dvd_of_mul_dvd_mul_left (by decide : (2:Int) ≠ 0) h)
    rw [hu]
    exact Int.mul_dvd_mul (Int.dvd_refl _) h'

theorem carried {s x x' : Int} (k : Nat) (hs : s = 2 ∨ s = 4)
    (he : s*x' = 3*x) (hd : (2:Int)^k ∣ x') : (2:Int)^(k+1) ∣ x := by
  apply cancel_three
  rw [←he, Int.pow_succ, Int.mul_comm]
  exact Int.mul_dvd_mul (by omega) hd

theorem contradiction_at_entry (a : Deck p e m y c) (h : flat p y e) : False := by
  have carry : ∀ k t : Nat, t+k ≤ m → flat p y (orbit p e e t) →
      (2:Int)^k ∣ gap y (orbit p e e t - 1) := by
    intro k
    induction k with
    | zero => intro t _ _; simp
    | succ k ih =>
      intro t ht hp
      have hb := a.corridor t (by omega)
      have hn := a.corridor (t+1) (by omega)
      obtain ⟨hf,hd⟩ := flat_step a hb hn.1 hp
      exact carried k (by unfold scale; split <;> omega) hd
        (ih (t+1) (by omega) hf)
  have hg : 0 < gap y (e-1) := by
    unfold gap
    have h' := a.rising (e-1) (by have := a.wide; omega)
    omega
  have hv := Int.le_of_dvd hg (carry m 0 (by omega) h)
  have h' := a.budget
  omega

/-- Under the short cut-avoidance hypothesis, all lifted gaps strictly increase. -/
theorem strict_convexity (a : Deck p e m y c) (i : Nat) (hi : i < p) :
    gap y i < gap y (i+1) := by
  apply Classical.byContradiction
  intro h
  exact contradiction_at_entry a (entry a hi (by unfold bend; omega))

#print axioms strict_convexity

end Orbit12.Order
