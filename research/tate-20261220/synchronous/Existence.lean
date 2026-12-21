import synchronous.Gain

/-! Existence of the permanent minimum of every synchronized class. -/
open IncomingClock Finset
namespace Synchronous

def First (x y t : ℕ) : Prop :=
    E t y = E t x ∧ ∀ i < t, E i y ≠ E i x

def Locks (x : ℕ) : Prop :=
    ∃ B : ℕ, ∀ y t : ℕ, y%3 ≠ 0 → First x y t → L t y < L t x → t ≤ B

def Aperiodic (x : ℕ) := Function.Injective (fun i => E i x)
def Periodic (x : ℕ) := ∃ p, 0 < p ∧ E p x = x

theorem ret {x p : ℕ} (e : E p x = x) (d : ℕ) : E (d*p) x = x := by
  induction d with
  | zero => simp [E]
  | succ d ih => rw [Nat.succ_mul, (splitClock _ _ _).1, ih, e]

theorem late {i j y : ℕ} (e : E i y = E j y) (a : ℕ) : E (i+a) y = E (j+a) y := by
  rw [(splitClock i a y).1, (splitClock j a y).1, e]

theorem repeatOrbit {i j y : ℕ} (h : i < j) (e : E i y = E j y) :
    E (j-i) (E i y) = E i y := by
  rw [← (splitClock i (j-i) y).1, show i+(j-i) = j by omega, ← e]

theorem firstSimple {x y t : ℕ} (hx : Aperiodic x ∨ Periodic x) (h : First x y t) :
    Simple y t := by
  have aux (i j : ℕ) (hij : i < j) (hj : j < t) (e : E i y = E j y) : False := by
    rcases hx with ha | ⟨p,hp,ep⟩
    · have eq := late e t
      rw [extendMeet h.1 (show t ≤ i+t by omega), extendMeet h.1 (show t ≤ j+t by omega)] at eq
      have : i+t = j+t := ha eq
      omega
    · let d := t*p*(j-i)
      have hdt : t ≤ d := (Nat.le_mul_of_pos_right t hp).trans
        (Nat.le_mul_of_pos_right _ (by omega))
      have hy : E (i+d) y = E i y := by
        rw [(splitClock _ _ _).1]
        exact ret (repeatOrbit hij e) (t*p)
      have ex : E (i+d) x = E i x := by
        rw [Nat.add_comm,(splitClock _ _ _).1,
          show d = (t*(j-i))*p by unfold d; ring, ret ep]
      exact h.2 i (by omega) (hy.symm.trans
        ((extendMeet h.1 (show t ≤ i+d by omega)).trans ex))
  intro i hi j hj e
  rcases lt_trichotomy i j with hij|hij|hij
  · exact (aux i j hij hj e).elim
  · exact hij
  · exact (aux j i hij hi e.symm).elim

theorem hitUnique {x y z t u i j : ℕ} (ha : Aperiodic x)
    (hy : First x y t) (hz : First x z u) (hi : i < t) (hj : j < u)
    (e : E i y = E j z) : t = u := by
  have a : E (i+(t+u)) x = E (j+(t+u)) x := by
    rw [← extendMeet hy.1 (show t ≤ i+(t+u) by omega),
        ← extendMeet hz.1 (show u ≤ j+(t+u) by omega),
        (splitClock i _ y).1,(splitClock j _ z).1,e]
  have b : i+(t+u) = j+(t+u) := ha a
  have : j = i := by omega
  subst j
  rcases lt_trichotomy t u with h|h|h
  · exact (hz.2 t h ((extendMeet e hi.le).symm.trans hy.1)).elim
  · exact h
  · exact (hy.2 u h ((extendMeet e hj.le).trans hz.1)).elim

theorem hitBound {x : ℕ} (ha : Aperiodic x) (C : ℕ) :
    ∃ B : ℕ, ∀ y t i, First x y t → i < t → E i y < C → t ≤ B := by
  induction C with
  | zero => exact ⟨0,fun _ _ _ _ _ h => by omega⟩
  | succ C ih =>
    obtain ⟨B,hB⟩ := ih
    by_cases h : ∃ y t i, First x y t ∧ i < t ∧ E i y = C
    · obtain ⟨y,t,i,hf,hi,eq⟩ := h
      refine ⟨B+t,?_⟩
      intro z u j hg hj he
      rcases lt_or_eq_of_le (Nat.le_of_lt_succ he) with l|l
      · exact (hB z u j hg hj l).trans (by omega)
      · have := hitUnique ha hf hg hi hj (eq.trans l.symm)
        omega
    · refine ⟨B,?_⟩
      intro z u j hg hj he
      have ne : E j z ≠ C := fun d => h ⟨z,u,j,hg,hj,d⟩
      exact hB z u j hg hj (by omega)

