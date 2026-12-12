import Std

/-!
# A uniformly timed, ordinary dyadic section for the shortcut Collatz map

The clock is the number of departures from odd states. The generic argument
uses finite integer inequalities and applies even when a positive orbit
repeats. The small-source certificate at the end is reduced by the kernel.

No descent or convergence conclusion for an arbitrary section point is assumed.
-/

namespace Direct63

def T (n : Nat) : Nat := if n % 2 = 0 then n / 2 else (3*n+1)/2

/-- A genuine finite trajectory, with exactly j odd departures. -/
inductive Walk : Nat → Nat → Nat → Prop
  | here (n : Nat) : Walk n 0 n
  | step {n j y : Nat} (h : Walk n j y) : Walk n (j + y % 2) (T y)

theorem Walk.trans {n j y i z : Nat} (h : Walk n j y) (g : Walk y i z) :
    Walk n (j+i) z := by
  induction g with
  | here => exact h
  | step _ ih => rw [← Nat.add_assoc]; exact ih.step

theorem T_pos {n : Nat} (hn : 0 < n) : 0 < T n := by
  unfold T
  split <;> omega

theorem Walk.pos {n j y : Nat} (h : Walk n j y) (hn : 0 < n) : 0 < y := by
  induction h with
  | here => exact hn
  | step _ ih => exact T_pos ih

/-- A floor on a finite piece of the actual orbit, counting only odd moves. -/
def Floor (B n t : Nat) : Prop :=
  ∀ {j y}, j ≤ t → Walk n j y → B ≤ y

theorem Floor.after {B n t i u y : Nat} (h : Floor B n t)
    (w : Walk n i y) (hi : i+u ≤ t) : Floor B y u := by
  intro j z hj wz
  exact h (by omega) (w.trans wz)

