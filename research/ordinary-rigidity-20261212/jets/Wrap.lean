import Std

/-!
Arithmetic for the exponential modulus estimate. An instruction records
the two exponents and the signed wrap. A whole cold interval becomes
one instruction with a zero wrap. The reverse clock uses the same
relation with endpoints interchanged and wraps negated.
-/
namespace Wrap

structure Letter where
  time : Nat
  count : Nat
  carry : Int

def T (a : List Letter) := (a.map Letter.time).sum
def Q (a : List Letter) := (a.map Letter.count).sum

inductive Trace (d : Int) : List Letter → Int → Int → Prop
  | stop (z : Int) : Trace d [] z z
  | add {x y z : Int} {u : Letter} {l : List Letter}
      (eq : 4^u.time * y = 3^u.count * x + d*u.carry)
      (tail : Trace d l y z) : Trace d (u::l) x z

theorem append {d x y z : Int} {l r : List Letter}
    (a : Trace d l x y) (b : Trace d r y z) : Trace d (l++r) x z := by
  induction a with
  | stop => exact b
  | add h _ ih => exact .add h (ih b)

theorem unroll {d x y x' y' : Int} {l : List Letter}
    (a : Trace d l x y) (b : Trace d l x' y') :
    4^T l * (y-y') = 3^Q l * (x-x') := by
  induction a generalizing x' y' with
  | stop => cases b; simp [T,Q]
  | @add x z y u l h _ ih =>
    cases b with
    | @add _ z' _ _ _ h' rest =>
      have first : 4^u.time * (z-z') = 3^u.count * (x-x') := by
        rw [Int.mul_sub, h, h', Int.add_sub_add_right, Int.mul_sub]
      have aux := ih rest
      change 4^(u.time + T l) * (y-y') = 3^(u.count + Q l) * (x-x')
      rw [Int.pow_add, Int.pow_add, Int.mul_assoc, aux,
        Int.mul_left_comm, first, Int.mul_left_comm, Int.mul_assoc]

theorem cold {d x y : Int} {l : List Letter} (a : Trace d l x y)
    (zero : ∀ u ∈ l, u.carry = 0) :
    Trace d [⟨T l,Q l,0⟩] x y := by
  have z : Trace d l 0 0 := by
    clear a
    induction l with
    | nil => exact .stop _
    | cons u l ih =>
      refine .add (y:=0) ?_ (ih (fun v hv => zero v (List.mem_cons_of_mem _ hv)))
      simp [zero u (by simp)]
  have e := unroll a z
  simp only [Int.sub_zero] at e
  exact .add (by simpa using e) (.stop _)

theorem remove_factor {a b : Int} {p : Nat} (h : p.Coprime b.natAbs)
    (dv : (p : Int) ∣ b*a) : (p : Int) ∣ a := by
  have k := Int.natAbs_dvd_natAbs.mpr dv
  rw [Int.natAbs_mul, Int.natAbs_natCast] at k
  apply Int.natAbs_dvd_natAbs.mp
  rw [Int.natAbs_natCast]
  exact h.dvd_of_dvd_mul_left k

theorem forward {d x y x' y' : Int} {l : List Letter}
    (a : Trace d l x y) (b : Trace d l x' y') :
    (4 : Int)^T l ∣ x-x' := by
  have c : (4^T l).Coprime (3^Q l) :=
    ((show Nat.Coprime 4 3 from by decide).pow_left _).pow_right _
  have k := unroll a b
  have h : (4 : Int)^T l ∣ 3^Q l * (x-x') := ⟨_,k.symm⟩
  have g := remove_factor (p:=4^T l) (b:=3^Q l) (a:=x-x')
    (by rw [Int.natAbs_pow]; exact c)
  simpa using g (by simpa using h)

theorem backward {d x y x' y' : Int} {l : List Letter}
    (a : Trace d l x y) (b : Trace d l x' y') :
    (3 : Int)^Q l ∣ y-y' := by
  have c : (3^Q l).Coprime (4^T l) :=
    ((show Nat.Coprime 3 4 from by decide).pow_left _).pow_right _
  have k := unroll a b
  have h : (3 : Int)^Q l ∣ 4^T l * (y-y') := ⟨_,k⟩
  have g := remove_factor (p:=3^Q l) (b:=4^T l) (a:=y-y')
    (by rw [Int.natAbs_pow]; exact c)
  simpa using g (by simpa using h)

theorem decode {d x y x' y' : Int} {l : List Letter}
    (a : Trace d l x y) (b : Trace d l x' y')
    (hx : -d < 2*x ∧ 2*x < d) (hx' : -d < 2*x' ∧ 2*x' < d)
    (hd : d ≤ (4 : Int)^T l) : x = x' := by
  have m := Int.natAbs_dvd_natAbs.mpr (forward a b)
  have s : (x-x').natAbs < ((4:Int)^T l).natAbs := by omega
  have z := Int.natAbs_eq_zero.mp (Nat.eq_zero_of_dvd_of_lt m s)
  omega

#print axioms cold
#print axioms decode
#print axioms forward
#print axioms backward
end Wrap
