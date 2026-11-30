import Std

namespace SignedLanding

/-- A true raw path from the signed rational -a / 3^k to zero in d ticks.
The constructors prepend the indicated inverse branch. -/
inductive Negative : Nat → Nat → Nat → Prop where
  | zero : Negative 0 0 0
  | even {k a d} : Negative k a d → Negative k (2*a) (d+1)
  | odd {k a d} : Negative k a d → Negative (k+1) (2*a+3^k) (d+1)

/-- Positive odd-to-odd inverse blocks from a reduced a / 3^k to n in
s raw ticks. Each proper odd predecessor has denominator divisible by three. -/
inductive Positive (n : Nat) : Nat → Nat → Nat → Prop where
  | terminal : n % 2 = 1 → Positive n 0 n 0
  | back {k a s e b} : Positive n k a s → 0 < e → b % 2 = 1 →
      b % 3 ≠ 0 → b + 3^k = 2^e * a → Positive n (k+1) b (s+e)

private theorem two_pow_even {e : Nat} (he : 0 < e) : 2^e % 2 = 0 := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : e ≠ 0)
  rw [Nat.pow_succ]
  omega

private theorem two_pow_unit (e : Nat) : 2^e % 3 ≠ 0 := by
  induction e with
  | zero => decide
  | succ j ih =>
    rw [Nat.pow_succ, Nat.mul_mod]
    omega

private theorem single (d : Nat) : Negative 1 (2^d) (d+1) := by
  induction d with
  | zero => exact Negative.odd Negative.zero
  | succ d ih =>
    rw [Nat.pow_succ, Nat.mul_comm]
    exact Negative.even ih

theorem appendSigned {k a len} (p : Negative k a len) (d : Nat) (hd : len ≤ d) :
    Negative (k+1) (3*a+2^d) (d+1) := by
  induction p generalizing d with
  | zero => simpa using single d
  | @even k a len h ih =>
    obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : d ≠ 0)
    have q := Negative.even (ih j (by omega))
    rw [Nat.pow_succ]
    rw [show 3*(2*a)+2^j*2 = 2*(3*a+2^j) by omega]
    exact q
  | @odd k a len h ih =>
    obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : d ≠ 0)
    have q := Negative.odd (ih j (by omega))
    rw [Nat.pow_succ]
    rw [show 3*(2*a+3^k)+2^j*2 = 2*(3*a+2^j)+3^(k+1) by rw [Nat.pow_succ]; omega]
    exact q

/-- Append an actual positive odd block while increasing the denominator
of every earlier state by one power of three. -/
theorem insertPositive {u n k a s} (p : Positive u k a s)
    (e m : Nat) (he : 0 < e) (hn : n % 2 = 1)
    (hstep : 2^e*n = 3*u+1+2^(e+m)) :
    Positive n (k+1) (3*a+2^(s+e+m)) (s+e) := by
  induction p with
  | terminal hu =>
    simp only [Nat.zero_add]
    have p : Positive n 1 (3*u+2^(e+m)) (0+e) := by
      apply Positive.back (Positive.terminal hn) he
      · have := two_pow_even (e := e+m) (by omega)
        omega
      · have := two_pow_unit (e+m)
        omega
      · omega
    simpa using p
  | @back k a s j b old hj hb h3 hold ih =>
    have pwr : 2^(s+j+e+m) = 2^j * 2^(s+e+m) := by
      rw [← Nat.pow_add]
      congr 1
      omega
    have q : Positive n ((k+1)+1) (3*b+2^(s+j+e+m)) ((s+e)+j) := by
      apply Positive.back ih hj
      · have := two_pow_even (e := s+j+e+m) (by omega)
        omega
      · have := two_pow_unit (s+j+e+m)
        omega
      · rw [pwr, Nat.pow_succ]
        calc
          _ = 3 * (b + 3^k) + 2^j * 2^(s+e+m) := by grind
          _ = _ := by rw [hold]; grind
    simpa only [Nat.add_right_comm s e j] using q

