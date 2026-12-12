import Std

/-!
A finite comparison for simultaneous agreement weights on an arbitrary
list of words. The normalized single-coordinate kernel is
  1 + (v/u) (a * [letter x = letter y] - 1)
with a ∈ {2,3}. Larger v/u (nonnegative) increases every quadratic form
for the product of these kernels. All denominators are cleared.
-/
namespace Direct63.Tilt

variable {α : Type}
abbrev Kernel (α : Type) := α → α → Int

def total (l : List α) (f : α → Int) : Int := (l.map f).sum

theorem total_linear (l : List α) (f g : α → Int) (u v : Int) :
    total l (fun x => u*f x + v*g x) = u*total l f + v*total l g := by
  induction l with
  | nil => simp [total]
  | cons x l ih =>
    simp only [total, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]
    grind

def quad (l : List α) (f : α → Int) (K : Kernel α) :=
  total l (fun x => total l (fun y => f x * K x y * f y))

def Pos (K : Kernel α) := ∀ l f, 0 ≤ quad l f K

theorem linear {K H : Kernel α} (a : Pos K) (b : Pos H)
    {u v : Int} (hu : 0 ≤ u) (hv : 0 ≤ v) :
    Pos (fun x y => u*K x y + v*H x y) := by
  intro l f
  have p := Int.mul_nonneg hu (a l f)
  have q := Int.mul_nonneg hv (b l f)
  have eqn : quad l f (fun x y => u*K x y + v*H x y) =
      u * quad l f K + v * quad l f H := by
    unfold quad
    rw [← total_linear]
    refine congrArg (total l) (funext fun x => ?_)
    rw [← total_linear]
    refine congrArg (total l) (funext fun y => ?_)
    grind
  rw [eqn]
  exact Int.add_nonneg p q

theorem zero : Pos (α := α) (fun _ _ => 0) := by
  intro l f
  have hz : total l (fun _ => 0) = 0 := by
    induction l <;> simp_all [total]
  simp only [quad, Int.mul_zero, Int.zero_mul, hz, Int.le_refl]

theorem scale {K : Kernel α} (a : Pos K) {u : Int} (h : 0 ≤ u) :
    Pos (fun x y => u*K x y) := by
  simpa using linear a (zero (α := α)) h (Int.le_refl 0)

theorem add {K H : Kernel α} (a : Pos K) (b : Pos H) :
    Pos (fun x y => K x y + H x y) := by
  simpa using linear a b (show (0:Int) ≤ 1 by decide) (show (0:Int) ≤ 1 by decide)

theorem one : Pos (α := α) (fun _ _ => 1) := by
  intro l f
  have eqn : quad l f (fun _ _ => 1) = total l f * total l f := by
    have coeff : ∀ v : Int, total l (fun x => v*f x) = v * total l f := by
      intro v
      simpa using total_linear l f f v 0
    simp only [quad, Int.mul_one, coeff]
    rw [← coeff (total l f)]
    refine congrArg (total l) (funext fun x => ?_)
    exact Int.mul_comm _ _
  rw [eqn]
  rw [← Int.natAbs_mul_self]
  omega

theorem rank_one {K : Kernel α} (a : Pos K) (s : α → Int) :
    Pos (fun x y => s x * s y * K x y) := by
  intro l f
  have eqn : quad l f (fun x y => s x * s y * K x y) =
      quad l (fun x => s x * f x) K := by
    unfold quad
    refine congrArg (total l) (funext fun x => ?_)
    refine congrArg (total l) (funext fun y => ?_)
    grind
  rw [eqn]
  exact a _ _

inductive Letter (α : Type) where
  | two (f : α → Bool)
  | three (f : α → Fin 3)

def contrast (L : Letter α) : Kernel α :=
  match L with
  | .two f => fun x y => if f x = f y then 1 else -1
  | .three f => fun x y => if f x = f y then 2 else -1

def sig (i : Bool) : Int := if i then 1 else -1
def edge (i j x : Fin 3) : Int := if x = i then 1 else if x = j then -1 else 0

theorem pair_table : ∀ x y : Bool, (if x = y then (1:Int) else -1) =
    sig x * sig y := by decide +kernel