theorem strip {n : Nat} (hn : 0 < n) :
    ∃ x a : Nat, Walk n 0 x ∧ x % 2 = 1 ∧ 2^a * x = n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hp : n % 2 = 0
    · have ht : T n = n/2 := by simp [T, hp]
      obtain ⟨x, a, w, hx, he⟩ := ih (T n) (by omega) (T_pos hn)
      have ws : Walk n 0 (T n) := by simpa [hp] using (Walk.here n).step
      refine ⟨x, a+1, ws.trans w, hx, ?_⟩
      rw [Nat.pow_succ', Nat.mul_assoc, he]
      omega
    · exact ⟨n, 0, Walk.here n, by omega, by simp⟩

theorem oneOdd {B n t : Nat} (hn : 0 < n) (f : Floor B n t) :
    ∃ y a : Nat, Walk n 1 y ∧ y % 2 = 1 ∧ 3*n ≤ 2^a * y ∧
      2^a * y * B ≤ (3*B+1)*n := by
  obtain ⟨x, r, w, hx, he⟩ := strip hn
  obtain ⟨y, s, v, hy, hd⟩ := strip (T_pos (w.pos hn))
  have wx : Walk n 1 (T x) := by simpa [hx] using w.step
  have fx : B ≤ x := f (by omega) w
  have tx : 2*T x = 3*x+1 := by unfold T; split <;> omega
  have hh : 2^(r+(1+s)) * y = 3*n + 2^r := by
    rw [Nat.pow_add, Nat.pow_add, Nat.pow_one, Nat.mul_assoc,
        Nat.mul_assoc, hd, tx, Nat.mul_add, Nat.mul_one, ← he]
    ac_rfl
  refine ⟨y, r+(1+s), wx.trans v, hy, ?_, ?_⟩
  · rw [hh]; exact Nat.le_add_right _ _
  · rw [hh, Nat.add_mul, Nat.add_mul, Nat.one_mul]
    have h : 2^r * B ≤ n := he ▸ Nat.mul_le_mul_left (2^r) fx
    exact Nat.add_le_add (by exact Nat.le_of_eq (by ac_rfl)) h

/-- A finite odd-clock block with explicit multiplicative bounds. -/
theorem block {B n t q : Nat} (hn : 0 < n) (f : Floor B n t) (hq : q ≤ t) :
    ∃ y a : Nat, Walk n q y ∧ (0 < q → y % 2 = 1) ∧ 3^q*n ≤ 2^a*y ∧
      2^a*y*B^q ≤ (3*B+1)^q*n := by
  induction q generalizing n t with
  | zero => exact ⟨n, 0, Walk.here n, by simp⟩
  | succ q ih =>
    obtain ⟨x,r,w,_,lo,hi⟩ := ih hn f (by omega)
    obtain ⟨y,s,v,hy,lo',hi'⟩ := oneOdd (w.pos hn) (f.after w (u:=0) (by omega))
    refine ⟨y, r+s, w.trans v, fun _ => hy, ?_, ?_⟩
    · rw [Nat.pow_add 2 r s, Nat.pow_succ']
      calc
        _ = 3 * (3^q*n) := by ac_rfl
        _ ≤ 3 * (2^r*x) := Nat.mul_le_mul_left _ lo
        _ = 2^r * (3*x) := by ac_rfl
        _ ≤ 2^r * (2^s*y) := Nat.mul_le_mul_left _ lo'
        _ = _ := by ac_rfl
    · rw [Nat.pow_add, Nat.pow_succ, Nat.pow_succ]
      calc
        _ = (2^r * B^q) * (2^s*y*B) := by ac_rfl
        _ ≤ (2^r * B^q) * ((3*B+1)*x) := Nat.mul_le_mul_left _ hi'
        _ = (3*B+1) * (2^r*x*B^q) := by ac_rfl
        _ ≤ (3*B+1) * ((3*B+1)^q*n) := Nat.mul_le_mul_left _ hi
        _ = _ := by ac_rfl

/-- Odd section points in the half-open intervals [2^k,(1+1/D)2^k). -/
def Section (D y : Nat) : Prop :=
  y % 2 = 1 ∧ ∃ k : Nat, 2^k ≤ y ∧ D*y < (D+1)*2^k

theorem cancel_right {a b c : Nat} (h : b*a < c*a) : b<c := by
  by_cases hp : c ≤ b
  · exact False.elim (Nat.not_lt_of_ge (Nat.mul_le_mul_right _ hp) h)
  · omega

theorem cancel_left {a b c : Nat} (h : a*b < a*c) : b<c := by
  by_cases hp : c ≤ b
  · exact False.elim (Nat.not_lt_of_ge (Nat.mul_le_mul_left _ hp) h)
  · omega

private theorem below {B D q p a k n y : Nat} (hB : 0 < B)
    (hbud : D*(3*B+1)^q ≤ (D+1)*2^p*B^q)
    (hlt : n < 2^k) (hub : 2^a*y*B^q ≤ (3*B+1)^q*n) :
    D*(2^a*y) < (D+1)*2^(p+k) := by
  apply cancel_right (a:=B^q)
  calc
    _ = D * (2^a*y*B^q) := by ac_rfl
    _ ≤ D * ((3*B+1)^q*n) := Nat.mul_le_mul_left _ hub
    _ = D*(3*B+1)^q*n := by ac_rfl
    _ ≤ (D+1)*2^p*B^q*n := Nat.mul_le_mul_right _ hbud
    _ < (D+1)*2^p*B^q*2^k :=
      Nat.mul_lt_mul_of_pos_left hlt (Nat.mul_pos
        (Nat.mul_pos (Nat.succ_pos _) (Nat.pow_pos (by decide))) (Nat.pow_pos hB))
    _ = _ := by rw [Nat.pow_add]; ac_rfl

theorem exp_le {D a b y : Nat} (hD : 0 < D) (hy : 0 < y)
    (hu : D*(2^a*y) < (D+1)*2^b) : a ≤ b := by
  by_cases ha : a ≤ b
  · exact ha
  · have hz : (D+1)*2^b ≤ D*(2^a*y) := by
      calc
        _ ≤ (D*2)*2^b := Nat.mul_le_mul_right _ (by omega)
        _ = D*2^(b+1) := by rw [Nat.pow_succ]; ac_rfl
        _ ≤ D*2^a := Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) (by omega))
        _ ≤ _ := Nat.mul_le_mul_left _ (Nat.le_mul_of_pos_right _ hy)
    omega

/-- Take q odd departures at a time. Keep a power of 2 above the state,
    reducing its exponent by the actual halving count at each block. -/