structure Certificate (n : Nat) where
  grade : Nat
  numerator : Nat
  signedTime : Nat
  positiveTime : Nat
  signed : Negative grade numerator signedTime
  positive : Positive n (grade+1) numerator positiveTime
  deadline : signedTime ≤ positiveTime + n.log2 + 1

private def initial : Certificate 1 where
  grade := 1
  numerator := 1
  signedTime := 1
  positiveTime := 3
  signed := Negative.odd Negative.zero
  positive := Positive.back (e := 2) (Positive.back (b := 1) (e := 1)
    (Positive.terminal (by decide)) (by decide) (by decide) (by decide) (by decide))
    (by decide) (by decide) (by decide) (by decide)
  deadline := by decide

private theorem choosePower (n : Nat) (hn : n % 2 = 1) (hbig : 1 < n) :
    ∃ m, 0 < m ∧ m ≤ n.log2 ∧ 2^m < n ∧ n < 4*2^m ∧ (n-2^m) % 3 ≠ 0 := by
  have h0 : n ≠ 0 := by omega
  have hpos : 0 < n.log2 := by
    exact (Nat.le_log2 h0).2 (by omega)
  have lo := Nat.log2_self_le h0
  have hi := (Nat.log2_lt h0).1 (Nat.lt_succ_self n.log2)
  rw [Nat.pow_succ] at hi
  have even := two_pow_even hpos
  by_cases h : (n-2^n.log2) % 3 ≠ 0
  · exact ⟨n.log2,hpos,Nat.le_refl _,by omega,by omega,h⟩
  · obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n.log2 ≠ 0)
    rw [hm, Nat.pow_succ] at lo hi h
    have unit := two_pow_unit m
    have pos : 0 < m := by
      cases m with
      | zero => simp at lo hi h; omega
      | succ m => omega
    refine ⟨m,pos,by omega,by omega,by omega,?_⟩
    omega

private theorem predecessor (n : Nat) (hn : n % 2 = 1) (hbig : 1 < n) :
    ∃ u e m, u % 2 = 1 ∧ u < n ∧ 0 < e ∧ m ≤ n.log2 ∧
      u.log2+1 ≤ e+m ∧ 2^e*n = 3*u+1+2^(e+m) := by
  obtain ⟨m,hm,hlog,hp,hn4,hunit⟩ := choosePower n hn hbig
  let q := n-2^m
  have qeq : q+2^m = n := by dsimp [q]; omega
  have qey : q % 2 = 1 := by have := two_pow_even hm; omega
  have qpos : 0 < q := by omega
  have qsmall : q < 3*2^m := by omega
  have qunit : q % 3 ≠ 0 := hunit
  by_cases h : q % 3 = 2
  · let u := (2*q-1)/3
    have heq : 3*u+1 = 2*q := by dsimp [u]; omega
    have ho : u % 2 = 1 := by omega
    have hsize : u < 2^(1+m) := by rw [Nat.pow_add]; simp; omega
    refine ⟨u,1,m,ho,by omega,by decide,hlog, (Nat.log2_lt (by omega)).2 hsize,?_⟩
    rw [Nat.pow_add]
    simp
    omega
  · let u := (4*q-1)/3
    have heq : 3*u+1 = 4*q := by dsimp [u]; omega
    have ho : u % 2 = 1 := by omega
    have hu : u < n := by omega
    have hsize : u < 2^(2+m) := by rw [Nat.pow_add]; simp; omega
    refine ⟨u,2,m,ho,hu,by decide,hlog,(Nat.log2_lt (by omega)).2 hsize,?_⟩
    rw [Nat.pow_add]
    simp
    omega

/-- Every positive odd integer has a pair of simultaneous true rational
itineraries: -a/3^k reaches zero and a/3^(k+1) first reaches an odd
ordinary integer at exactly the requested n. -/
theorem everyOdd (n : Nat) (hn : n % 2 = 1) : Nonempty (Certificate n) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n = 1
    · subst n
      exact ⟨initial⟩
    · obtain ⟨u,e,m,hu,hlt,he,hm,hroom,hstep⟩ := predecessor n hn (by omega)
      obtain ⟨c⟩ := ih u hlt hu
      refine ⟨{
        grade := c.grade+1
        numerator := 3*c.numerator+2^(c.positiveTime+e+m)
        signedTime := c.positiveTime+e+m+1
        positiveTime := c.positiveTime+e
        signed := appendSigned c.signed _ (by have := c.deadline; omega)
        positive := insertPositive c.positive e m he hn hstep
        deadline := by omega
      }⟩