theorem seesOdd (x : ℕ) (hx : 0 < x) : ∃ i, E i x % 2 = 1 := by
  induction x using Nat.strong_induction_on with
  | h x ih =>
    rcases show x%2 = 0 ∨ x%2 = 1 by omega with h|h
    · have ht : T x = x/2 := by unfold T; rw [if_pos h]
      obtain ⟨i,hi⟩ := ih (T x) (by omega) (by omega)
      exact ⟨i+1, by rw [E,hi]⟩
    · exact ⟨0,h⟩

theorem gainPositive (x : ℕ) (hx : 0 < x) : ∃ m, 0 < gain m x := by
  obtain ⟨i,hi⟩ := seesOdd x hx
  refine ⟨i+1,?_⟩
  exact (phiPos _ hi).trans_le (single_le_sum (f:=fun j => phi (E j x))
    (fun j _ => phiNonneg _) (mem_range.mpr (Nat.lt_succ_self i)))

theorem lockEscape {x : ℕ} (hx : 0 < x) (ha : Aperiodic x) : Locks x := by
  obtain ⟨k,hk⟩ := gainPositive x hx
  have lim : Filter.Tendsto (fun m : ℕ => (6000:ℝ)*r^m) Filter.atTop (nhds 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one r0.le r1).const_mul (6000:ℝ)
  obtain ⟨m,hm⟩ := (lim.eventually (gt_mem_nhds hk)).exists
  change 6000*r^m < gain k x at hm
  obtain ⟨B,hB⟩ := hitBound ha (32^m)
  refine ⟨B+k,?_⟩
  intro y t hy hf lt
  by_cases h : ∃ i < t, E i y < 32^m
  · obtain ⟨i,hi,he⟩ := h
    exact (hB y t i hf hi he).trans (by omega)
  push_neg at h
  have a := gainTail y t m (firstSimple (Or.inl ha) hf) h
  have b := gainBeats hx (by omega) hf.1 lt
  by_contra! hgt
  have d := gainMono x (show k ≤ t by omega)
  linarith

theorem addGain (x m n : ℕ) : gain (m+n) x = gain m x + gain n (E m x) := by
  unfold gain
  rw [sum_range_add]
  congr 1
  exact sum_congr rfl fun i _ => by rw [(splitClock m i x).1]

