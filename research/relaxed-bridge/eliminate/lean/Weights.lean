import Six

/-! One sharp corner of the mixed order, using only the core library. -/

namespace RelaxedBridge.Weights

/-- z² divided by the full power of 3 in z. -/
def score (z : Nat) : Nat :=
  if z = 0 then 0 else if z % 3 = 0 then 3 * score (z / 3) else z * z
termination_by z
decreasing_by exact Nat.div_lt_self (by omega) (by decide)

theorem score_unit {u : Nat} (hu : u % 3 ≠ 0) : score u = u*u := by
  rw [score]
  split <;> simp_all

theorem score_three (z : Nat) : score (3*z) = 3 * score z := by
  conv => lhs; rw [score]
  split
  · rename_i h
    have hz : z = 0 := by omega
    rw [hz, score]
    simp
  · rw [if_pos (by omega : 3*z % 3 = 0), show 3*z/3 = z by omega]

theorem score_power (h z : Nat) : score (3^h*z) = 3^h * score z := by
  induction h with
  | zero => simp
  | succ h ih =>
    rw [Nat.pow_succ, Nat.mul_comm (3^h), Nat.mul_assoc, score_three, ih,
        Nat.mul_assoc]

theorem strip (z : Nat) (hz : 0 < z) :
    ∃ h u : Nat, z = 3^h*u ∧ u % 3 ≠ 0 := by
  induction z using Nat.strongRecOn with
  | ind z ih =>
    by_cases ht : z % 3 = 0
    · obtain ⟨h,u,e,p⟩ := ih (z/3) (by omega) (by omega)
      refine ⟨h+1,u,?_,p⟩
      rw [Nat.pow_succ, Nat.mul_comm (3^h), Nat.mul_assoc, ← e]
      omega
    · exact ⟨0,z,by simp,ht⟩

theorem sq_lt {x y : Nat} (h : x < y) : x*x < y*y := by
  have h₁ := Nat.mul_le_mul_left x (Nat.le_of_lt h)
  have h₂ := Nat.mul_lt_mul_of_pos_right h (by omega : 0 < y)
  omega

theorem pow_low {z k : Nat} (hz : 0 < z) (hk : ¬ 3^k ∣ z) :
    z*z ≤ 3^k * score z := by
  obtain ⟨h,u,e,p⟩ := strip z hz
  have hle : h ≤ k := by
    apply Nat.le_of_not_lt
    intro hgt
    obtain ⟨r,hr⟩ := Nat.exists_eq_add_of_le (show k ≤ h by omega)
    apply hk
    rw [e,hr,Nat.pow_add,Nat.mul_assoc]
    exact Nat.dvd_mul_right _ _
  rw [e,score_power,score_unit p]
  calc
    _ = 3^h * (3^h * (u*u)) := by grind
    _ ≤ _ := Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) hle)

/-- The absolute value of 3^a(n+1) − 2^a(2n+1) at a = k+2. -/
def highForm (n : Nat) : Nat → Nat
  | 0 => n+5
  | k+1 => 3 * highForm n k + 2^(k+2)*(2*n+1)

def form (n : Nat) : Nat → Nat
  | 0 => n
  | 1 => n-1
  | k+2 => highForm n k

theorem highForm_eq (n k : Nat) :
    highForm n k + 2^(k+2)*(2*n+1) = 3^(k+2)*(n+1) := by
  induction k with
  | zero => simp [highForm]; omega
  | succ k ih =>
    rw [show k+1+2 = k+2+1 by omega, Nat.pow_succ, Nat.pow_succ, highForm]
    grind

theorem highForm_lb (n k : Nat) : 3^k*n ≤ highForm n k := by
  induction k with
  | zero => simp [highForm]
  | succ k ih =>
    rw [Nat.pow_succ, Nat.mul_comm (3^k), Nat.mul_assoc, highForm]
    omega