abbrev State := Nat × Nat

/-- A state (k,a) represents a/3^k. The constructor guards ensure that
a numerator at a positive exponent is prime to three. -/
def posStep : State → State
  | (k,a) =>
    if a % 2 = 0 then (k,a/2) else
    match k with
    | 0 => (0,(3*a+1)/2)
    | j+1 => (j,(a+3^j)/2)

/-- Signed state (k,a) represents -a/3^k. A crossing to the positive
side is explicitly rejected. -/
def negStep : State → Option State
  | (k,a) =>
    if a % 2 = 0 then some (k,a/2) else
    match k with
    | 0 => some (0,(3*a-1)/2)
    | j+1 => if 3^j ≤ a then some (j,(a-3^j)/2) else none

def negRun : Nat → State → Option State
  | 0, x => some x
  | d+1, x => (negStep x).bind (negRun d)

/-- Every strictly earlier raw state is either nonintegral or even. -/
def firstOddAt (n : Nat) : Nat → State → Prop
  | 0, x => x = (0,n) ∧ n % 2 = 1
  | s+1, x => ((0 < x.1 ∧ x.2 % 3 ≠ 0) ∨ x.2 % 2 = 0) ∧ firstOddAt n s (posStep x)

private theorem three_odd (k : Nat) : 3^k % 2 = 1 := by
  induction k with
  | zero => decide
  | succ k ih => rw [Nat.pow_succ, Nat.mul_mod]; omega

private theorem signedReplay {k a d} (p : Negative k a d) :
    negRun d (k,a) = some (0,0) := by
  induction p with
  | zero => rfl
  | @even k a d p ih =>
    have hh : 2*a % 2 = 0 := by omega
    have hd : 2*a / 2 = a := by omega
    simpa [negRun,negStep,hh,hd] using ih
  | @odd k a d p ih =>
    have hp := three_odd k
    have hh : (2*a+3^k) % 2 ≠ 0 := by omega
    have hb : 3^k ≤ 2*a+3^k := by omega
    have hd : (2*a+3^k-3^k)/2 = a := by omega
    simpa [negRun,negStep,hh,hb,hd,hp] using ih

