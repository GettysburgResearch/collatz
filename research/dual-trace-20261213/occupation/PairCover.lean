import Std

/-!
Two balanced words cover the complete residue ring at every length
which is a multiple of eight. Each eight-letter block has four ones.
The low bit of an input numeral is the outermost affine letter.
-/
namespace Collatz.PairCover

def ones : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, w => w%2 + ones n (w/2)

def num : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, w => 3^(w%2) * num n (w/2) + 2^n * (w%2)

def table : List (Nat × Nat) :=
  [(45,58), (27,228), (15,113), (46,184), (15,51), (23,198), (23,92), (51,153),
   (39,43), (43,198), (15,102), (23,154), (27,57), (27,212), (27,78), (23,177),
   (30,30), (53,204), (29,106), (15,150), (15,60), (23,201), (15,75), (23,166),
   (15,30), (43,201), (15,105), (29,154), (83,85), (15,197), (46,120), (27,180),
   (15,15), (27,226), (51,89), (15,153), (29,45), (27,204), (23,90), (23,169),
   (53,53), (57,209), (23,113), (43,169), (23,51), (27,210), (15,86), (15,165),
   (39,57), (39,212), (23,102), (27,141), (15,58), (45,228), (29,90), (27,172),
   (46,46), (39,195), (27,116), (23,150), (23,60), (51,232), (15,89), (27,178),
   (23,30), (45,212), (23,105), (39,180), (27,46), (23,197), (43,105), (39,135),
   (15,23), (30,240), (15,101), (23,153), (15,43), (51,228), (27,77), (43,153),
   (27,27), (15,240), (27,108), (15,149), (71,83), (29,197), (23,86), (23,165),
   (15,29), (15,232), (27,114), (15,142), (23,58), (30,216), (39,116), (75,228),
   (39,53), (27,225), (39,71), (39,178), (15,54), (15,216), (23,89), (29,165),
   (39,46), (15,228), (43,89), (45,172), (29,58), (27,209), (15,85), (30,184),
   (23,23), (51,204), (23,101), (45,178), (15,57), (15,212), (15,78), (15,184),
   (43,43), (23,240), (139,172), (23,149), (83,83), (15,195), (39,114), (27,177),
   (23,29), (23,232), (29,101), (23,142), (27,45), (27,201), (45,108), (15,180),
   (51,53), (15,226), (30,120), (15,135), (23,54), (15,204), (45,114), (15,163),
   (29,29), (23,228), (15,120), (27,139), (77,90), (15,210), (23,85), (27,169),
   (39,39), (39,198), (27,113), (15,141), (23,57), (23,212), (23,78), (15,172),
   (43,57), (29,228), (15,116), (39,177), (15,53), (23,195), (15,71), (15,178),
   (39,45), (39,201), (15,99), (27,150), (15,46), (15,202), (27,75), (23,180),
   (27,30), (23,226), (27,105), (15,147), (71,86), (23,204), (15,77), (23,163),
   (15,27), (43,204), (15,108), (27,153), (85,85), (23,210), (39,113), (15,170),
   (39,51), (29,226), (15,114), (15,156), (71,89), (29,204), (27,86), (23,172),
   (57,57), (15,225), (23,116), (43,172), (23,53), (29,210), (15,83), (23,178),
   (39,60), (51,201), (23,99), (29,141), (23,46), (15,209), (27,89), (29,172),
   (43,46), (39,197), (15,106), (23,147), (15,39), (15,198), (15,92), (29,178),
   (23,27), (57,204), (23,108), (15,154), (27,43), (29,202), (43,108), (15,177),
   (51,51), (27,240), (23,114), (23,156), (15,45), (15,201), (29,77), (15,166),
   (27,29), (23,225), (29,108), (27,142), (71,85), (43,225), (23,83), (29,170),
   (51,60), (53,212), (29,114), (15,139), (27,54), (23,209), (15,90), (15,169)]

def check (r : Nat) : Bool :=
  let (a,b) := table[r]?.getD (0,0)
  decide (a < 256 ∧ b < 256 ∧ ones 8 a = 4 ∧ ones 8 b = 4 ∧
    (num 8 a + num 8 b)%256 = r)

set_option maxRecDepth 8000 in
set_option maxHeartbeats 4000000 in
theorem certified : (List.range 256).all check = true := by decide +kernel

theorem eight (r : Int) : ∃ a b : Nat,
    a < 256 ∧ b < 256 ∧ ones 8 a = 4 ∧ ones 8 b = 4 ∧
    (256 : Int) ∣ (r - num 8 a - num 8 b) := by
  let i := (r % 256).toNat
  have t := List.all_eq_true.mp certified i (List.mem_range.mpr (by unfold i; omega))
  let z := table[i]?.getD (0,0)
  have hz : z.1 < 256 ∧ z.2 < 256 ∧ ones 8 z.1 = 4 ∧ ones 8 z.2 = 4 ∧
      (num 8 z.1 + num 8 z.2)%256 = i := of_decide_eq_true t
  refine ⟨z.1, z.2, hz.1, hz.2.1, hz.2.2.1, hz.2.2.2.1, ?_⟩
  have he := hz.2.2.2.2
  unfold i at he
  omega

/-- Append an inner block of eight. An outer word of 8k bits has
    multiplier 81^k / 256^k by the weight constraint. -/
inductive Numerator : Nat → Int → Prop where
  | start : Numerator 0 0
  | more {k : Nat} {x : Int} (hx : Numerator k x)
      (w : Nat) (size : w < 256) (balanced : ones 8 w = 4) :
      Numerator (k+1) (256*x + 81^k * (num 8 w : Int))

theorem inverse (k : Nat) : (256 : Int) ∣ (1 - 81^k * 177^k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    obtain ⟨n,hn⟩ := ih
    refine ⟨n - 56 * 81^k * 177^k, ?_⟩
    rw [Int.pow_succ, Int.pow_succ]
    grind

theorem cover (k : Nat) (r : Int) :
    ∃ x y, Numerator k x ∧ Numerator k y ∧ (256:Int)^k ∣ r-x-y := by
  induction k generalizing r with
  | zero => exact ⟨0,0,.start,.start,by simp⟩
  | succ k ih =>
    obtain ⟨a,b,ha,hb,ca,cb,h⟩ := eight (177^k * r)
    have h1 := Int.dvd_add (Int.dvd_mul_of_dvd_right (b := r) (inverse k))
      (Int.dvd_mul_of_dvd_right (b := 81^k) h)
    have hc : (256 : Int) ∣ r - 81^k * (num 8 a:Int) - 81^k * (num 8 b:Int) := by
      rw [show r - 81^k * (num 8 a:Int) - 81^k * (num 8 b:Int) =
        r * (1 - 81^k * 177^k) + 81^k * (177^k * r - num 8 a - num 8 b) by grind]
      exact h1
    obtain ⟨s,hs⟩ := hc
    obtain ⟨x,y,hx,hy,z,hz⟩ := ih s
    refine ⟨_,_,.more hx a ha ca,.more hy b hb cb,z,?_⟩
    rw [Int.pow_succ]
    grind

#print axioms certified
#print axioms cover
end Collatz.PairCover
