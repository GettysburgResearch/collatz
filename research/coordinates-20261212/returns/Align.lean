import Std

/-!
A row at which a nonzero two-against-two integer difference
goes to zero, preceded by four binary rows. See ALIGN.md.

At the terminal departure a and b count the tags 1 on each side,
u and v count tags 2. The counts p1, q1 etc. are the tags 4 on
the two sides one, two, three or four rows back. At the first
preceding row a tag 4 cannot be followed by 1.
-/

namespace ReturnAlign

theorem oriented
    (a b u v p1 q1 p2 q2 p3 q3 p4 q4 d0 d1 d2 d3 d4 : Int)
    (h0 : 0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ u ∧ 0 ≤ v ∧ a+u ≤ 2 ∧ b+v ≤ 2)
    (h1 : 0 ≤ p1 ∧ p1+a ≤ 2 ∧ 0 ≤ q1 ∧ q1+b ≤ 2)
    (h2 : 0 ≤ p2 ∧ p2 ≤ 2 ∧ 0 ≤ q2 ∧ q2 ≤ 2)
    (pos : 0 < d0)
    (step0 : 0 = 3*d0 + (8-3*a-2*u) - (8-3*b-2*v))
    (step1 : 4*d0 = 3*d1 + 2*(p1-q1))
    (step2 : 4*d1 = 3*d2 + 2*(p2-q2))
    (step3 : 2*d2 = 3*d3 + 2*(p3-q3))
    (step4 : 4*d3 = 3*d4 + 2*(p4-q4)) :
    u = v ∧ a-b = d0 ∧ 1 ≤ d0 ∧ d0 ≤ 2 ∧
    0 < a ∧ b + v < 2 ∧
    q1-p1 = d0 ∧ d1 = 2*d0 ∧ p2 ≠ q2 ∧
    (p3 ≠ q3 ∨ (d0 = 2 ∧ d2 = 6 ∧ d3 = 4 ∧ p4 ≠ q4)) := by
  have h : u = v ∧ a-b = d0 ∧ 1 ≤ d0 ∧ d0 ≤ 2 := by omega
  have l : q1-p1 = d0 ∧ d1 = 2*d0 := by omega
  have m : p2 ≠ q2 ∧ (d2 = 2 ∨ d2 = 4 ∨ (d0 = 2 ∧ d2 = 6)) := by omega
  omega

def triple : Nat → Int × Int × Int
  | 0 => (2,1,2)
  | 1 => (2,1,4)
  | 2 => (2,2,2)
  | 3 => (2,2,4)
  | 4 => (2,4,4)
  | 5 => (4,2,2)
  | 6 => (4,2,4)
  | _ => (4,4,4)

def diff (y i : Nat) : Int × Int × Int :=
  let (a,b,c) := triple ((i+y)%8)
  let (x,w,z) := triple i
  (a-x,b-w,c-z)

theorem multiplicities :
    (List.range 8).map (fun y => ((List.range 8).map (diff y)).eraseDups.length)
          = [1,5,6,5,8,5,6,5] := by decide

set_option exponentiation.threshold 200000 in
theorem constants :
    (38^38*7^11)^500 < 2^31939 * (11^11*27^27)^500 ∧
    4*7*11*27*1000^2 > (7000*38-6000*11-358*8*38)^2 ∧
    (5^4 * 6^2 * 8)^500 < 2^8729 ∧
    3*1000^2 + 2494*358 < 2*1947*1000 ∧
    (16810 - 11034 - 2110)*10000 < 232*158496 ∧
    (194700-66025-91995)*1000 < 232*158496 ∧
    213^1000 < 2^91*200^1000 ∧
    3*(311700+232*91) < 1000000 := by
  decide +kernel

#print axioms oriented
#print axioms multiplicities
#print axioms constants

end ReturnAlign
