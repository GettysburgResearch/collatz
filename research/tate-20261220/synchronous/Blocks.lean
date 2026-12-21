import synchronous.Mersenne

/-! Simultaneous raw winners past the binary horizon, without analytic inputs. -/
open IncomingClock
namespace Synchronous

def Block (n y : ℕ) :=
  ∃ b z : ℕ, 2 ≤ b ∧ b ≤ 4 ∧ y < z ∧ z%2 = 1 ∧ 3*z+1 = 2^b*y ∧
    Wins (n+b) z ∧ ∀ i < b, Wins (n+i) (2^i*y)

def AtMost (n u d : ℕ) :=
  ∀ w, w%3 ≠ 0 → E n w = E n u → Q n w ≤ Q n u + d

theorem nextBound {n u d : ℕ} (h : AtMost n u d) : AtMost (n+1) (2*u) (d+1) := by
  intro w hw e
  rw [(evenStep u n).1,E] at e
  have b := h (T w) (unitOut 1 w hw) e
  rw [evenQ,Q]
  omega

theorem noSkip {n u z : ℕ} (p : Wins n u) (hz : z%3 ≠ 0)
    (e : E n (T z) = E n u) (l : L (n+1) z < 2*L n u)
    (b : Q n (T z) ≤ Q n u + 2)
    (one : (2*u)%9 ≠ 1) (two : Q n (T z) = Q n u + 2 → (2*u)%9 = 4) :
    3*z+1 = 2*u := by
  have ht : T z%3 ≠ 0 := unitOut 1 z hz
  have a := p.2 _ ht e
  rcases le_or_gt (Q n (T z)) (Q n u) with h|h
  · exact limited p hz e l (by omega) (by intro;omega)
  have ho : z%2 = 1 := by
    by_contra! hh
    obtain ⟨v,rfl⟩ : ∃ v, z = 2*v := ⟨z/2,by omega⟩
    rw [show T (2*v) = v by unfold T; split <;> omega] at a
    rw [(evenStep v n).2] at l
    omega
  have dd := (oddStep ho n).2
  rw [(oddStep ho n).1] at l dd
  unfold L at l
  rw [Nat.mul_left_comm 2] at l
  have upper : 3^(Q n u)*(2*u) ≤ 3^Q n (T z)*(3*z+1) := by
    rw [Nat.mul_left_comm _ 2,Nat.mul_add,Nat.mul_one,← dd]
    exact Nat.mul_le_mul_left 2 a
  have hu := p.1
  rcases show Q n (T z) = Q n u+1 ∨ Q n (T z) = Q n u+2 by omega with q|q
  · rw [q,pow_succ,Nat.mul_assoc] at l upper
    have lo := Nat.lt_of_mul_lt_mul_left l
    have hi := Nat.le_of_mul_le_mul_left upper (by positivity)
    rcases show 2*u = 9*z+1 ∨ 2*u = 9*z+3 by omega with hh|hh
    · exact (one (by rw [hh]; omega)).elim
    · have e3 : 2*u%3 = 0 := by rw [hh]; omega
      omega
  · have v := two q
    rw [q,pow_add,Nat.mul_assoc] at l upper
    have lo := Nat.lt_of_mul_lt_mul_left l
    have hi := Nat.le_of_mul_le_mul_left upper (by positivity)
    norm_num at lo hi
    omega

