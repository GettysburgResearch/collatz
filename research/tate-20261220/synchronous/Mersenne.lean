import synchronous.Trit

/-! Explicit large winners without any population estimates. -/
open IncomingClock
namespace Synchronous

theorem countBound (n x : ℕ) : Q n x ≤ n := by
  induction n generalizing x with
  | zero => exact Nat.le_refl _
  | succ n hn => rw [Q]; have := hn (T x); omega

theorem remainderBound (m z : ℕ) : 2^m*E m z + 2^m ≤ L m z + 3^m := by
  induction m generalizing z with
  | zero => simp [E,L,Q]
  | succ m ih =>
    have a := ih (T z)
    have b := Nat.pow_le_pow_right (show 0 < 3 by decide) (countBound m (T z))
    have e : 2*L m (T z) ≤ L (m+1) z + 3^m := by
      rcases show z%2 = 0 ∨ z%2 = 1 by omega with h|h
      · obtain ⟨v,rfl⟩ : ∃ v, z = 2*v := ⟨z/2,by omega⟩
        rw [show T (2*v) = v by unfold T; split <;> omega, (evenStep v m).2]
        exact Nat.le_add_right _ _
      · rw [(oddStep h m).2]; omega
    rw [E,pow_succ',pow_succ',Nat.mul_assoc]
    omega

def U (a : ℕ) := 24*a+1
theorem uPos (a : ℕ) : 0 < U a := by unfold U; omega

variable (c : ℕ)

def M (k : ℕ) := 3^k * U c - 1
def X (k : ℕ) := 2^k * U c - 1

theorem mEq (k : ℕ) : M c k + 1 = 3^k*U c := by
  have := uPos c
  have h : 0 < 3^k*U c := by positivity
  unfold M
  omega

theorem xEq (k : ℕ) : X c k + 1 = 2^k*U c := by
  have := uPos c
  have h : 0 < 2^k*U c := by positivity
  unfold X
  omega

theorem mMod (i : ℕ) : 3^(2*i+1)%8 = 3 := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [show 2*(i+1)+1 = 2*i+1+2 by omega,pow_add]
    norm_num
    omega

theorem fuse (i m : ℕ) (hm : 3 ≤ m) :
    E m (M c (2*i+2)) = E m (M c (2*i+1)) ∧
    Q m (M c (2*i+2))+1 = Q m (M c (2*i+1)) := by
  have h : (3^(2*i+1)*U c)%8 = 3 := by
    rw [Nat.mul_mod,mMod, show U c%8 = 1 by unfold U;omega]
  let v := 3^(2*i+1)*U c/8
  have e : M c (2*i+1) = 8*v+2 := by unfold M v; omega
  have f : M c (2*i+2) = 24*v+8 := by
    unfold M v
    rw [pow_succ',Nat.mul_assoc]
    omega
  have a : T (8*v+2) = 4*v+1 := by unfold T; split <;> omega
  have b : T (4*v+1) = 6*v+2 := by unfold T; split <;> omega
  have c : T (24*v+8) = 12*v+4 := by unfold T; split <;> omega
  have d : T (12*v+4) = 6*v+2 := by unfold T; split <;> omega
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (show 2 ≤ m by omega)
  rw [show m = k+1+1 by omega,e,f]
  simp only [E,Q,a,b,c,d]
  exact ⟨True.intro,by omega⟩

def Selected (m k : ℕ) :=
    k ≤ 4*m ∧ E m (M c k) = E m (M c (4*m)) ∧
    k+Q m (M c k) = 4*m+Q m (M c (4*m))

theorem select (m : ℕ) (hm : 3 ≤ m) :
    ∃ k, Selected c m k ∧ k%2 = 1 ∧ 3*m ≤ k ∧ ¬Deletion k m (U c) (M c k) := by
  classical
  have hex : ∃ k, Selected c m k := ⟨4*m,le_rfl,rfl,rfl⟩
  let k := Nat.find hex
  obtain ⟨le,e,q⟩ := show Selected c m k from Nat.find_spec hex
  have nodel : ¬Deletion k m (U c) (M c k) := by
    rintro ⟨i,B,hi,hB,he,hq⟩
    have a := mEq c i
    have b : B = M c i := by omega
    subst B
    have min : k ≤ i := Nat.find_min' hex (show Selected c m i from
      ⟨hi.le.trans le,he.trans e,hq.trans q⟩)
    omega
  have a := countBound m (M c k)
  have hk : 3*m ≤ k := by omega
  refine ⟨k,⟨le,e,q⟩,?_,hk,nodel⟩
  by_contra! he
  obtain ⟨i,hi⟩ : ∃ i, k = 2*i+2 := ⟨k/2-1,by omega⟩
  obtain ⟨f,g⟩ := fuse c i m hm
  apply nodel
  refine ⟨2*i+1,M c (2*i+1),by omega,mEq c _,?_,?_⟩
  · rw [hi,f]
  · rw [hi]
    omega

