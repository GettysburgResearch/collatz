import Scan

/-!
Independent integer crossings. A least failure forces a whole interval of
shifts to be represented, with a distinct length for each shift. The clock
is fixed by the endpoint in every unit-width crossing strip.
-/
namespace Collatz.Gaps

def gaps (x g : Nat) := (run x g).1
def endpoint (x g : Nat) := (run x g).2
def clock (x g : Nat) := (gaps x g).sum
def value (x g : Nat) := 2^(clock x g) * endpoint x g

theorem Trace.canonical {m g y : Nat} {w : List Nat} (h : Trace m g w y) :
    run m g = (w,y) := by
  have hh : (2^w.sum*y)%3^w.length = offset w%3^w.length := by
    rw [h.len,h.affine,Nat.add_mul_mod_self_left]
  obtain ⟨x,_,hr,he⟩ := decode h.positive h.odd hh
  rw [h.len] at hr he
  have heq : m = x := by
    apply Nat.mul_left_cancel (by exact Nat.pow_pos (a := 3) (n := g) (by decide))
    exact Nat.add_left_cancel (h.affine.symm.trans he)
  exact heq.symm ▸ hr

theorem First.exact {m : Nat} (h : First m) (g : Nat) :
    Trace m g (gaps m g) (endpoint m g) := by
  obtain ⟨w,y,hw⟩ := h.trace g
  unfold gaps endpoint
  rw [hw.canonical]
  exact hw

theorem First.low {m : Nat} (h : First m) (g : Nat) : m ≤ endpoint m g := by
  rw [← (h.exact g).reach]
  exact h.floor _

theorem First.step {m : Nat} (h : First m) (g : Nat) :
    value m (g+1) = 3*value m g + 2^(clock m g) := by
  have hor := (h.exact g).odd
  obtain ⟨a,y,_,hy,_,he⟩ := next_odd (endpoint m g) hor
  have hr : run m (g+1) = (a::gaps m g, y) := by
    rw [run]
    unfold endpoint at he
    simp only [← he,strip_odd hy a,gaps]
  change 2^(run m (g+1)).1.sum*(run m (g+1)).2 = _
  rw [hr]
  change 2^(a::gaps m g).sum*y = 3*(2^(gaps m g).sum*endpoint m g) + 2^(gaps m g).sum
  rw [List.sum_cons,Nat.add_comm a,Nat.pow_add, Nat.mul_assoc,he]
  grind

theorem First.prior {m : Nat} (h : First m) {i j b : Nat}
    (hij : i ≤ j) (hj : value m j < b*3^j) : value m i < b*3^i := by
  induction j with
  | zero => simpa only [show i = 0 by omega] using hj
  | succ j ih =>
    by_cases hi : i = j+1
    · exact hi.symm ▸ hj
    apply ih (by omega)
    rw [h.step, Nat.pow_succ, ← Nat.mul_assoc] at hj
    have : 0 < 2^(clock m j) := Nat.pow_pos (by decide)
    omega

theorem First.upper {m : Nat} (h : First m) :
    value m (2*m) < (2*m)*3^(2*m) := by
  exact ((h.exact (2*m)).tight h.pos (by omega) (by have := h.pos; omega)).1

private theorem first_true {P : Nat → Prop} {n : Nat} (h : P n) :
    ∃ i, i ≤ n ∧ P i ∧ ∀ j, j < i → ¬ P j := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : ∀ j, j < n → ¬ P j
    · exact ⟨n,Nat.le_refl n,h,hn⟩
    have hex : ∃ j, j < n ∧ P j := by
      apply Classical.byContradiction
      intro hno
      exact hn (fun j hj hp => hno ⟨j,hj,hp⟩)
    obtain ⟨j,hj,hp⟩ := hex
    obtain ⟨i,hi,hp,hfirst⟩ := ih j hj hp
    exact ⟨i,by omega,hp,hfirst⟩

/-- The normalized value is strictly inside the indicated unit interval. -/
structure Strip (g r D t : Nat) : Prop where
  large : 1 < g
  shift : r < g
  odd : D%2=1
  size : g+r ≤ 2*D
  left : (g+r-1)*3^g < 2^t*D
  right : 2^t*D < (g+r)*3^g