theorem triple_table : ∀ x y : Fin 3, (if x = y then (2:Int) else -1) =
    edge 0 1 x * edge 0 1 y + edge 0 2 x * edge 0 2 y +
    edge 1 2 x * edge 1 2 y := by decide +kernel

theorem contrast_pos {K : Kernel α} (a : Pos K) (L : Letter α) :
    Pos (fun x y => contrast L x y * K x y) := by
  cases L with
  | two f =>
    simp only [contrast, pair_table]
    exact rank_one a (fun x => sig (f x))
  | three f =>
    simp only [contrast, triple_table, Int.add_mul]
    exact add (add (rank_one a (fun x => edge 0 1 (f x)))
                    (rank_one a (fun x => edge 0 2 (f x))))
              (rank_one a (fun x => edge 1 2 (f x)))

structure Weight (α : Type) where
  L : Letter α
  u : Int
  v : Int
  hu : 0 ≤ u
  hv : 0 ≤ v

def Weight.value (t : Weight α) : Kernel α :=
  fun x y => t.u + t.v * contrast t.L x y

theorem weighted {K : Kernel α} (a : Pos K) (t : Weight α) :
    Pos (fun x y => t.value x y * K x y) := by
  simp only [Weight.value, Int.add_mul, Int.mul_assoc]
  exact linear a (contrast_pos a _) t.hu t.hv

def denom : List (Weight α) → Int
  | [] => 1
  | t :: ts => t.u * denom ts

def value : List (Weight α) → Kernel α
  | [] => fun _ _ => 1
  | t :: ts => fun x y => t.value x y * value ts x y

theorem denom_nonneg (ts : List (Weight α)) : 0 ≤ denom ts := by
  induction ts with
  | nil => simp [denom]
  | cons t ts ih => exact Int.mul_nonneg t.hu ih

theorem weighted_list {K : Kernel α} (a : Pos K) (ts : List (Weight α)) :
    Pos (fun x y => value ts x y * K x y) := by
  induction ts with
  | nil => simpa [value] using a
  | cons t ts ih =>
    simp only [value, Int.mul_assoc]
    exact weighted ih _

def Lower (a b : Weight α) := a.L = b.L ∧ a.v*b.u ≤ b.v*a.u

theorem single {a b : Weight α} (h : Lower a b) :
    Pos (fun x y => a.u * b.value x y - b.u * a.value x y) := by
  obtain ⟨he, hl⟩ := h
  have e : (fun x y => a.u * b.value x y - b.u * a.value x y) =
      (fun x y => (b.v*a.u-a.v*b.u) * (contrast b.L x y * 1)) := by
    funext x y
    simp only [Weight.value, he]
    grind
  rw [e]
  exact scale (contrast_pos one _) (by omega)

inductive LowerList : List (Weight α) → List (Weight α) → Prop where
  | nil : LowerList [] []
  | cons {a b : Weight α} {as bs : List (Weight α)} :
      Lower a b → LowerList as bs → LowerList (a :: as) (b :: bs)

theorem monotone {as bs : List (Weight α)} (h : LowerList as bs) :
    Pos (fun x y => denom as * value bs x y - denom bs * value as x y) := by
  induction h with
  | nil => simpa [value, denom] using zero (α := α)
  | @cons a b as bs h _ ih =>
    have pos := linear (weighted ih b) (weighted_list (single h) as)
                  a.hu (denom_nonneg bs)
    apply Eq.mpr _ pos
    apply congrArg Pos
    funext x y
    simp only [denom, value]
    grind

set_option exponentiation.threshold 110000 in
set_option maxHeartbeats 5000000 in
theorem margin :
    2^158496 < 3^100000 ∧ 3^100000 < 2^158497 ∧
    132^10000 < 49^10000 * 2^14297 ∧
    2449^10000 < 441^10000 * 2^24734 ∧
    1000*(16994*14297 + 41504*24734) < 801*158496*10000 ∧
    1000*(16994*81*100000 + 41504*83*158497) < 685*63*158496*100000 ∧
    685*2282 < 1564*1000 ∧ 801*2282 + 172*1000 < 2000*1000 := by
  decide +kernel

end Direct63.Tilt
#print axioms Direct63.Tilt.monotone

#print axioms Direct63.Tilt.margin