theorem minimum_exists (f : Nat → Nat) : ∃ v, (∃ a, f a = v) ∧ ∀ b, v ≤ f b := by
  suffices ∀ z, (∃ a, f a = z) → ∃ v, (∃ a, f a = v) ∧ ∀ b, v ≤ f b from
    this (f 0) ⟨0,rfl⟩
  intro z
  induction z using Nat.strongRecOn with
  | ind z ih =>
    intro he
    by_cases h : ∃ b, f b < z
    · obtain ⟨b,hb⟩ := h
      exact ih (f b) hb ⟨b,rfl⟩
    · exact ⟨z,he,fun b => Nat.le_of_not_lt (fun h' => h ⟨b,h'⟩)⟩

/-- The full minimum over every a ≥ 0. -/
noncomputable def moving (n : Nat) : Nat :=
  Classical.choose (minimum_exists (fun a => score (form n a)))

theorem moving_spec (n : Nat) :
    (∃ a, score (form n a) = moving n) ∧ ∀ b, moving n ≤ score (form n b) :=
  Classical.choose_spec (minimum_exists (fun a => score (form n a)))

def P (n : Nat) := score (2*n+1)
noncomputable def F (n : Nat) := min (81*(n*n)) (max (144*P n) (256*moving n))


theorem two_unit (h : Nat) : 2^h % 3 ≠ 0 := by
  induction h with
  | zero => decide
  | succ h ih => rw [Nat.pow_succ]; omega

theorem units {x y : Nat} (hx : x%3 ≠ 0) (hy : y%3 ≠ 0) : (x*y)%3 ≠ 0 := by
  rw [Nat.mul_mod]
  have e : x%3 = 1 ∨ x%3 = 2 := by omega
  rcases e with h|h <;> rw [h] <;> omega

theorem difference_unit {d x y z : Nat} (hd : 0 < d)
    (e : z + d*x = d*y) (h : x%3 ≠ y%3) :
    ∃ u, z = d*u ∧ u%3 ≠ 0 := by
  have hxy := Nat.le_of_mul_le_mul_left (by omega : d*x ≤ d*y) hd
  refine ⟨y-x, ?_, ?_⟩
  · rw [Nat.mul_sub]; omega
  · omega

theorem quotient_lb {n k a u : Nat} (ha : 2 ≤ a) (hb : a ≤ k+2)
    (e : highForm n k = 3^a*u) (hu : u%3 ≠ 0) :
    n*n ≤ 9*score (highForm n k) := by
  have hr : 3^k * n ≤ 3^(k+2) * u := by
    apply Nat.le_trans (highForm_lb n k)
    rw [e]
    exact Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) hb)
  rw [Nat.pow_add, Nat.mul_assoc] at hr
  have hn : n ≤ 9*u := Nat.le_of_mul_le_mul_left hr (Nat.pow_pos (by decide))
  have ht : 9 ≤ 3^a := Nat.pow_le_pow_right (by decide : 0 < 3) ha
  rw [e,score_power,score_unit hu]
  calc
    _ ≤ (9*u)*(9*u) := Nat.mul_self_le_mul_self hn
    _ = 9*(9*(u*u)) := by grind
    _ ≤ _ := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ ht)

theorem ratio (H : Nat) (h : 3 ≤ H) : 27*2^H ≤ 8*3^H := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le h
  induction k with
  | zero => decide
  | succ k ih => rw [Nat.add_succ, Nat.pow_succ, Nat.pow_succ]; omega

theorem small {H u n x : Nat} (h : 3 ≤ H) (e : 2*n+1 = 3^H*u)
    (ex : x+1 = 2^H*u) : 27*x < 16*n := by
  have r := Nat.mul_le_mul_right u (ratio H h)
  rw [Nat.mul_assoc,Nat.mul_assoc,← ex,← e] at r
  omega