theorem First.strip {m : Nat} (h : First m) {r : Nat} (hr : 2*r ≤ m) :
    ∃ g, m < g+r ∧ g+r ≤ 2*m ∧ Strip g r (endpoint m g) (clock m g) := by
  have hm := h.large
  let P (i : Nat) := value m i < (i+r)*3^i
  have he : P (2*m-r) := by
    unfold P
    rw [Nat.sub_add_cancel (by omega : r ≤ 2*m)]
    exact h.prior (by omega) h.upper
  obtain ⟨g,hi,hg,hp⟩ := first_true he
  unfold P at hg hp
  have low : m < g+r := by
    apply Nat.lt_of_mul_lt_mul_right (a := 3^g)
    apply Nat.lt_of_le_of_lt _ hg
    unfold value clock
    rw [(h.exact g).affine,Nat.mul_comm m]
    omega
  have lo : (g+r-1)*3^g < value m g := by
    cases g with
    | zero => omega
    | succ j =>
      have hprev := Nat.le_of_not_gt (hp j (by omega))
      have hpos : 0 < 2^(clock m j) := Nat.pow_pos (by decide)
      rw [h.step, Nat.pow_succ, ← Nat.mul_assoc, show j+1+r-1 = j+r by omega]
      omega
  have hlow := h.low g
  exact ⟨g,low,by omega,by
    exact ⟨by omega,by omega,(h.exact g).odd,by omega,lo,hg⟩⟩

theorem Strip.long {g r D t : Nat} (h : Strip g r D t) : 2^t < 2*3^g := by
  have hd : 0 < D := by have := h.odd; omega
  apply Nat.lt_of_mul_lt_mul_right (a := D)
  calc
    _ < (g+r)*3^g := h.right
    _ ≤ 2*D*3^g := Nat.mul_le_mul_right _ h.size
    _ = _ := by ac_rfl

theorem Strip.floor {g r D t : Nat} (h : Strip g r D t) :
    (2^t*D)/3^g = g+r-1 := by
  have hp := h.large
  have hl := h.left
  have hr := h.right
  have hc : 0 < 3^g := Nat.pow_pos (by decide)
  have hd := (Nat.le_div_iff_mul_le hc).mpr (Nat.le_of_lt hl)
  have hu := (Nat.div_lt_iff_lt_mul hc).mpr hr
  omega

theorem Strip.unique_shift {g r s D t : Nat} (h : Strip g r D t)
    (j : Strip g s D t) : r = s := by
  have := h.large
  have hh := h.floor
  have hj := j.floor
  omega

private theorem Strip.time_le {g r D t u : Nat} (h : Strip g r D t)
    (j : Strip g r D u) : t ≤ u := by
  apply Nat.le_of_not_gt
  intro htu
  have ht : 2^(u+1) ≤ 2^t := Nat.pow_le_pow_right (by decide) htu
  have hc : 2^t*D < 2^t*D := by
    calc
      _ < (g+r)*3^g := h.right
      _ ≤ 2*(g+r-1)*3^g := Nat.mul_le_mul_right _ (by have := h.large; omega)
      _ = 2*((g+r-1)*3^g) := Nat.mul_assoc _ _ _
      _ < 2*(2^u*D) := Nat.mul_lt_mul_of_pos_left j.left (by decide)
      _ = 2^(u+1)*D := by rw [Nat.pow_succ]; ac_rfl
      _ ≤ _ := Nat.mul_le_mul_right _ ht
  exact Nat.lt_irrefl _ hc

theorem Strip.unique_clock {g r D t u : Nat} (h : Strip g r D t)
    (j : Strip g r D u) : t = u := Nat.le_antisymm (h.time_le j) (j.time_le h)

theorem Strip.distinct_lengths {m g j r s : Nat} (h : Strip g r (endpoint m g) (clock m g))
    (k : Strip j s (endpoint m j) (clock m j)) (hrs : r ≠ s) : g ≠ j := by
  intro he
  subst j
  exact hrs (h.unique_shift k)

theorem Strip.recip {g r D t c : Nat} (h : Strip g r D t) (hd : D ≤ c*(g+r-1)) :
    3^g < c*2^t := by
  apply Nat.lt_of_mul_lt_mul_left (a := g+r-1)
  calc
    _ < 2^t*D := h.left
    _ ≤ 2^t*(c*(g+r-1)) := Nat.mul_le_mul_left _ hd
    _ = _ := by ac_rfl

theorem Strip.unique_endpoint {g r D E t : Nat} (h : Strip g r D t)
    (j : Strip g r E t) (hd : D ≤ 2*(g+r-1)) : D = E := by
  have hsmall := h.recip hd
  have hlarge := h.large
  have hh : (g+r-1)*3^g + 3^g = (g+r)*3^g := by
    rw [← Nat.succ_mul,show (g+r-1).succ=g+r by omega]
  have hl := h.left
  have hr := h.right
  have jl := j.left
  have jr := j.right
  have ho := h.odd
  have jo := j.odd
  by_cases he : D = E
  · exact he
  by_cases hle : D < E
  · have hm := Nat.mul_le_mul_left (2^t) (show D+2 ≤ E by omega)
    rw [Nat.mul_add] at hm
    omega
  have hm := Nat.mul_le_mul_left (2^t) (show E+2 ≤ D by omega)
  rw [Nat.mul_add] at hm
  omega