theorem lockCycle {x : ℕ} (hx : 0 < x) (hp : Periodic x) : Locks x := by
  obtain ⟨k,hk⟩ := gainPositive x hx
  obtain ⟨p,hp',ep⟩ := hp
  let d := k*p
  have hd : 0 < gain d x := hk.trans_le (gainMono x (Nat.le_mul_of_pos_right k hp'))
  have ed : E d x = x := ret ep k
  have many (n : ℕ) : gain (n*d) x = n * gain d x := by
    induction n with
    | zero => simp [gain]
    | succ n ih =>
      rw [Nat.succ_mul,addGain,ret ed,ih,Nat.cast_succ]
      ring
  obtain ⟨N,hN⟩ := exists_nat_gt (6000 / gain d x)
  have hlarge : 6000 < gain (N*d) x := by rw [many]; exact (div_lt_iff₀ hd).mp hN
  refine ⟨N*d,?_⟩
  intro y t hy hf lt
  have hsimple := firstSimple (Or.inr (show Periodic x from ⟨p,hp',ep⟩)) hf
  have a := gainBound y t (by omega) hsimple
  have b := gainBeats hx (by omega) hf.1 lt
  by_contra! hgt
  have h := gainMono x hgt.le
  linarith

theorem regular (x : ℕ) : ∃ a t, E t a = E t x ∧ (Aperiodic a ∨ Periodic a) ∧
    ∃ k, a = E k x := by
  by_cases hx : Aperiodic x
  · exact ⟨x,0,rfl,Or.inl hx,0,rfl⟩
  unfold Aperiodic Function.Injective at hx
  push_neg at hx
  obtain ⟨i,j,e,ne⟩ := hx
  obtain ⟨i,j,h,e⟩ : ∃ i j, i < j ∧ E i x = E j x := by
    rcases lt_or_gt_of_ne ne with h|h
    · exact ⟨i,j,h,e⟩
    · exact ⟨j,i,h,e.symm⟩
  let p := j-i
  have ep : E p (E i x) = E i x := repeatOrbit h e
  have hp : 0 < p := by unfold p; omega
  refine ⟨E (i*p) x,i,?_,Or.inr ⟨p,hp,?_⟩,i*p,rfl⟩
  · rw [← (splitClock _ _ _).1, Nat.add_comm,(splitClock _ _ _).1,ret ep]
  · obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (Nat.le_mul_of_pos_right i hp)
    rw [hk,(splitClock i k x).1,← (splitClock k p _).1,Nat.add_comm k p,
        (splitClock p k _).1,ep]

theorem existsWin {x : ℕ} (hx : x%3 ≠ 0) (t : ℕ) :
    ∃ y, Wins t y ∧ E t y = E t x := by
  classical
  have h : ∃ s, ∃ y : ℕ, y%3 ≠ 0 ∧ E t y = E t x ∧ L t y = s :=
      ⟨_,x,hx,rfl,rfl⟩
  obtain ⟨y,hy,e,eq⟩ := Nat.find_spec h
  refine ⟨y,⟨hy,?_⟩,e⟩
  intro z hz ez
  rw [eq]
  exact Nat.find_min' h ⟨z,hz,ez.trans e,rfl⟩

theorem extendLe {a b t : ℕ} (h : E t a = E t b) (le : L t a ≤ L t b)
    {n : ℕ} (hn : t ≤ n) : L n a ≤ L n b := by
  obtain ⟨u,rfl⟩ := Nat.exists_eq_add_of_le hn
  unfold L at *
  rw [(splitClock t u a).2,(splitClock t u b).2,h,add_comm (Q t a),add_comm (Q t b),
    pow_add,pow_add,Nat.mul_assoc,Nat.mul_assoc]
  exact Nat.mul_le_mul_left _ le

theorem lockPermanent {x : ℕ} (hx : x%3 ≠ 0) (h : Locks x) :
    ∃ y t, Permanent y ∧ E t y = E t x := by
  obtain ⟨B,hB⟩ := h
  obtain ⟨y,hy,ey⟩ := existsWin hx B
  refine ⟨y,B,?_,ey⟩
  intro u
  refine ⟨hy.1,?_⟩
  intro z hz ez
  by_contra! l
  let n := B+u
  have bu : B ≤ n := by unfold n; omega
  have ub : u ≤ n := by unfold n; omega
  have a := extendMeet ez ub
  have b := extendMeet ey bu
  have s := extendLt ez l ub
  have d := extendLe ey (hy.2 x hx ey.symm) bu
  have e := a.trans b
  have ht : ∃ t, E t z = E t x := ⟨n,e⟩
  let t := Nat.find ht
  have ft : First x z t := ⟨Nat.find_spec ht,fun _ hi => Nat.find_min ht hi⟩
  have tn : t ≤ n := Nat.find_min' ht e
  have zx : L t z < L t x := by
    by_contra! l'
    have := extendLe ft.1.symm l' tn
    omega
  have tb := hB z t hz ft zx
  have zb := (extendMeet ft.1 tb).trans ey.symm
  exact (not_lt.mpr (extendLe zb.symm (hy.2 z hz zb) bu)) s

theorem existsPermanent {x : ℕ} (hx : x%3 ≠ 0) :
    ∃ y t, Permanent y ∧ E t y = E t x := by
  obtain ⟨a,i,ea,ha,k,ek⟩ := regular x
  have ua : a%3 ≠ 0 := by rw [ek]; exact unitOut k x hx
  have h : Locks a := ha.elim (lockEscape (by omega)) (lockCycle (by omega))
  obtain ⟨y,t,hy,ey⟩ := lockPermanent ua h
  exact ⟨y,t+i,hy,(extendMeet ey (by omega)).trans (extendMeet ea (by omega))⟩

#print axioms existsPermanent
end Synchronous