theorem firstTwo {y n : ℕ} (trit : y%3 = 1) (c : AllCapped n y)
    (s : Close n y) (ho : y%2 = 1) (diff : E n (y+1) ≠ E n y) :
    Wins n y ∧ Wins (n+1) (2*y) ∧ MaxCount (n+1) (2*y) := by
  have h : MaxCount n y := fun _ _ e => maxAll c s ho diff e
  have p : Wins n y := ⟨by omega,fun w u e => c w e (h w u e)⟩
  have bad : ¬Direct y := by unfold Direct;omega
  refine ⟨p,evenWin p bad h,?_⟩
  intro w hw e
  rw [(evenStep y n).1,E] at e
  rw [evenQ,Q]
  have hu : T w%3 ≠ 0 := unitOut 1 w hw
  have a := h (T w) hu e
  by_contra! l
  have hq : Q n (T w) = Q n y := by omega
  have hh : w%2 = 1 := by omega
  have z := c _ e hq.le
  unfold L at z
  rw [hq] at z
  have lo := Nat.le_of_mul_le_mul_left z (by positivity)
  have f := linear n (T w)
  rw [hq,e] at f
  have hi := Nat.lt_of_mul_lt_mul_left (f.trans_lt s)
  have ne : T w ≠ y+1 := by intro b;rw [b] at e; exact diff e
  exact bad ((directIff _).mpr ⟨w,hw,by
    have v : T w = y := by omega
    unfold T at v
    split at v <;> omega⟩)

theorem finiteBlock {y n : ℕ} (hy : 2 < y) (trit : y%3 = 1) (c : AllCapped n y)
    (s : Close n y) (ho : y%2 = 1) (diff : E n (y+1) ≠ E n y) :
    Block n y := by
  obtain ⟨p,p2,b2⟩ := firstTwo trit c s ho diff
  by_cases d : Direct (2*y)
  · obtain ⟨z,hz,e⟩ := (directIff _).mp d
    have pz := directWin p2 (fun w hw eq => (b2 w hw eq).trans (by omega)) hz e
    refine ⟨2,z,by decide,by decide,by omega,by omega,by norm_num;omega,pz,?_⟩
    intro i hi
    rcases show i = 0 ∨ i = 1 by omega with rfl|rfl
    · simpa using p
    · simpa using p2
  unfold Direct at d
  have v : y%9 = 7 := by
    rcases show y%9 = 1 ∨ y%9 = 4 ∨ y%9 = 7 by omega with a|a|a <;> omega
  have p4 : Wins (n+2) (4*y) := by
    rw [show 4*y = 2*(2*y) by omega]
    exact evenWin p2 d b2
  have b4 := nextBound (show AtMost (n+1) (2*y) 0 from b2)
  rw [show 2*(2*y) = 4*y by omega] at b4
  have p8 : Wins (n+3) (8*y) := by
    have u := p.1
    refine ⟨by omega,?_⟩
    intro z hz e
    rw [show 8*y = 2*(4*y) by omega,(evenStep _ (n+2)).1,E] at e
    rw [show 8*y = 2*(4*y) by omega,(evenStep _ (n+2)).2]
    by_contra! l
    have b : Q (n+2) (T z) ≤ Q (n+2) (4*y)+1 := b4 (T z) (unitOut 1 _ hz) e
    have a := noSkip p4 hz e l (by omega) (by omega) (by intro;omega)
    omega
  have b8 := nextBound b4
  rw [show 2*(4*y) = 8*y by omega] at b8
  obtain ⟨z,hz,e⟩ := (directIff (8*y)).mp (by unfold Direct; omega)
  have pz : Wins (n+4) z := by
    have t : T z = 8*y := by unfold T; split <;> omega
    have h := (oddStep (z:=z) (by omega) (n+3)).2
    rw [t] at h
    change 2*L (n+3) (8*y) = L (n+4) z + 3^Q (n+3) (8*y) at h
    have pos : 0 < 3^Q (n+3) (8*y) := by positivity
    refine ⟨hz,?_⟩
    intro w hw he
    change E (n+3) (T w) = E (n+3) (T z) at he
    rw [t] at he
    by_contra! l
    have b := b8 (T w) (unitOut 1 _ hw) he
    have lt : L (n+4) w < 2*L (n+3) (8*y) := by omega
    have a := noSkip p8 hw he lt b (by omega) (by intro;omega)
    have : z = w := by omega
    subst z
    omega
  refine ⟨4,z,by decide,by decide,by omega,by omega,by norm_num;omega,pz,?_⟩
  intro i hi
  rcases show i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 by omega with rfl|rfl|rfl|rfl
  · simpa using p
  · simpa using p2
  · norm_num; exact p4
  · norm_num; exact p8