theorem geometric (m : ℕ) (hm : 3 ≤ m) : 3^(4*m)*(3^m+1) < 4^(4*m) := by
  obtain ⟨n,rfl⟩ := Nat.exists_eq_add_of_le hm
  clear hm
  induction n with
  | zero => decide
  | succ n ih =>
    rw [show 4*(3+(n+1)) = 4*(3+n)+4 by omega, pow_add, pow_add 4, ← Nat.add_assoc,
        pow_succ 3 (3+n)]
    have a : 3^(4*(3+n))*3^4*(3^(3+n)*3+1) ≤ 3^(4*(3+n))*(3^(3+n)+1)*243 := by
      ring_nf
      omega
    exact a.trans_lt ((Nat.mul_lt_mul_of_pos_right ih (by decide : 0 < 243)).trans_le
        (Nat.mul_le_mul_left _ (by decide)))

theorem increase {a b k : ℕ} (h : 3^a*b < 4^a) (hk : a ≤ k) :
    3^k*b < 4^k := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hk
  rw [pow_add,pow_add,Nat.mul_right_comm]
  exact (Nat.mul_lt_mul_of_pos_right h (by positivity)).trans_le
    (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide) _))

theorem tight {m k : ℕ} (hm : 3 ≤ m) (sel : Selected c m k) :
    Narrow k m (M c k) := by
  obtain ⟨le,_,q⟩ := sel
  obtain ⟨a,ha⟩ := Nat.exists_eq_add_of_le (countBound m (M c k))
  have sl : 3^k*(3^a+1) < 4^k := by
    by_cases h : 3 ≤ a
    · exact increase (geometric a h) (by omega)
    · have e := increase (k:=k) (a:=9) (b:=10) (by decide) (by omega)
      have b : 3^a ≤ 9 := show 3^a ≤ 3^2 from Nat.pow_le_pow_right (by decide) (by omega)
      exact (Nat.mul_le_mul_left _ (show 3^a+1 ≤ 10 by omega)).trans_lt e
  have aux : 3^k * (3^m + 3^Q m (M c k)) < 4^k * 3^Q m (M c k) := by
    have b := Nat.mul_lt_mul_of_pos_right sl (show 0 < 3^Q m (M c k) by positivity)
    rw [show 3^m = 3^Q m (M c k)*3^a by rw [← pow_add,← ha]]
    convert b using 1
    ring
  intro W e
  have b := remainderBound m W
  have two : 0 < 2^m := by positivity
  rw [e] at b
  have ct := Nat.mul_le_mul_left (3^k)
    (show 2^m*E m (M c k)+3^Q m (M c k) ≤ L m W + (3^m+3^Q m (M c k)) by omega)
  rw [Nat.mul_add (3^k) (L m W)] at ct
  exact ct.trans_lt (Nat.add_lt_add_left aux _)

theorem expFloor {m k : ℕ} (hm : 0 < m) (hk : 3*m ≤ k) :
    3^m*2^k < 3^k := by
  obtain ⟨a,ha⟩ := Nat.exists_eq_add_of_le hk
  have b : (3*2^3)^m < (3^3)^m := Nat.pow_lt_pow_left (by decide) hm.ne'
  rw [mul_pow,← pow_mul,← pow_mul] at b
  rw [ha,pow_add,pow_add,← Nat.mul_assoc]
  exact (Nat.mul_lt_mul_of_pos_right b (by positivity)).trans_le
    (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide) _))

