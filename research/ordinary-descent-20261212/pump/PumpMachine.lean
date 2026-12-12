import PumpMean
import PumpBarrier

/-! A trim, binary, weighted automaton. Initial and terminal weights
and an arbitrary bounded approximation error are absorbed in M. -/
namespace OrdinaryDescent.Pump
variable {Q : Type} {V : ℕ → ℤ}

structure Machine (Q : Type) (V : ℕ → ℤ) where
  M : ℕ
  arc : Q → Q → ℤ → Prop
  cap : ∀ i j w, arc i j w → w ≤ M
  tag : Q → ℕ → ℤ → Prop
  final : Q → Prop
  start : ∀ i, ∃ x w, 0<x ∧ tag i x w
  finish : ∀ i, ∃ j k v, final j ∧ Walk arc i j k v
  edge : ∀ i j w, arc i j w →
    ∃ b : ℕ, b<2 ∧ ∀ x v, tag i x v → tag j (2*x+b) (v+w)
  lower : ∀ i x v, final i → tag i x v → Unit x ∧ v ≤ V x + M
  upper : ∀ x, Unit x → ∃ i j n v, 2^n ≤ x ∧ x<2^(n+1) ∧
    Walk arc i j n v ∧ V x ≤ v + M

namespace Machine
variable (A : Machine Q V)

theorem read {i j : Q} {k : ℕ} {w : ℤ} (p : Walk A.arc i j k w) :
    ∃ b : ℕ, b<2^k ∧ ∀ x v, A.tag i x v → A.tag j (2^k*x+b) (v+w) := by
  induction p with
  | nil =>
    exact ⟨0,by decide,fun x v h => by simpa using h⟩
  | @snoc y z l w v _ e ih =>
    obtain ⟨d,hd,h⟩ := ih
    obtain ⟨b,hb,g⟩ := A.edge _ _ _ e
    refine ⟨2*d+b,by rw [pow_succ]; omega,fun x a hh => ?_⟩
    have u := g _ _ (h x a hh)
    rw [pow_succ,show 2^l*2*x+(2*d+b) = 2*(2^l*x+d)+b by ring,← add_assoc]
    exact u

def rep (p d l : ℕ) : ℕ → ℕ
  | 0 => p
  | n+1 => 2^l*rep p d l n + d

theorem inc (p d l t : ℕ) :
    rep p d l (t+1) = rep p d l t+((2^l-1)*p+d)*(2^l)^t := by
  induction t with
  | zero =>
    have h : 0 < 2^l := Nat.pow_pos (by decide)
    simp only [rep,pow_zero,mul_one,Nat.sub_mul,one_mul]
    have : p ≤ 2^l*p := Nat.le_mul_of_pos_left _ h
    omega
  | succ t ih =>
    calc
      _ = 2^l*rep p d l (t+1)+d := rfl
      _ = 2^l*(rep p d l t+((2^l-1)*p+d)*(2^l)^t)+d := by rw [ih]
      _ = 2^l*rep p d l t+d+((2^l-1)*p+d)*(2^l)^(t+1) := by rw [pow_succ]; ring
      _ = _ := rfl

theorem cycle {i : Q} {l : ℕ} {w : ℤ} (hl : 0<l) (p : Walk A.arc i i l w) :
    ∃ (f : ℕ → ℕ) (B : ℤ) (H : ℕ), Ray f ∧
      ∀ t : ℕ, f t < 2^(H+l*t+1) ∧ B+t*w ≤ V (f t) := by
  obtain ⟨x,v,hx,hv⟩ := A.start i
  obtain ⟨j,k,z,hj,tails⟩ := A.finish i
  obtain ⟨b,hb,fwd⟩ := A.read p
  obtain ⟨a,ha,post⟩ := A.read tails
  let f (t : ℕ) := 2^k*rep x b l t+a
  have path (t : ℕ) : A.tag i (rep x b l t) (v+t*w) := by
    induction t with
    | zero => simpa [rep] using hv
    | succ t ih =>
      rw [rep,Nat.cast_succ, add_mul,one_mul,← add_assoc]
      exact fwd _ _ ih
  have acc (t : ℕ) : Unit (f t) ∧ v+t*w+z ≤ V (f t)+A.M :=
    A.lower j _ _ hj (post _ _ (path t))
  have side (t : ℕ) : 0 < rep x b l t ∧ rep x b l t < 2^(x+l*t) := by
    induction t with
    | zero => simpa [rep] using And.intro hx (Nat.lt_pow_self (n:=x) (a:=2) (by decide))
    | succ t ih =>
      rw [rep,show x+l*(t+1)=l+(x+l*t) by ring,pow_add]
      have h := Nat.mul_le_mul_left (2^l) (show rep x b l t+1 ≤ 2^(x+l*t) from ih.2)
      rw [Nat.mul_add,mul_one] at h
      exact ⟨Nat.add_pos_left (Nat.mul_pos (Nat.pow_pos (by decide)) ih.1) _, by omega⟩
  refine ⟨f,v+z-A.M,k+x,⟨(acc 0).1,?_,?_⟩,?_⟩
  · intro n
    exact Nat.add_pos_left (Nat.mul_pos (Nat.pow_pos (by decide)) (side n).1) _
  · have gt : 1 < 2^l := Nat.one_lt_pow hl.ne' (by decide)
    refine ⟨2^k*((2^l-1)*x+b),l,Nat.mul_pos (Nat.pow_pos (by decide))
      (Nat.add_pos_left (Nat.mul_pos (by omega) hx) _),fun n => ?_⟩
    unfold f
    rw [inc]
    ring
  intro t
  constructor
  · unfold f
    have h := Nat.mul_le_mul_left (2^k) (show rep x b l t+1 ≤ 2^(x+l*t) from (side t).2)
    rw [Nat.mul_add,mul_one] at h
    rw [add_assoc k x, pow_succ, pow_add]
    omega
  · have h := (acc t).2
    omega

end Machine
end OrdinaryDescent.Pump