theorem high_bound {H u n x : Nat} (h : 3 ≤ H) (e : 2*n+1 = 3^H*u)
    (hu : u%3 ≠ 0) (ex : x+1 = 2^H*u) (hne : ¬ 3^H ∣ n-x) :
    n*n ≤ 9*moving n := by
  have hx := small h e ex
  have hn : n%9 = 4 := by
    obtain ⟨r,hr⟩ := Nat.exists_eq_add_of_le h
    rw [hr,Nat.pow_add,Nat.mul_assoc] at e
    change 2*n+1 = 27*(3^r*u) at e
    omega
  obtain ⟨a,ha⟩ := (moving_spec n).1
  rw [← ha]
  match a with
  | 0 => rw [form, score_unit (by omega : n%3 ≠ 0)]; omega
  | 1 =>
    have hq := Nat.mul_self_le_mul_self (by omega : n ≤ 4*((n-1)/3))
    rw [form, show n-1 = 3*((n-1)/3) by omega, score_three,
        score_unit (by omega : (n-1)/3 % 3 ≠ 0)]
    have iden (v : Nat) : (4*v)*(4*v) = 16*(v*v) := by grind
    rw [iden] at hq
    omega
  | k+2 =>
    rw [form]
    have he := highForm_eq n k
    rcases Nat.lt_trichotomy (k+2) H with hlt|heq|hgt
    · obtain ⟨r,hr⟩ := Nat.exists_eq_add_of_lt hlt
      have hz : 2*n+1 = 3^(k+2)*(3*(3^r*u)) := by
        rw [e,hr,Nat.pow_succ,Nat.pow_add]
        grind
      rw [hz,Nat.mul_left_comm (2^(k+2))] at he
      obtain ⟨v,ev,hv⟩ := difference_unit (Nat.pow_pos (by decide)) he (by
        rw [Nat.mul_left_comm (2^(k+2))]
        omega)
      exact quotient_lb (by omega) (by omega) ev hv
    · rw [heq,e,Nat.mul_left_comm (2^H), ← ex] at he
      have hs : highForm n k = 3^H*(n-x) := by
        rw [Nat.mul_sub]
        simp only [Nat.mul_add, Nat.mul_one] at he
        omega
      rw [hs,score_power]
      have hp := pow_low (by omega : 0 < n-x) hne
      have hq := Nat.mul_self_le_mul_self (by omega : n ≤ 3*(n-x))
      have hid : (3*(n-x))*(3*(n-x)) = 9*((n-x)*(n-x)) := by grind
      rw [hid] at hq
      omega
    · obtain ⟨r,hr⟩ := Nat.exists_eq_add_of_lt hgt
      have hq : 3^(k+2) = 3^H*(3*3^r) := by
        rw [hr,Nat.pow_succ,Nat.pow_add]
        grind
      rw [e,Nat.mul_left_comm (2^(k+2)),hq,Nat.mul_assoc (3^H)] at he
      obtain ⟨v,ev,hv⟩ := difference_unit (Nat.pow_pos (by decide)) he (by
        rw [Nat.mul_assoc 3]
        have hm := units (two_unit (k+2)) hu
        omega)
      exact quotient_lb (by omega) (by omega) ev hv


theorem orbit_add (i j n : Nat) : orbit (i+j) n = orbit j (orbit i n) := by
  induction i generalizing n with
  | zero => simp [orbit]
  | succ i ih => rw [Nat.succ_add,orbit]; exact ih (T n)

theorem inverse {H n u : Nat} (h : 2 ≤ H) (e : 2*n+1 = 3^H*u) :
    ∃ x, x+1 = 2^H*u ∧ 0 < x ∧ x < n ∧ orbit (H+1) x = n := by
  have hu : 0 < u := by
    cases u with
    | zero => simp at e
    | succ u => omega
  have hb : 4 ≤ 2^H := Nat.pow_le_pow_right (by decide : 0 < 2) h
  have hp := Nat.mul_le_mul hb hu
  let x := 2^H*u-1
  have ex : x+1 = 2^H*u := by unfold x; omega
  refine ⟨x,ex,by omega,?_,?_⟩
  · rcases Nat.eq_or_lt_of_le h with h2|h3
    · rw [← h2] at ex e
      simp only [Nat.reducePow] at ex e
      omega
    · have := small h3 e ex
      omega
  · unfold x
    rw [Six.last,Six.run H u hu,← e]
    unfold T
    split <;> omega

