import Std

/-!
Exact 32-residue certificate of biased affine contraction.
The list in DYNAMICS_SLOPE is packed with twelve bits per entry.
All updates use 11 as the inverse of 3 modulo 32.
-/
namespace DynamicsSlope

def packed : Nat :=
  2087399991765092115882025826783203896974247526338790120840944549832756514255927642223771699427849704900068969558139227479574836992124273562413433917118056982744050515052906280970868842684952040759539289406958495158667976735050929827101054519942804868529226801776358934047974028673134735379451921093672943769741087830411643073971198013181086866282955393153457876633042720717011593687544064889984428475817734452088743393400248475068082629679257885020990931157906634

def rank (l : Nat) := 2 * (l/8) + (if l % 8 = 7 then 1 else 0)
def V (l b : Nat) := (packed >>> (12 * (16 * rank l + b%16))) % 4096
def outBit (b u : Nat) := (b+u) % 2
def slope (l b u : Nat) :=
  (l * 3^(outBit b u) * 11^u) % 32
def intercept (l b u : Nat) :=
  let v := outBit b u
  ((3^v * b + v + 32 - slope l b u * u)/2) % 16
def child (l b u : Nat) := V (slope l b u) (intercept l b u)
def test (l b : Nat) : Bool :=
  decide (4 * V l b + 1284 ≤ 4000 * (b%2) + child l b 0 + 3 * child l b 1)

set_option maxRecDepth 4096
set_option maxHeartbeats 2000000

theorem check :
    [5,7,13,15,21,23,29,31].all (fun l => (List.range 32).all (test l)) = true := by
  decide +kernel

theorem cell (l b : Nat) (hl : l ∈ [5,7,13,15,21,23,29,31]) (hb : b < 32) :
    4 * V l b + 1284 ≤ 4000 * (b%2) + child l b 0 + 3 * child l b 1 := by
  have h := List.all_eq_true.mp check l hl
  have he := List.all_eq_true.mp h b (List.mem_range.mpr hb)
  exact of_decide_eq_true he

theorem decode : 3 * 11 % 32 = 1 := by decide

#print axioms cell
end DynamicsSlope