theorem seek {B D q p L n k : Nat} (hB : 0 < B) (hD : 0 < D) (hq : 0 < q)
    (hbud : D*(3*B+1)^q ≤ (D+1)*2^p*B^q)
    (hn : 0 < n) (flt : Floor B n (q*L)) (hlt : n < 2^k)
    (hcatch : (2^p)^L*2^k ≤ (3^q)^L*n) :
    ∃ i y : Nat, 0 < i ∧ i ≤ L ∧ Walk n (q*i) y ∧ Section D y := by
  induction L generalizing n k with
  | zero => simp at hcatch; exact False.elim (Nat.not_lt_of_ge hcatch hlt)
  | succ L ih =>
    rw [Nat.mul_succ] at flt
    obtain ⟨y,a,w,hy,lo,hi⟩ := block hn flt (q:=q) (by omega)
    have yp := w.pos hn
    have hu := below hB hbud hlt hi
    obtain ⟨b, hb⟩ := Nat.exists_eq_add_of_le (exp_le hD yp hu)
    rw [hb, Nat.pow_add] at hu
    by_cases hhit : 2^b ≤ y
    · refine ⟨1, y, by omega, by omega, by simpa using w, hy hq, b, hhit, ?_⟩
      apply cancel_left (a:=2^a)
      calc
        _ = D*(2^a*y) := by ac_rfl
        _ < (D+1)*(2^a*2^b) := hu
        _ = _ := by ac_rfl
    · have hh : (2^p)^L*2^b ≤ (3^q)^L*y := by
        apply Nat.le_of_mul_le_mul_left (c:=2^a) _ (Nat.pow_pos (by decide))
        calc
          _ = (2^p)^L*2^(a+b) := by rw [Nat.pow_add]; ac_rfl
          _ = (2^p)^(L+1)*2^k := by rw [← hb, Nat.pow_add, Nat.pow_succ]; ac_rfl
          _ ≤ (3^q)^(L+1)*n := hcatch
          _ = (3^q)^L*(3^q*n) := by rw [Nat.pow_succ]; ac_rfl
          _ ≤ (3^q)^L*(2^a*y) := Nat.mul_le_mul_left _ lo
          _ = _ := by ac_rfl
      obtain ⟨i,z,hi',hi'',wz,hz⟩ := ih yp (flt.after w (by omega)) (by omega) hh
      refine ⟨i+1,z,by omega,by omega,?_,hz⟩
      rw [Nat.mul_succ, Nat.add_comm]
      exact w.trans wz

theorem Walk.head {n j y : Nat} (w : Walk n j y) :
    (n=y ∧ j=0) ∨ (∃ i, j=n%2+i ∧ Walk (T n) i y) := by
  induction w with
  | here => exact Or.inl ⟨rfl,rfl⟩
  | @step j y _ ih =>
    cases ih with
    | inl he =>
      obtain ⟨rfl,rfl⟩ := he
      exact Or.inr ⟨0,by omega,Walk.here _⟩
    | inr he =>
      obtain ⟨i,hi,v⟩ := he
      exact Or.inr ⟨i + y%2,by omega,v.step⟩

/-- A finite floor test, decreasing the clock on odd steps and n on even ones. -/
theorem floor_or_low {n : Nat} (hn : 0 < n) (B t : Nat) :
    Floor B n t ∨ (∃ j y : Nat, j ≤ t ∧ Walk n j y ∧ 0 < y ∧ y < B) := by
  by_cases hB : B ≤ n
  · by_cases h : n%2 ≤ t
    · have ht : n%2 = 0 → T n < n := by intro e; simp [T,e]; omega
      have g := floor_or_low (T_pos hn) B (t-n%2)
      cases g with
      | inl f =>
        left
        intro j y hj w
        cases w.head with
        | inl he => exact he.1 ▸ hB
        | inr he =>
          obtain ⟨i,hi,v⟩ := he
          exact f (by omega) v
      | inr g =>
        obtain ⟨i,y,hi,v,hy,hlt⟩ := g
        exact Or.inr ⟨_,y,by omega,(Walk.here n).step.trans v,hy,hlt⟩
    · left
      intro j y hj w
      cases w.head with
      | inl he => exact he.1 ▸ hB
      | inr he => obtain ⟨i,hi,_⟩ := he; omega
  · exact Or.inr ⟨0,n,by omega,Walk.here n,hn,by omega⟩
termination_by (t,n)
decreasing_by
  by_cases hp : n%2 = 0
  · rw [hp,Nat.sub_zero]; exact Prod.Lex.right _ (ht hp)
  · exact Prod.Lex.left _ _ (by omega)

