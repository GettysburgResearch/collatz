import Std

/-! Integer certificates for the nine-root mask in RANK_MASK.
A triple (a,b,c) denotes (a+bi)/c. All evaluated denominators are positive.
The numerator test compares |10 P₂| times 1000 with an integer.
-/

namespace Boreal.RankMask

abbrev Point := Int × Int × Int

def unitPoint (u v : Int) : Point := (v*v-u*u, 2*u*v, v*v+u*u)

def mult (x y : Point) : Point :=
  (x.1*y.1 - x.2.1*y.2.1, x.1*y.2.1 + x.2.1*y.1, x.2.2*y.2.2)

def poly (z : Point) : List Int → Point
  | [] => (0,0,1)
  | a :: p =>
    let w := mult z (poly z p)
    (w.1+a*w.2.2, w.2.1, w.2.2)

def row (z : Point) : List Int → Bool
  | [] => true
  | c :: cs =>
    let w := poly z [10,0,10,2,1,10,0,2]
    decide (0 ≤ c ∧ 0 < w.2.2 ∧
       1000000*(w.1*w.1 + w.2.1*w.2.1) ≤ c*c*w.2.2*w.2.2)
      && row (mult z (unitPoint 36397 100000)) cs

def grid (t : Int) : List (List Int) → Bool
  | [] => decide (t = 17)
  | s :: ss =>
     decide (s.length = 9 ∧ s.sum ≤ 137600) &&
       row (unitPoint t 80) s && grid (t+1) ss

def bounds : List (List Int) := [
  [35001, 6575, 9161, 14731, 20830, 20830, 14732, 9161, 6575],
  [34948, 5458, 8816, 15713, 19880, 21704, 13740, 9464, 7796],
  [34789, 4493, 8433, 16678, 18860, 22498, 12744, 9723, 9089],
  [34526, 3756, 8015, 17622, 17779, 23206, 11750, 9935, 10434],
  [34160, 3348, 7565, 18537, 16644, 23827, 10764, 10097, 11815],
  [33695, 3334, 7089, 19419, 15467, 24357, 9793, 10206, 13220],
  [33132, 3664, 6593, 20262, 14260, 24796, 8844, 10261, 14639],
  [32475, 4212, 6083, 21060, 13041, 25142, 7926, 10261, 16062],
  [31730, 4863, 5569, 21808, 11829, 25395, 7048, 10202, 17480],
  [30900, 5546, 5064, 22501, 10651, 25557, 6222, 10084, 18884],
  [29992, 6221, 4588, 23135, 9545, 25628, 5465, 9906, 20267],
  [29010, 6864, 4166, 23705, 8560, 25611, 4798, 9668, 21621],
  [27962, 7463, 3836, 24207, 7759, 25509, 4250, 9369, 22938],
  [26853, 8008, 3641, 24637, 7218, 25324, 3854, 9010, 24212],
  [25690, 8496, 3620, 24994, 7003, 25060, 3640, 8592, 25437],
  [24481, 8925, 3791, 25273, 7142, 24721, 3621, 8118, 26606],
  [23232, 9292, 4145, 25474, 7611, 24311, 3778, 7592, 27714]]

set_option maxHeartbeats 2000000 in
set_option maxRecDepth 8192 in
theorem gridBounds : grid 0 bounds = true := by decide +kernel

theorem angle : let a : Int := 766044
                let b : Int := 766045
                let t : Int := 1000000
                8*a^3 - 6*a*t^2 + t^3 < 0 ∧
                0 < 8*b^3 - 6*b*t^2 + t^3 ∧
                b^2 + 642786^2 < t^2 ∧
                t^2 < a^2 + 642789^2 ∧
                a * 11324741609 ≤ 8675258391 * t ∧
                8675258391 * t ≤ b * 11324741609 ∧
                642786 * 11324741609 ≤ 7279400000 * t ∧
                7279400000 * t ≤ 642789 * 11324741609 := by decide +kernel

theorem logs : (2:Nat)^15849 < 3^10000 ∧ (3:Nat)^10000 < 2^15850 ∧
    (9:Nat)^10000 < 2^31700 ∧ (7:Nat)^10000 < 2^28074 ∧
    (5:Nat)^10000 < 2^23220 ∧ (1534:Nat)^10000 < (1000:Nat)^10000 * 2^6175 := by
  decide +kernel

#print axioms gridBounds
#print axioms angle
#print axioms logs

end Boreal.RankMask
