import Pair

/-! Integer numerators model the shortcut at denominators 3^p.
Only denotation by a numerator and a denominator exponent is used. -/
namespace TernaryLanding
open AffinePair

abbrev State := Int × Nat

def tick (s : State) : State :=
  if s.2 = 0 then (step s.1,0) else
    ((s.1 + (bit s.1 : Int)*3^(s.2-1))/2, s.2-bit s.1)

def orbit (s : State) : Nat → State
  | 0 => s
  | n+1 => orbit (tick s) n

def trace (s : State) : Nat → List Nat
  | 0 => []
  | n+1 => bit s.1 :: trace (tick s) n

def Hits (s : State) (n : Int) : Prop := s.1 = 3^s.2*n

def First (s : State) (t : Nat) (n : Int) : Prop :=
  Hits (orbit s t) n ∧ ∀ i < t, ¬ Hits (orbit s i) n

def weight : List Bool → Nat
  | [] => 0
  | b::w => weight w + b.toNat

def carry : List Bool → Int
  | [] => 0
  | b::w => 2*carry w + (b.toNat:Int)*3^weight w

theorem first_cons {s : State} {t : Nat} {n : Int}
    (h : ¬Hits s n) (ht : First (tick s) t n) : First s (t+1) n := by
  refine ⟨ht.1,?_⟩
  rintro (_|i) hi
  · exact h
  · exact ht.2 i (by omega)

theorem unit_no_hit {x n : Int} {p : Nat} (hp : 0 < p) (hx : x%3≠0) : ¬ Hits (x,p) n := by
  cases p with
  | zero => omega
  | succ p =>
    change x ≠ (3:Int)^(p+1)*n
    rw [Int.pow_succ, Int.mul_right_comm]
    omega

theorem even_tick (x : Int) (p : Nat) : bit (2*x) = 0 ∧ tick (2*x,p) = (x,p) := by
  have hb : bit (2*x) = 0 := by unfold bit; omega
  refine ⟨hb,?_⟩
  cases p <;> simp [tick,step,hb] <;> omega

theorem odd_tick (x : Int) (p : Nat) :
    bit (2*x-(3:Int)^p) = 1 ∧ tick (2*x-(3:Int)^p,p+1) = (x,p) := by
  have hb : bit (2*x-(3:Int)^p) = 1 := by unfold bit; have := triple_odd p; omega
  exact ⟨hb,by simp [tick,hb]⟩

theorem carry_zero {w : List Bool} (h : weight w = 0) : carry w = 0 := by
  induction w with
  | nil => rfl
  | cons b w ih => cases b <;> simp [weight] at h <;> simp [carry,ih h]

theorem inv_word (w : List Bool) (n x : Int) (eq : x + carry w = 2^w.length*n) :
    orbit (x,weight w) w.length = (n,0) ∧ trace (x,weight w) w.length = w.map Bool.toNat := by
  induction w generalizing x with
  | nil => simp [carry] at eq; subst x; exact ⟨rfl,rfl⟩
  | cons b w ih =>
    let y := 2^w.length*n - carry w
    have hy := ih y (by unfold y; omega)
    rw [carry,List.length_cons,Int.pow_succ,Int.mul_right_comm _ 2] at eq
    cases b with
    | false =>
      simp only [Bool.toNat_false,Int.natCast_zero,Int.zero_mul] at eq
      have hx : x=2*y := by unfold y; omega
      rw [hx,weight]
      simpa [orbit,trace,(even_tick y (weight w)).2,(even_tick y (weight w)).1] using hy
    | true =>
      simp only [Bool.toNat_true,Int.natCast_one,Int.one_mul] at eq
      have hx : x=2*y-(3:Int)^weight w := by unfold y; omega
      rw [hx,weight]
      simpa [orbit,trace,(odd_tick y (weight w)).2,(odd_tick y (weight w)).1] using hy

theorem inv_first (w : List Bool) (n x : Int) (hn : 0 < n)
    (eq : x + carry w = 2^w.length*n) (hu : 0 < weight w → x%3 ≠ 0) :
    First (x,weight w) w.length n := by
  induction w generalizing x with
  | nil =>
    simp [carry] at eq
    subst x
    exact ⟨by simp [Hits,orbit,weight],by simp⟩
  | cons b w ih =>
    let y := 2^w.length*n - carry w
    have h1 : y+carry w=2^w.length*n := by unfold y;omega
    rw [carry,List.length_cons,Int.pow_succ,Int.mul_right_comm _ 2] at eq
    rw [weight] at hu
    rw [List.length_cons,weight]
    cases b with
    | false =>
      simp only [Bool.toNat_false,Int.natCast_zero,Int.zero_mul] at eq
      simp only [Bool.toNat_false,Nat.add_zero] at hu ⊢
      have hx : x=2*y := by unfold y; omega
      apply first_cons
      · by_cases hp : 0 < weight w
        · exact unit_no_hit hp (hu hp)
        · have hz : weight w = 0 := by omega
          rw [carry_zero hz,Int.add_zero] at h1
          have hl : n ≤ 2^w.length*n := by
            have hp' : 1 ≤ (2:Int)^w.length := by exact Int.pow_pos (by decide)
            simpa using Int.mul_le_mul_of_nonneg_right hp' (by omega : 0 ≤ n)
          simp only [Hits,hz,Int.pow_zero,Int.one_mul]; omega
      · rw [hx,(even_tick y _).2]
        exact ih y h1 (by intro hp; have := hu hp; omega)
    | true =>
      simp only [Bool.toNat_true,Int.natCast_one,Int.one_mul] at eq
      simp only [Bool.toNat_true] at hu ⊢
      have hx : x=2*y-(3:Int)^weight w := by unfold y;omega
      apply first_cons
      · exact unit_no_hit (by omega) (hu (by omega))
      · rw [hx,(odd_tick y _).2]
        apply ih y h1
        intro hp
        have hm : (3:Int)^weight w%3=0 := by
          obtain ⟨k,hk⟩ : ∃ k, weight w=k+1 := ⟨weight w-1,by omega⟩
          rw [hk,Int.pow_succ];omega
        have := hu (by omega)
        omega