/-- A finite certificate for a uniformly timed section, on paths above B. -/
theorem section_or_low {B D q p L n : Nat} (hB : 0 < B) (hD : 0 < D)
    (hq : 0 < q) (hbud : D*(3*B+1)^q ≤ (D+1)*2^p*B^q)
    (hturn : (2^p)^L*2 ≤ (3^q)^L) (hn : 0 < n) :
    (∃ i y : Nat, 0 < i ∧ i ≤ L ∧ Walk n (q*i) y ∧ Section D y) ∨
      (∃ j y : Nat, j ≤ q*L ∧ Walk n j y ∧ 0 < y ∧ y < B) := by
  rcases floor_or_low hn B (q*L) with f | g
  · left
    apply seek hB hD hq hbud hn f (k:=n.log2+1) Nat.lt_log2_self
    calc
      _ = ((2^p)^L*2)*2^n.log2 := by rw [Nat.pow_succ]; ac_rfl
      _ ≤ (3^q)^L*n := Nat.mul_le_mul hturn (Nat.log2_self_le (by omega))
  · exact Or.inr g

private def hit : Nat → Nat → Bool
  | 0, n => decide (n = 1)
  | j+1, n => decide (n = 1) || hit j (T n)

private def good (j : Nat) : Nat → Bool
  | 0 => true
  | m+1 => good j m && hit j (m+1)

private theorem hit_sound {j n : Nat} (h : hit j n = true) :
    ∃ i, i ≤ j ∧ Walk n i 1 := by
  induction j generalizing n with
  | zero =>
    simp only [hit, decide_eq_true_eq] at h
    exact ⟨0,by omega,h ▸ Walk.here n⟩
  | succ j ih =>
    simp only [hit, Bool.or_eq_true, decide_eq_true_eq] at h
    cases h with
    | inl h => exact ⟨0,by omega,h ▸ Walk.here n⟩
    | inr h =>
      obtain ⟨i,hi,w⟩ := ih h
      exact ⟨0+n%2+i,by omega,(Walk.here n).step.trans w⟩

private theorem good_sound {j m n : Nat} (h : good j m = true)
    (hn : 0 < n) (hnm : n ≤ m) : ∃ i, i ≤ j ∧ Walk n i 1 := by
  induction m with
  | zero => exact False.elim (Nat.not_lt_of_ge hnm hn)
  | succ m ih =>
    simp only [good, Bool.and_eq_true] at h
    by_cases he : n=m+1
    · subst n; exact hit_sound h.2
    · exact ih h.1 (by omega)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem small64 : good 115 2047 = true := by decide +kernel

theorem small_converges {n : Nat} (hn : 0 < n) (hs : n < 2048) :
    ∃ i, i ≤ 115 ∧ Walk n i 1 :=
  good_sound small64 hn (by omega)

/-- Every positive integer reaches an odd point in [2^k,65*2^k/64)
    in at most 739 odd departures. The first alternative uses at most
    52 blocks of exactly 12 odd departures and the other reaches 1. -/
theorem hit64_detail {n : Nat} (hn : 0 < n) :
    (∃ i y : Nat, 0 < i ∧ i ≤ 52 ∧ Walk n (12*i) y ∧ Section 64 y) ∨
    (∃ j : Nat, j ≤ 739 ∧ Walk n j 1) := by
  have h := section_or_low (B:=2048) (D:=64) (q:=12) (p:=19) (L:=52)
    (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel) hn
  cases h with
  | inl h => exact Or.inl h
  | inr h =>
    obtain ⟨j,y,hj,w,hy,hl⟩ := h
    obtain ⟨i,hi,v⟩ := small_converges hy hl
    exact Or.inr ⟨j+i,by omega,w.trans v⟩

theorem hit64 {n : Nat} (hn : 0 < n) :
    ∃ j y : Nat, j ≤ 739 ∧ Walk n j y ∧ Section 64 y := by
  cases hit64_detail hn with
  | inl h =>
    obtain ⟨i,y,_,hi,w,hy⟩ := h
    exact ⟨12*i,y,by omega,w,hy⟩
  | inr h =>
    obtain ⟨j,hj,w⟩ := h
    exact ⟨j,1,hj,w,by decide,0,by decide,by decide⟩

end Direct63
#print axioms Direct63.hit64