private theorem evenPadding {n k a s} (p : firstOddAt n s (k,a)) (j : Nat) :
    firstOddAt n (j+s) (k,2^j*a) := by
  induction j with
  | zero => simpa using p
  | succ j ih =>
    rw [Nat.succ_add, firstOddAt]
    have hmul : 2^(j+1)*a = 2*(2^j*a) := by rw [Nat.pow_succ']; grind
    rw [hmul]
    have hh : 2*(2^j*a) % 2 = 0 := by omega
    have hd : 2*(2^j*a)/2 = 2^j*a := by omega
    exact ⟨Or.inr hh, by simpa [posStep,hh,hd] using ih⟩

private theorem positiveReplay {n k a s} (p : Positive n k a s) :
    firstOddAt n s (k,a) := by
  induction p with
  | terminal hn => exact ⟨rfl,hn⟩
  | @back k a s e b old he hb hunit heq ih =>
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : e ≠ 0)
    have halved : (b+3^k)/2 = 2^j*a := by
      rw [heq, Nat.pow_succ']
      grind
    rw [Nat.add_succ,firstOddAt]
    refine ⟨Or.inl ⟨by simp,hunit⟩,?_⟩
    simpa [posStep,hb,halved,Nat.add_comm j s] using evenPadding ih j

private theorem positiveUnit {n k a s} (p : Positive n (k+1) a s) :
    a % 2 = 1 ∧ a % 3 ≠ 0 := by
  cases p with
  | back prior he ho hu h => exact ⟨ho,hu⟩

/-- The path-existence theorem stated directly with deterministic
shortcut evaluation and a first-odd-ordinary stopping condition. -/
theorem everyOddRaw (n : Nat) (hn : n % 2 = 1) :
    ∃ k a d s, a % 2 = 1 ∧ a % 3 ≠ 0 ∧ negRun d (k,a) = some (0,0) ∧
      firstOddAt n s (k+1,a) ∧ d ≤ s+n.log2+1 := by
  obtain ⟨c⟩ := everyOdd n hn
  exact ⟨c.grade,c.numerator,c.signedTime,c.positiveTime,
    (positiveUnit c.positive).1,(positiveUnit c.positive).2,
    signedReplay c.signed,positiveReplay c.positive,c.deadline⟩

def posRun : Nat → State → State
  | 0, x => x
  | s+1, x => posRun s (posStep x)

def ReachesOne (x : State) : Prop := ∃ s, posRun s x = (0,1)

private theorem reachesStep (x : State) : ReachesOne x ↔ ReachesOne (posStep x) := by
  constructor
  · rintro ⟨s,h⟩
    cases s with
    | zero =>
      have hx : x = (0,1) := h
      subst x
      exact ⟨1,rfl⟩
    | succ s => exact ⟨s,h⟩
  · rintro ⟨s,h⟩
    exact ⟨s+1,h⟩

private theorem reachesRun (x : State) (s : Nat) :
    ReachesOne x ↔ ReachesOne (posRun s x) := by
  induction s generalizing x with
  | zero => rfl
  | succ s ih => exact (reachesStep x).trans (ih (posStep x))

private theorem oddEndpoint {n s x} (h : firstOddAt n s x) :
    posRun s x = (0,n) := by
  induction s generalizing x with
  | zero => exact h.1
  | succ s ih => exact ih h.2

/-- Positive power-of-three denominators clear in finite true raw time. -/
theorem clearPositive (k a : Nat) (ha : 0 < a) :
    ∃ s n, 0 < n ∧ posRun s (k,a) = (0,n) := by
  induction k generalizing a with
  | zero => exact ⟨0,a,ha,rfl⟩
  | succ k ih =>
    induction a using Nat.strongRecOn with
    | ind a lower =>
      by_cases he : a%2=0
      · have hp : 0 < a/2 := by omega
        obtain ⟨s,n,hn,h⟩ := lower (a/2) (by omega) hp
        exact ⟨s+1,n,hn,by simpa [posRun,posStep,he] using h⟩
      · have hp : 0 < 3^k := Nat.pow_pos (by decide)
        obtain ⟨s,n,hn,h⟩ := ih ((a+3^k)/2) (by omega)
        exact ⟨s+1,n,hn,by simpa [posRun,posStep,he] using h⟩

/-- Equivalence with convergence of fixed-multiplier signed-zero products.
All starting and ending coordinates in the statement are exact integers. -/
theorem collatzIffSignedProducts :
    (∀ n, 0 < n → ReachesOne (0,n)) ↔
    (∀ k a, a % 2 = 1 → a % 3 ≠ 0 →
      (∃ d, negRun d (k,a) = some (0,0)) → ReachesOne (k+1,a)) := by
  constructor
  · intro all k a ha _ _
    obtain ⟨s,n,hn,h⟩ := clearPositive (k+1) a (by omega)
    apply (reachesRun _ s).2
    rw [h]
    exact all n hn
  · intro products n
    induction n using Nat.strongRecOn with
    | ind n lower =>
      intro hn
      by_cases hodd : n%2=1
      · obtain ⟨k,a,d,s,ha,hunit,hs,hp,_⟩ := everyOddRaw n hodd
        have h := (reachesRun _ s).1 (products k a ha hunit ⟨d,hs⟩)
        rwa [oddEndpoint hp] at h
      · have heven : n%2=0 := by omega
        apply (reachesStep _).2
        simpa [posStep,heven] using lower (n/2) (by omega) (by omega)

#print axioms everyOdd
#print axioms clearPositive
#print axioms collatzIffSignedProducts
#print axioms everyOddRaw

end SignedLanding