theorem Strip.two_near {g r D E t u : Nat} (h : Strip g r D t)
    (j : Strip g r E u) (he : E ≤ 2*(g+r-1)) : t ≤ u+1 := by
  have hp := h.long
  have hj := j.recip he
  apply Nat.le_of_not_gt
  intro ht
  have hh := Nat.pow_le_pow_right (by decide : 0 < 2) (show u+2 ≤ t by omega)
  rw [Nat.pow_add] at hh
  omega

theorem Strip.unique_near {g r D E t u : Nat} (h : Strip g r D t)
    (j : Strip g r E u) (hd : D ≤ g+r-1) (he : E ≤ g+r-1) :
    D = E ∧ t = u := by
  have hlo := h.recip (c := 1) (by omega)
  have jlo := j.recip (c := 1) (by omega)
  have hup := h.long
  have jup := j.long
  have aux : ∀ i j : Nat, 3^g < 1*2^i → 2^j < 2*3^g → j ≤ i := by
    intro i j hi hj
    apply Nat.le_of_not_gt
    intro hij
    have hh := Nat.pow_le_pow_right (by decide : 0 < 2) (show i+1 ≤ j by omega)
    rw [Nat.pow_succ] at hh
    omega
  have htu := Nat.le_antisymm (aux u t jlo hup) (aux t u hlo jup)
  subst u
  exact ⟨h.unique_endpoint j (by omega), rfl⟩

private theorem two_le_power {g : Nat} (hg : 1 < g) : 2*g ≤ 2^g := by
  induction g with
  | zero => omega
  | succ g ih =>
    by_cases hc : g = 1
    · subst g; decide
    have := ih (by omega)
    rw [Nat.pow_succ]
    omega

theorem Strip.representative {g r D t : Nat} (h : Strip g r D t) (ht : g ≤ t) :
    D < 3^g := by
  have hh := h.shift
  have hl := two_le_power h.large
  apply Nat.lt_of_mul_lt_mul_left (a := 2^t)
  exact Nat.lt_of_lt_of_le h.right (Nat.mul_le_mul_right _
    (Nat.le_trans (by omega : g+r ≤ 2^g) (Nat.pow_le_pow_right (by decide) ht)))

theorem length_le_total {w : List Nat} (hw : ∀ a ∈ w, 0 < a) :
    w.length ≤ w.sum := by
  induction w with
  | nil => simp
  | cons a w ih =>
    have ha := hw a (by simp)
    have hh := ih (fun i hi => hw i (by simp [hi]))
    rw [List.length_cons,List.sum_cons]
    omega

/-- Parameter d is the first dyadic at least m. The entire hit predicate
depends on the trit address; no source or orbit predicate occurs here. -/
def ShiftHit (d r : Nat) := ∃ g w D, d < 4*g ∧ g+r ≤ 2*d ∧ d < 2*D ∧
    Strip g r D w.sum ∧ w.length = g ∧ (∀ a ∈ w, 0 < a) ∧ D < 3^g ∧
    (2^w.sum*D)%3^g = offset w%3^g

theorem First.shifts {m : Nat} (h : First m) :
    ∃ d, Dyadic d ∧ 256 ≤ d ∧ m ≤ d ∧ d < 2*m ∧ ∀ r, 4*r ≤ d → ShiftHit d r := by
  obtain ⟨g,⟨i,hi⟩,hg,hl,hu⟩ := scale h.large
  cases i with
  | zero => omega
  | succ i =>
    rw [Nat.pow_succ] at hi
    let d := 2^i
    change g = d*2 at hi
    refine ⟨d,⟨i,rfl⟩,by omega,by omega,by omega,?_⟩
    intro r hr
    obtain ⟨j,hmin,hmax,hs⟩ := h.strip (r := r) (by omega)
    have ht := h.exact j
    have he := h.low j
    refine ⟨j,gaps m j,endpoint m j,by omega,by omega,by omega,hs,ht.len,ht.positive,
      hs.representative ?_,?_⟩
    · exact Nat.le_trans (Nat.le_of_eq ht.len.symm) (length_le_total ht.positive)
    · rw [ht.affine, Nat.add_mul_mod_self_left]

/-- Open sufficient condition: for every eligible dyadic d, omit at least
one shift in [0,d/4]. There is no requirement to exclude every shift. -/
def MissingShift := ∀ d, Dyadic d → 256 ≤ d → ∃ r, 4*r ≤ d ∧ ¬ ShiftHit d r

theorem of_missing_shift (h : MissingShift) : ReachesOne := by
  apply Classical.byContradiction
  intro hf
  obtain ⟨m,hm⟩ := first_failure hf
  obtain ⟨d,hd,hl,_,_,hs⟩ := hm.shifts
  obtain ⟨r,hr,hn⟩ := h d hd hl
  exact hn (hs r hr)

end Collatz.Gaps
