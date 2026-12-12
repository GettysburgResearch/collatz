import Std

/-!
Exact finite checks for TRANSLATE.md. The phase numerator u is scaled
by 1000, so a tolerance of .005 becomes 5P. The input bands are wider
than the actual ranges from the translated templates.
-/

namespace ReturnTranslate

def bands (P u a : Int) : Prop :=
    (a = 2 ∧ 10*P ≤ u) ∨ (a = 4 ∧ (u ≤ 590*P ∨ (823*P ≤ u ∧ u ≤ 831*P))) ∨
    (a = -2 ∧ 924*P ≤ u) ∨ (a = 1 ∧ 849*P ≤ u ∧ u ≤ 883*P) ∨
    (a = -3 ∧ 679*P ≤ u ∧ u ≤ 707*P) ∨ (a = 3 ∧ 754*P ≤ u ∧ u ≤ 765*P)

def alphabet (P t : Int) : Int × Int :=
    if t < 5*P then (4,-4)
    else if 924*P ≤ t then (2,-2)
    else if 849*P ≤ t ∧ t ≤ 888*P then (2,1)
    else if 679*P ≤ t ∧ t ≤ 712*P then (2,-3)
    else if 754*P ≤ t ∧ t ≤ 770*P then (2,3)
    else (2,4)

theorem packet (P t u a d : Int)
    (ht : 0 ≤ t ∧ t < 1000*P) (hu : 0 ≤ u ∧ u < 1000*P)
    (hr : (t-5*P ≤ u ∧ u ≤ t ∧ d = a) ∨
          (t+995*P ≤ u ∧ u ≤ t+1000*P ∧ d = 2*a))
    (hb : bands P u a) :
    d = (alphabet P t).1 ∨ d = (alphabet P t).2 := by
  unfold bands at hb
  unfold alphabet
  (repeat' split) <;> simp only <;> omega

theorem divisible (P t a b c d : Int)
    (ha : a = (alphabet P t).1 ∨ a = (alphabet P t).2)
    (hb : b = (alphabet P t).1 ∨ b = (alphabet P t).2)
    (hc : c = (alphabet P t).1 ∨ c = (alphabet P t).2)
    (hd : d = (alphabet P t).1 ∨ d = (alphabet P t).2)
    (h : 3 ∣ a+b-c-d) : a+b = c+d := by
  unfold alphabet at *
  (repeat' split at *) <;> simp only at ha hb hc hd <;> omega


def translate : List Int → List Int → List Int → List Int
  | h::bs, a::as, t::s::ts => (a+h*s-3*t)::translate bs as (s::ts)
  | _, _, _ => []

def six : Nat → List Int
  | 0 => [4,2,2,2,2,4,2]
  | 1 => [4,4,2,4,2,4,2]
  | 2 => [4,4,-2,4,2,4,2]
  | 3 => [4,4,2,2,2,4,2]
  | 4 => [4,2,2,4,2,4,2]
  | _ => [4,2,2,4,2,2,2]

def delta (y i : Nat) : List Int := List.zipWith (· - ·) (six ((i+y)%6)) (six i)

theorem corrections :
    translate [4,2,4,4,2,4,2] [8,4,4,4,4,4,2] [2,0,0,0,0,0,0,0] =
      [2,4,4,4,4,4,2] ∧
    translate [4,4,2,4,2,4,2] [4,4,2,2,1,1,2] [0,0,0,-2,-1,-1,0,0] = six 2 ∧
    translate [4,4,2,4,2,4,2,4,4,2,4,2,4,4,2,4,2]
      [4,2,2,2,2,2,2,2,2,1,2,1,2,1,2,2,1]
      [0,0,0,0,0,0,0,0,0,0,0,0,-2,-1,0,0,0,1] =
      [4,2,2,2,2,2,2,2,2,1,2,-3,4,4,2,2,3] ∧
    (List.range 6).map (fun y => ((List.range 6).map (delta y)).eraseDups.length) =
      [1,6,5,4,5,6] := by decide

set_option exponentiation.threshold 200000 in
theorem costs :
    (500^500 * 2^19)^20 < 2^2711 * (19^19 * 481^481)^20 ∧
    (1000^1000 * 5^667)^5 < 2^12334 * (667^667 * 333^333)^5 ∧
    12^12 * 2 < 2^6 * 11^11 ∧
    (5^2 * 6^2 * 4)^500 < 2^5907 ∧
    4*2*19*481*100000^2 > (100000*981-47375*3*500)^2 ∧
    4*5*667*333*10000^2 > (10000*2332-374*6*1000)^2 ∧
    4*2*11*100^2 > (100*23-38*3*12)^2 ∧
    158497*(100000+47375) < 2*1168*10000000 ∧
    258497*10000+236280*374 < 2*13367*100000 ∧
    158497*138 < 2*110*100000 ∧
    (7*158496-1100000)*2711 + (800000-5*158496)*24668 < 100000*2112 ∧
    (7*158497-1100000)*11680 + (800000-5*158497)*13367 < 100000*2112 ∧
    2*5000 + 24668 < 17*2112 ∧
    2*11000 + 13367 < 17*2112 ∧
    15*21120 < 2*158496 := by decide +kernel

#print axioms packet
#print axioms divisible
#print axioms corrections
#print axioms costs

end ReturnTranslate