theorem double_ratio {H : Nat} (h : 2 ≤ H) :
    81*((2*2^H*2^H)*(2*2^H*2^H)) ≤ 144*(3^H*3^H*3^H) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le h
  induction k with
  | zero => decide
  | succ k ih =>
    have id₁ (a : Nat) :
        81*((2*(a*2)*(a*2))*(2*(a*2)*(a*2))) = 16*(81*((2*a*a)*(2*a*a))) := by grind
    have id₂ (a : Nat) : 144*(a*3*(a*3)*(a*3)) = 27*(144*(a*a*a)) := by grind
    rw [Nat.add_succ, Nat.pow_succ, Nat.pow_succ, id₁, id₂]
    omega

theorem double_gain {H u v x y : Nat} (h : 2 ≤ H) (ex : x+1 = 2^H*u)
    (ev : 2*x+1 = 3^H*v) (ey : y+1 = 2^H*v) :
    81*(y*y) < 144*(3^H*(u*u)) := by
  let a := 2*2^H*2^H
  have hlin : 3^H*y < a*u := by
    calc
      3^H*y < 3^H*(y+1) := Nat.mul_lt_mul_of_pos_left (by omega) (Nat.pow_pos (by decide))
      _ = 2^H*(2*x+1) := by rw [ey,Nat.mul_left_comm,← ev]
      _ < 2^H*(2*(x+1)) := Nat.mul_lt_mul_of_pos_left (by omega) (Nat.two_pow_pos H)
      _ = a*u := by rw [ex]; unfold a; grind
  have hp := Nat.pow_pos (n := H) (by decide : 0 < 3)
  apply (Nat.mul_lt_mul_left (Nat.mul_pos hp hp)).mp
  calc
    _ = 81*((3^H*y)*(3^H*y)) := by grind
    _ < 81*((a*u)*(a*u)) := Nat.mul_lt_mul_of_pos_left (sq_lt hlin) (by decide)
    _ = 81*(a*a)*(u*u) := by grind
    _ ≤ 144*(3^H*3^H*3^H)*(u*u) := Nat.mul_le_mul_right _ (double_ratio h)
    _ = _ := by grind

/-- A strictly cheaper ancestor whose scaled square is below F(n). -/
def Lower (n : Nat) : Prop :=
  ∃ x l, 0 < x ∧ orbit l x = n ∧ 81*(x*x) < F n

theorem lower_of_P {n x l : Nat} (hp : 0 < x) (hx : x < n) (he : orbit l x = n)
    (hl : 81*(x*x) < 144*P n) : Lower n := by
  refine ⟨x,l,hp,he,Nat.lt_min.mpr ⟨?_,Nat.lt_of_lt_of_le hl (Nat.le_max_left _ _)⟩⟩
  exact Nat.mul_lt_mul_of_pos_left (sq_lt hx) (by decide)

theorem lower_of_R {n x l : Nat} (hp : 0 < x) (hx : x < n) (he : orbit l x = n)
    (hs : 27*x < 16*n) (hr : n*n ≤ 9*moving n) : Lower n := by
  have hsq := sq_lt hs
  have iden (a x : Nat) : (a*x)*(a*x) = (a*a)*(x*x) := by grind
  rw [iden,iden] at hsq
  have hl : 81*(x*x) < 256*moving n := by omega
  refine ⟨x,l,hp,he,Nat.lt_min.mpr ⟨?_,Nat.lt_of_lt_of_le hl (Nat.le_max_right _ _)⟩⟩
  exact Nat.mul_lt_mul_of_pos_left (sq_lt hx) (by decide)