theorem weight_bound (n : Nat) (x : Int) : odds x n ≤ n := by
  induction n generalizing x with
  | zero => simp [odds]
  | succ n ih =>
    rw [odds]
    have := ih (step x)
    have := bit_cast x
    omega

theorem shadow_tick (p k : Nat) (x u : Int) :
    bit (3^(p+1)*x + 2^(k+1)*u) = bit x ∧
    tick (3^(p+1)*x + 2^(k+1)*u, p+1) =
      (3^(p+1-bit x)*step x + 2^k*u, p+1-bit x) := by
  have h1 : (3:Int)^(p+1)*x + 2^(k+1)*u =
      x + 2*((3^(p+1)/2)*x + 2^k*u) := by
    have : (3:Int)^(p+1) = 2*(3^(p+1)/2)+1 := by have := triple_odd (p+1);omega
    rw [Int.pow_succ 2]
    grind
  have hb : bit (3^(p+1)*x + 2^(k+1)*u) = bit x := by rw [h1]; unfold bit; omega
  refine ⟨hb,?_⟩
  simp only [tick,Nat.succ_ne_zero,ite_false,hb,Nat.add_sub_cancel,Prod.mk.injEq,and_true]
  apply Int.ediv_eq_of_eq_mul_right (by decide)
  have hs := step_eq x
  have := bit_cast x
  rcases (by omega : bit x = 0 ∨ bit x = 1) with h0|h1'
  · simp only [h0,Nat.sub_zero,Int.natCast_zero,Int.pow_zero] at hs ⊢
    rw [Int.pow_succ 2]
    grind
  · simp only [h1',Nat.add_sub_cancel,Int.natCast_one,Int.pow_one] at hs ⊢
    rw [Int.pow_succ 2,Int.pow_succ 3 p]
    grind

theorem shadow (j p : Nat) (x u : Int) (hp : j ≤ p) :
    orbit (3^p*x+2^j*u,p) j =
      (3^(p-odds x j)*run x j+u,p-odds x j) ∧
    trace (3^p*x+2^j*u,p) j = trace (x,0) j := by
  induction j generalizing p x with
  | zero => simp [orbit,trace,run,odds]
  | succ j ih =>
    cases p with
    | zero => omega
    | succ p =>
      obtain ⟨hb,ht⟩ := shadow_tick p j x u
      have hx := bit_cast x
      obtain ⟨hr,hw⟩ := ih (p+1-bit x) (step x) (by omega)
      have eq : p+1-(odds (step x) j+bit x) = p+1-bit x-odds (step x) j := by omega
      rw [orbit,trace,trace,run,odds,ht,hb,hr,hw,eq]
      simp [tick]

theorem orbit_add (s : State) (j t : Nat) : orbit s (j+t) = orbit (orbit s j) t := by
  induction j generalizing s with
  | zero => simp [orbit]
  | succ j ih => rw [Nat.succ_add,orbit,orbit,ih]

theorem trace_add (s : State) (j t : Nat) :
    trace s (j+t) = trace s j ++ trace (orbit s j) t := by
  induction j generalizing s with
  | zero => simp [trace,orbit]
  | succ j ih => rw [Nat.succ_add,trace,trace,orbit,ih,List.cons_append]

theorem shadow_first (j p t : Nat) (x u n : Int) (hp : j ≤ p)
    (hu : (3^p*x+2^j*u)%3 ≠ 0)
    (h : First (3^(p-odds x j)*run x j+u,p-odds x j) t n) :
    First (3^p*x+2^j*u,p) (j+t) n := by
  refine ⟨?_,?_⟩
  · rw [orbit_add,(shadow _ _ _ _ hp).1]; exact h.1
  · intro i hi
    by_cases h0 : i < j
    · obtain ⟨k,hk⟩ : ∃ k, j=i+k := ⟨j-i,by omega⟩
      rw [hk,Int.pow_add,Int.mul_assoc ((2:Int)^i),(shadow i p x (2^k*u) (by omega)).1]
      have ho := weight_bound i x
      apply unit_no_hit (by omega)
      intro h3
      have hpow (a : Nat) (y : Int) (ha : 0 < a) : ((3:Int)^a*y)%3=0 := by
        obtain ⟨l,hl⟩ : ∃ l, a=l+1 := ⟨a-1,by omega⟩
        rw [hl,Int.pow_succ,Int.mul_right_comm]
        omega
      have h4 := hpow (p-odds x i) (run x i) (by omega)
      have h5 := hpow p x (by omega)
      rw [hk,Int.pow_add,Int.mul_assoc ((2:Int)^i)] at hu
      have h6 : 2^k*u=3*(2^k*u/3) := by omega
      have h7 : (2:Int)^i*(2^k*u)=3*(2^i*(2^k*u/3)) := by
        rw [Int.mul_left_comm 3,←h6]
      omega
    · rw [show i=j+(i-j) by omega,orbit_add,(shadow _ _ _ _ hp).1]
      exact h.2 _ (by omega)

#print axioms shadow_first
end TernaryLanding
