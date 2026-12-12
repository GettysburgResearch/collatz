import Std

/-!
Finite certificates for Fourfold.md. The proof of the counting inequality and its
arithmetic input are written. This file checks the cuts, the counts on the two
rotation words, the strict rate and a bound stable under concatenation.
-/
namespace FourfoldRates

def shortWord : List Nat := [2,2,1,2,1,2,2,1,2,1,2,1]

def longWord : List Nat :=
  [2,2,1,2,1,2,2,1,2,1,2,2,1,2,1,2,1,2,2,1,2,1,2,2,1,2,1,2,1,2,2,1,2,1,2,2,1,2,1,2,1]

/-- 2^a < 3^j < 2^(a+1). All arguments at which this is used have j > 0. -/
def cut (a j : Nat) : Bool := 2^a < 3^j && 3^j < 2^(a+1)

/-- Test floor(20 + (i - 12) log₂ 3) = h. -/
def joint (i h : Nat) : Bool :=
  if i < 12 then h ≤ 19 && cut (19-h) (12-i)
  else if i == 12 then h == 20
  else 20 ≤ h && cut (h-20) (i-12)

def shortCut (i h : Nat) : Bool :=
  cut (45+h) (29+i) && (if i == 12 then h == 19 else joint i h)

def longCut (i h : Nat) : Bool :=
  joint i h && (if i == 0 then h == 0 else 1 ≤ h && cut (h-1) i)

def passes (test : Nat → Nat → Bool) (word : List Nat) : Bool :=
  (List.range (word.length+1)).all fun i => test i (word.take i).sum

theorem endpoints :
    2^19 < (3:Nat)^12 ∧ 3^41 < (2:Nat)^65 ∧ 2^45 < (3:Nat)^29 ∧
    shortWord.length = 12 ∧ longWord.length = 41 ∧
    passes shortCut shortWord = true ∧ passes longCut longWord = true := by
  decide +kernel

structure Counts where
  a : Nat
  b : Nat
  x : Nat
  y : Nat
  z : Nat

def advance (c : Counts) (i : Nat) : Counts :=
  if i == 1 then ⟨c.a, c.a+c.b, c.x, 4*c.x+c.y, c.x+c.y+c.z⟩
  else ⟨c.a+c.b, c.b, c.x+c.y+c.z, c.y+4*c.z, c.z⟩

def bound (m e : Nat) : Counts := ⟨6202*m, 10000*m, 1722*e, 10000*e, 5358*e⟩

def below (c d : Counts) : Prop :=
  c.a ≤ d.a ∧ c.b ≤ d.b ∧ c.x ≤ d.x ∧ c.y ≤ d.y ∧ c.z ≤ d.z

instance (c d : Counts) : Decidable (below c d) := by unfold below; infer_instance

def certified (word : List Nat) (m e : Nat) : Prop :=
  below (word.foldl advance (bound 1 1)) (bound m e) ∧
  (m^7*e^5)^50 ≤ 3^(399*word.length)

instance (word : List Nat) (m e : Nat) : Decidable (certified word m e) := by
  unfold certified
  infer_instance

theorem shortRate : certified shortWord 257 576475 := by decide +kernel

theorem longRate : certified longWord 168024400 45793553245325027051 := by decide +kernel

theorem grow {c d : Counts} (h : below c d) (word : List Nat) :
    below (word.foldl advance c) (word.foldl advance d) := by
  induction word generalizing c d with
  | nil => exact h
  | cons i is ih =>
    apply ih
    unfold below advance at *
    split <;> dsimp <;> omega

def scale (m e : Nat) (c : Counts) : Counts := ⟨c.a*m,c.b*m,c.x*e,c.y*e,c.z*e⟩

theorem rescale (m e : Nat) (c : Counts) (word : List Nat) :
    word.foldl advance (scale m e c) = scale m e (word.foldl advance c) := by
  induction word generalizing c with
  | nil => rfl
  | cons i is ih =>
    have heq : advance (scale m e c) i = scale m e (advance c i) := by
      unfold advance scale
      split <;> simp [Nat.add_mul, Nat.mul_assoc]
    rw [List.foldl_cons, heq, ih, List.foldl_cons]

theorem join {u v : List Nat} {m e r q : Nat}
    (hu : certified u m e) (hv : certified v r q) :
    certified (u ++ v) (r*m) (q*e) := by
  constructor
  · rw [List.foldl_append]
    have h := grow hu.1 v
    have h1 : bound m e = scale m e (bound 1 1) := by simp [bound, scale]
    rw [h1, rescale] at h
    obtain ⟨a, b, x, y, z⟩ := hv.1
    obtain ⟨a', b', x', y', z'⟩ := h
    refine ⟨Nat.le_trans a' ?_, Nat.le_trans b' ?_, Nat.le_trans x' ?_, Nat.le_trans y' ?_, Nat.le_trans z' ?_⟩
    · simpa only [scale, bound, Nat.mul_assoc] using Nat.mul_le_mul_right m a
    · simpa only [scale, bound, Nat.mul_assoc] using Nat.mul_le_mul_right m b
    · simpa only [scale, bound, Nat.mul_assoc] using Nat.mul_le_mul_right e x
    · simpa only [scale, bound, Nat.mul_assoc] using Nat.mul_le_mul_right e y
    · simpa only [scale, bound, Nat.mul_assoc] using Nat.mul_le_mul_right e z
  · rw [List.length_append, Nat.add_comm, Nat.mul_add, Nat.pow_add]
    simpa only [Nat.mul_pow, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using
      Nat.mul_le_mul hv.2 hu.2

/-- Every sequence of these two blocks has a single certified bound. -/
theorem concatenate (words : List (List Nat))
    (h : ∀ w ∈ words, w = shortWord ∨ w = longWord) :
    ∃ m e, certified words.flatten m e := by
  induction words with
  | nil =>
    refine ⟨1, 1, ?_⟩
    decide +kernel
  | cons w ws ih =>
    obtain ⟨m, e, ht⟩ := ih fun v hv => h v (by simp [hv])
    rw [List.flatten_cons]
    rcases h w (by simp) with rfl | rfl
    · exact ⟨_, _, join shortRate ht⟩
    · exact ⟨_, _, join longRate ht⟩

#print axioms endpoints
#print axioms shortRate
#print axioms longRate
#print axioms concatenate
end FourfoldRates