theorem high_lower {n H u : Nat} (h : 2 ≤ H) (e : 2*n+1 = 3^H*u)
    (hu : u % 3 ≠ 0) : Lower n := by
  obtain ⟨x,ex,hx,hxn,px⟩ := inverse h e
  have ep : P n = 3^H*(u*u) := by rw [P,e,score_power,score_unit hu]
  rcases Nat.eq_or_lt_of_le h with h2|h3
  · apply lower_of_P hx hxn px
    rw [ep,← h2]
    rw [← h2] at ex
    have hsq := sq_lt (show x < 4*u by simp only [Nat.reducePow] at ex; omega)
    have iden (a : Nat) : (4*a)*(4*a) = 16*(a*a) := by grind
    rw [iden] at hsq
    simp only [Nat.reducePow]
    omega
  · by_cases hdiv : 3^H ∣ n-x
    · have ed : 3^H ∣ 2*x+1 := by
        rw [show 2*x+1 = 3^H*u - 2*(n-x) by omega]
        apply Nat.dvd_sub (Nat.dvd_mul_right _ _)
        obtain ⟨w,hw⟩ := hdiv
        rw [hw,Nat.mul_left_comm]
        exact Nat.dvd_mul_right _ _
      obtain ⟨v,ev⟩ := ed
      obtain ⟨y,ey,hy,hyx,py⟩ := inverse h ev
      apply lower_of_P hy (Nat.lt_trans hyx hxn) (show orbit (H+1+(H+1)) y = n by
        rw [orbit_add,py,px])
      rw [ep]
      exact double_gain h ex ev ey
    · exact lower_of_R hx hxn px (small h3 e ex) (high_bound h3 e hu ex hdiv)

theorem cap (n : Nat) : F n ≤ 81*(n*n) := Nat.min_le_left _ _

theorem normalize (n : Nat) : F n = 81*(n*n) ∨ Lower n := by
  obtain ⟨H,u,e,hu⟩ := strip (2*n+1) (by omega)
  by_cases h : 2 ≤ H
  · exact .inr (high_lower h e hu)
  left
  have ep : P n = 3^H*(u*u) := by rw [P,e,score_power,score_unit hu]
  have hsq := Nat.mul_self_le_mul_self (by omega : 2*n ≤ 3^H*u)
  have iden (a x : Nat) : (a*x)*(a*x) = (a*a)*(x*x) := by grind
  rw [iden,iden] at hsq
  apply Nat.min_eq_left
  apply Nat.le_trans _ (Nat.le_max_left _ _)
  rw [ep]
  have hz : H = 0 ∨ H = 1 := by omega
  rcases hz with rfl|rfl <;> simp only [Nat.reducePow] at hsq ⊢ <;> omega

/-- The comparison clock is unrestricted. The forward clock b is fixed. -/
def AtDate (r : Nat → Nat) (n b : Nat) : Prop :=
  ∃ m l, 0 < m ∧ r m < r n ∧ orbit l m = orbit b n

/-- At each ordinary source and every forward date the two reachability
    predicates are equivalent. The lower witnesses can be different. -/
theorem clock_equivalence (n b : Nat) : AtDate F n b ↔ AtDate id n b := by
  constructor
  · rintro ⟨m,l,hm,hf,he⟩
    have hc := cap n
    rcases normalize m with em | ⟨x,j,hx,hp,hg⟩
    · refine ⟨m,l,hm,?_,he⟩
      change m < n
      apply Nat.lt_of_not_ge
      intro hn
      have := Nat.mul_self_le_mul_self hn
      omega
    · refine ⟨x,j+l,hx,?_,by rw [orbit_add,hp,he]⟩
      change x < n
      apply Nat.lt_of_not_ge
      intro hn
      have := Nat.mul_self_le_mul_self hn
      omega
  · rintro ⟨m,l,hm,hf,he⟩
    change m < n at hf
    rcases normalize n with en | ⟨x,j,hx,hp,hg⟩
    · exact ⟨m,l,hm,by have := cap m; have := sq_lt hf; omega,he⟩
    · exact ⟨x,j+b,hx,Nat.lt_of_le_of_lt (cap x) hg,by rw [orbit_add,hp]⟩

#print axioms RelaxedBridge.Weights.clock_equivalence

end RelaxedBridge.Weights