theorem early {m k : ℕ} (hm : 0 < m) (hk : 3*m ≤ k) :
    ∀ j ≤ m, ∀ z, E j z = E m (M c k) → X c k < z := by
  intro j hj z e
  have a := linear m (M c k)
  have lo : M c k ≤ 2^m*E m (M c k) :=
    (Nat.le_mul_of_pos_left _ (by positivity)).trans a
  have high : 2^j*E j z < 3^j*(z+1) := by
    have b := remainderBound j z
    have c : 0 < 2^j := by positivity
    have d : L j z ≤ 3^j*z := Nat.mul_le_mul_right _
      (Nat.pow_le_pow_right (by decide) (countBound j z))
    rw [Nat.mul_add]
    omega
  rw [e] at high
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hj
  have up : 2^m*E m (M c k) < 3^m*(z+1) := by
    rw [show 2^m = 2^d*2^j by rw [← pow_add, Nat.add_comm,← hd],
        show 3^m = 3^d*3^j by rw [← pow_add, Nat.add_comm,← hd],
        Nat.mul_assoc,Nat.mul_assoc]
    exact (Nat.mul_lt_mul_of_pos_left high (by positivity)).trans_le
        (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by decide) _))
  by_contra! hz
  have d' := Nat.mul_lt_mul_of_pos_right (expFloor hm hk) (uPos c)
  rw [Nat.mul_assoc] at d'
  have l := (Nat.mul_le_mul_left (3^m) (show z+1 ≤ 2^k*U c by have := xEq c k;omega)).trans_lt d'
  have := mEq c k
  omega

theorem modX {k : ℕ} (odd : k%2 = 1) : X c k%2 = 1 ∧ X c k%3 = 1 := by
  obtain ⟨i,hi⟩ : ∃ i, k = 2*i+1 := ⟨k/2,by omega⟩
  have a : 2^(2*i+1)%3 = 2 := by
    clear hi odd
    induction i with
    | zero => rfl
    | succ i ih =>
      have t := ih
      rw [show 2*(i+1)+1 = (2*i+1)+2 by omega,pow_add]
      norm_num
      omega
  have b := xEq c k
  rw [← hi] at a
  have d : 2^k%2 = 0 := by rw [hi,pow_succ];omega
  have f : (2^k*U c)%3 = 2 := by
    rw [Nat.mul_mod,a,show U c%3 = 1 by unfold U; omega]
  have g : (2^k*U c)%2 = 0 := by rw [Nat.mul_mod,d];simp
  omega

theorem strictGrowth {m k : ℕ} (hm : 0 < m) (hk : 3*m ≤ k)
    (i : ℕ) (hi : 0 < i) (le : i ≤ k+m) : X c k < E i (X c k) := by
  by_cases a : i ≤ k
  · obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le a
    have init : X c k+1 = 2^i*(2^d*U c) := by rw [xEq,← Nat.mul_assoc,← pow_add,← hd]
    have h := (initialRun init).1
    have g := Nat.mul_lt_mul_of_pos_right (Nat.pow_lt_pow_left
      (by decide : 2 < 3) hi.ne') (show 0 < 2^d*U c by have := uPos c; positivity)
    omega
  · obtain ⟨l,hl⟩ := Nat.exists_eq_add_of_le le
    apply early c hm hk l (by omega)
    have b := (joined (xEq c k) (mEq c k) m).1
    rw [hl,(splitClock i l _).1] at b
    exact b

theorem largeInput {k : ℕ} (h : 2 ≤ k) : 2 < X c k := by
  have a : 4 ≤ 2^k := show 2^2 ≤ 2^k from Nat.pow_le_pow_right (by decide) h
  have := xEq c k
  have b := Nat.le_mul_of_pos_right (2^k) (uPos c)
  omega

#print axioms tight
#print axioms select
end Synchronous
