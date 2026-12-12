import Std

/-!
Affine pair control for the shortcut on signed arguments.
A sequence of relative moves is realized on one whole binary cylinder.
-/
namespace AffinePair

def bit (x : Int) : Nat := (x % 2).toNat

def step (x : Int) : Int := (3^bit x * x + (bit x : Int)) / 2

def run (x : Int) : Nat → Int
  | 0 => x
  | n + 1 => run (step x) n

def odds (x : Int) : Nat → Nat
  | 0 => 0
  | n + 1 => odds (step x) n + bit x

theorem bit_cast (x : Int) : (bit x : Int) = x % 2 := by
  unfold bit
  omega

theorem triple_odd (k : Nat) : (3:Int)^k % 2 = 1 := by
  induction k with
  | zero => decide
  | succ k ih => rw [Int.pow_succ]; omega

theorem step_eq (x : Int) : 2 * step x = (3:Int)^bit x * x + bit x := by
  have h := bit_cast x
  rcases (by omega : bit x = 0 ∨ bit x = 1) with h0|h1
  · simp only [step, h0, Int.pow_zero, Int.one_mul, Int.natCast_zero]
    omega
  · simp only [step, h1, Int.pow_one, Int.natCast_one]
    omega

theorem lift_bit (a : Nat) (z b : Int) :
    bit ((3:Int)^a * (2*z) + b) = bit b := by
  rw [Int.mul_left_comm]
  unfold bit
  omega

theorem lift_step (a : Nat) (z b : Int) :
    step ((3:Int)^a * (2*z) + b) = (3:Int)^(a+bit b) * z + step b := by
  have H := step_eq ((3:Int)^a * (2*z) + b)
  rw [lift_bit] at H
  rw [Int.pow_add]
  have K := step_eq b
  grind

theorem choose_bit (a e : Nat) (b : Int) (he : e ≤ 1) :
    ∃ w : Int, 0 ≤ w ∧ w < 2 ∧ bit ((3:Int)^a * w + b) = e := by
  have h := triple_odd a
  by_cases hb : bit b = e
  · exact ⟨0, by decide, by decide, by simpa using hb⟩
  · refine ⟨1, by decide, by decide, ?_⟩
    rw [Int.mul_one]
    unfold bit at *
    omega

/-- The first and second departures have parities e and f respectively. -/
def Next (g : Nat) (d : Int) (h : Nat) (u : Int) : Prop :=
  ∃ e f : Nat, e ≤ 1 ∧ f ≤ 1 ∧ h+e = g+f ∧
    2*u = 3^f*d + f - 3^h*(e : Int)

theorem next_realize {g h e f : Nat} {d u x : Int}
    (hf : f ≤ 1) (hgap : h+e = g+f) (hbit : bit x = e)
    (hc : 2*u = 3^f*d + f - 3^h*(e : Int)) :
    bit ((3:Int)^g*x+d) = f ∧
    step ((3:Int)^g*x+d) = (3:Int)^h * step x + u := by
  have H := step_eq x
  rw [hbit] at H
  have K : (3:Int)^h * 3^e = 3^g * 3^f := by
    rw [← Int.pow_add, hgap, Int.pow_add]
  have E : 2*((3:Int)^h*step x+u) = (3:Int)^f*((3:Int)^g*x+d)+f := by
    grind
  have hb : bit ((3:Int)^g*x+d) = f := by
    unfold bit
    rcases (by omega : f = 0 ∨ f = 1) with h0|h1
    · rw [h0, Int.pow_zero, Int.one_mul] at E
      omega
    · rw [h1, Int.pow_one] at E
      omega
  have H' := step_eq ((3:Int)^g*x+d)
  rw [hb] at H'
  exact ⟨hb, by omega⟩

inductive Moves : Nat → Int → Nat → Int → Nat → Prop
  | nil (g d) : Moves g d g d 0
  | cons {g d h u j v n} : Next g d h u → Moves h u j v n → Moves g d j v (n+1)

theorem Moves.append {g h j n m : Nat} {d u v : Int}
    (p : Moves g d h u n) (q : Moves h u j v m) : Moves g d j v (n+m) := by
  induction p with
  | nil => simpa using q
  | cons a _ ih => rw [Nat.succ_add]; exact .cons a (ih q)

/-- The relative moves apply simultaneously to all completions of a residue r. -/
theorem Moves.realize {g h n : Nat} {d u : Int} (p : Moves g d h u n) (a : Nat) (b : Int) :
    ∃ (r : Int) (k : Nat) (c : Int), 0 ≤ r ∧ r < 2^n ∧ ∀ z : Int,
      let x := (3:Int)^a * (r + 2^n*z) + b
      run x n = (3:Int)^k*z + c ∧ odds x n + a = k ∧
      run ((3:Int)^g*x+d) n = (3:Int)^h*((3:Int)^k*z + c)+u ∧
      odds ((3:Int)^g*x+d) n + a + g = k+h := by
  induction p generalizing a b with
  | nil g d => exact ⟨0,a,b,by decide,by decide, by simp [run, odds]⟩
  | @cons g d j v h u n hp _ ih =>
    obtain ⟨e,f,he,hf,hgap,hc⟩ := hp
    obtain ⟨w,hw,hw',he'⟩ := choose_bit a e b he
    obtain ⟨r,k,c,hr,hr',H⟩ := ih (a+e) (step ((3:Int)^a*w+b))
    refine ⟨w+2*r,k,c,by omega,by rw [Int.pow_succ]; omega,?_⟩
    intro z
    dsimp only
    let X := (3:Int)^a * (w+2*r+2^(n+1)*z)+b
    have hX : X = (3:Int)^a*(2*(r+2^n*z))+((3:Int)^a*w+b) := by
      unfold X
      rw [Int.pow_succ]
      grind
    have bX : bit X = e := by rw [hX, lift_bit, he']
    have sX : step X = (3:Int)^(a+e)*(r+2^n*z)+step ((3:Int)^a*w+b) := by
      rw [hX, lift_step, he']
    have hext := H z
    dsimp only at hext
    rw [←sX] at hext
    obtain ⟨hs,ho,ht,hg⟩ := hext
    obtain ⟨h2,h3⟩ := next_realize hf hgap bX hc
    simp only [X] at hs ho ht hg h3 h2 bX
    simp only [run, odds, h3, h2, bX, hs, ht]
    exact ⟨trivial, by omega, trivial, by omega⟩

end AffinePair