theorem longBlocks (c m : ℕ) (hm : 3 ≤ m) :
    ∃ k, 3*m ≤ k ∧ k ≤ 4*m ∧ k%2 = 1 ∧
      (∀ i, 0 < i → i ≤ k+m → X c k < E i (X c k)) ∧
      (∀ j ≤ k+m, ∀ z, E j z = E (k+m) (X c k) → X c k ≤ z) ∧
      Block (k+m) (X c k) := by
  obtain ⟨k,sel,hk,lb,nd⟩ := select c m hm
  have p := tight c hm sel
  have cap := (cappedIff (xEq c k) (mEq c k) p).mpr nd
  have cl := closed (xEq c k) (mEq c k) p
  obtain ⟨odd,trit⟩ := modX c hk
  have h := early c (m:=m) (by omega) lb
  have e := (joined (xEq c k) (mEq c k) m).1
  have f : FloorAt k m (X c k) := fun z he => h m le_rfl z (he.trans e)
  have diff : E (k+m) (X c k+1) ≠ E (k+m) (X c k) := by
    simpa using floorPad (xEq c k) f (k:=1)
      (show 1 < 2^k from Nat.one_lt_two_pow (by omega)) (uPos c)
  exact ⟨k,lb,sel.1,hk,strictGrowth c (by omega) lb,
    byDeadline (by omega) (uPos c) (xEq c k) odd f cap cl
      (fun j hj z he => (h j hj.le z (he.trans e)).le),
    finiteBlock (largeInput c (by omega)) trit cap cl odd diff⟩

theorem recover {c d i j : ℕ} (e : X c i = X d j) : c = d := by
  have h : 2^i*U c = 2^j*U d := by rw [← xEq,← xEq,e]
  have a (p q k l : ℕ) (hl : k ≤ l) (eq : 2^k*U p = 2^l*U q) : p = q := by
    obtain ⟨r,rfl⟩ := Nat.exists_eq_add_of_le hl
    rw [pow_add,Nat.mul_assoc] at eq
    have b := Nat.eq_of_mul_eq_mul_left (by positivity) eq
    unfold U at b
    cases r with
    | zero => rw [pow_zero,one_mul] at b; omega
    | succ r => rw [pow_succ',Nat.mul_assoc] at b; omega
  rcases le_total i j with lt|gt
  · exact a _ _ _ _ lt h
  · exact (a _ _ _ _ gt h.symm).symm

theorem manyBlocks (a : ℕ) (ha : 2 ≤ a) :
    ∃ f : ℕ → ℕ, Function.Injective f ∧
    ∀ c, 24*c+1 < 2^a → f c < 2^(9*a) ∧
      ∃ n t, f c < 2^n ∧ 10*n ≤ 9*t ∧
        (∀ i, 0 < i → i ≤ t → f c < E i (f c)) ∧
        (∀ j ≤ t, ∀ z, E j z = E t (f c) → f c ≤ z) ∧ Block t (f c) := by
  choose k hk using (fun c => longBlocks c (2*a) (by omega))
  refine ⟨fun c => X c (k c),fun _ _ h => recover h,?_⟩
  intro c hu
  obtain ⟨h1,h2,_,g,b,p⟩ := hk c
  have l : X c (k c) < 2^(k c+a) := by
    rw [pow_add]
    exact (show X c (k c) < 2^(k c)*U c by have := xEq c (k c); omega).trans_le
      (Nat.mul_le_mul_left _ hu.le)
  exact ⟨l.trans_le (Nat.pow_le_pow_right (by decide) (by omega)),k c+a,k c+2*a,
    l, by omega,g,b,p⟩

#print axioms longBlocks
#print axioms manyBlocks
end Synchronous
