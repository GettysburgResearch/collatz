import Branch

/-!
Finite identities in LOSS.md. The variation proof uses integer rewards,
including rewards scaled by a common denominator. The probabilistic and
real-valued arguments are separate written proofs.
-/
namespace Collatz.Gaps.Loss

/-- A bit mask chooses disjoint runs. Each new run pays the threshold b.
The flag records whether the preceding position was selected. -/
def score (b : Int) : Bool → List Int → List Bool → Int
  | _, [], _ => 0
  | _, _::_, [] => 0
  | p, x::w, e::u =>
    (if e then x - (if p then 0 else b) else 0) + score b e w u

/-- Read the chronological list from the right. The components are the
sum of overflows and the current clipped value. -/
def reflect (b : Int) : List Int → Int × Int
  | [] => (0,0)
  | x::w =>
    let (s,t) := reflect b w
    (s + max 0 (t+x-b), min b (max 0 (t+x)))

theorem bounds {b : Int} (hb : 0 ≤ b) (w : List Int) :
    0 ≤ (reflect b w).1 ∧ 0 ≤ (reflect b w).2 ∧ (reflect b w).2 ≤ b := by
  cases w with
  | nil => simp [reflect,hb]
  | cons x w =>
    have hs : 0 ≤ (reflect b w).1 := by
      induction w with
      | nil => simp [reflect]
      | cons y l ih =>
        simp only [reflect]
        omega
    simp only [reflect]
    omega

theorem score_upper {b : Int} (hb : 0 ≤ b) (w : List Int) (u : List Bool) :
    score b false w u ≤ (reflect b w).1 ∧
    score b true w u ≤ (reflect b w).1 + (reflect b w).2 := by
  induction w generalizing u with
  | nil => simp [score,reflect]
  | cons x w ih =>
    cases u with
    | nil =>
      obtain ⟨h0,h1,_⟩ := bounds hb (x::w)
      simp only [score]
      omega
    | cons e u =>
      have := ih u
      cases e <;> simp [score,reflect] <;> omega

theorem score_exact {b : Int} (hb : 0 ≤ b) (w : List Int) :
    (∃ u : List Bool, u.length = w.length ∧ score b false w u = (reflect b w).1) ∧
    (∃ u : List Bool, u.length = w.length ∧
       score b true w u = (reflect b w).1 + (reflect b w).2) := by
  induction w with
  | nil => exact ⟨⟨[],rfl,rfl⟩,⟨[],rfl,by simp [score,reflect]⟩⟩
  | cons x w ih =>
    obtain ⟨⟨u,hu,eu⟩,⟨v,hv,ev⟩⟩ := ih
    constructor
    · by_cases h : (reflect b w).2+x ≤ b
      · exact ⟨false::u,by simp [hu],by simp [score,reflect,eu]; omega⟩
      · exact ⟨true::v,by simp [hv],by simp [score,reflect,ev]; omega⟩
    · by_cases h : (reflect b w).2+x ≤ 0
      · exact ⟨false::u,by simp [hu],by simp [score,reflect,eu]; omega⟩
      · exact ⟨true::v,by simp [hv],by simp [score,reflect,ev]; omega⟩

/-- The total overflow is precisely the maximum run score. -/
theorem variation {b : Int} (hb : 0 ≤ b) (w : List Int) :
    ∃ u : List Bool, u.length = w.length ∧
      score b false w u = (reflect b w).1 ∧
      ∀ v, score b false w v ≤ score b false w u := by
  obtain ⟨u,hu,e⟩ := (score_exact hb w).1
  exact ⟨u,hu,e,fun v => by rw [e]; exact (score_upper hb w v).1⟩

open Branch

theorem q_last (w : List Bool) (e : Bool) :
    q (w ++ [e]) = q w + (if e then 1 else 0) := by
  induction w with
  | nil => cases e <;> rfl
  | cons a w ih => cases a <;> simp [q,ih] <;> omega

theorem B_last (w : List Bool) (e : Bool) :
    B (w ++ [e]) = (if e then 3*B w + 2^w.length else B w) := by
  induction w with
  | nil => cases e <;> rfl
  | cons a w ih =>
    cases a <;> cases e <;> simp [B,ih,q_last,Nat.pow_succ] <;> omega

/-- Reverse traversal with one fewer trit retained at every step. Every
valid labeled transition remains permissible, even when histories mix. -/
inductive Possible : List Bool → Nat → Prop where
  | start (y : Nat) : Possible [] y
  | even {w : List Bool} {u y : Nat} (prev : Possible w u)
      (edge : 2*y % 3^w.length = u % 3^w.length) : Possible (w ++ [false]) y
  | odd {w : List Bool} {u y : Nat} (prev : Possible w u)
      (edge : 2*y % 3^(w.length+1) = (3*u+1) % 3^(w.length+1)) :
      Possible (w ++ [true]) y

private theorem transfer {u v n j : Nat} (h : u % 3^n = v % 3^n)
    (hj : j ≤ n) (d : Nat) : d*u % 3^j = d*v % 3^j := by
  have hd := Nat.pow_dvd_pow 3 hj
  have h' : u % 3^j = v % 3^j := by
    rw [← Nat.mod_mod_of_dvd u hd, h, Nat.mod_mod_of_dvd v hd]
  rw [← Nat.mul_mod_mod, h', Nat.mul_mod_mod]

theorem terminal {w : List Bool} {y : Nat} (h : Possible w y) :
    2^w.length*y % 3^q w = B w % 3^q w := by
  induction h with
  | start y => simp [B,q]; omega
  | @even w u y _ he ih =>
    simp only [List.length_append,List.length_cons,List.length_nil,
      q_last, B_last, Bool.false_eq_true, ite_false, Nat.add_zero]
    rw [Nat.pow_succ,Nat.mul_assoc, transfer he (q_le w), ih]
  | @odd w u y _ he ih =>
    simp only [List.length_append,List.length_cons,List.length_nil,
      q_last, B_last, ite_true]
    rw [Nat.pow_succ 2,Nat.mul_assoc,transfer he (Nat.succ_le_succ (q_le w)),
        Nat.mul_add,Nat.mul_one,Nat.mul_left_comm (2^w.length) 3 u,
        Nat.pow_succ 3,Nat.mul_comm (3^q w) 3]
    rw [← Nat.mod_add_mod, Nat.mul_mod_mul_left, ih, ← Nat.mul_mod_mul_left 3 (B w),
      Nat.mod_add_mod]

def candidate {w : List Bool} {y K : Nat} (h : Possible w y)
    (hK : Budget 1 K w) : Candidates w.length K y :=
  ⟨w, rfl, hK, terminal h⟩

end Collatz.Gaps.Loss
