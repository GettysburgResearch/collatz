import Geometry
import Slots

/-!
Executable specification of the three conditions in Three.md.
A table is arbitrary. We never need to prove correctness of the program
that finds one. Each query uses low residues, already reduced.
-/
namespace CapThree
set_option autoImplicit false
set_option maxHeartbeats 1000000

abbrev Hit := Nat → Nat → Nat → Nat → Bool

-- Eleven low-six-bit ASCII characters store each mask. Only units mod 3
-- have a column. The acceptance theorem will be independent of this format.
@[inline] def readHit (t : ByteArray) (i j x y : Nat) : Bool :=
  let col := y - y/3 - 1
  let offset := ((i*180+j)*162+col)*11 + x/6
  y%3 != 0 && (t[offset]?.getD 0).toNat.testBit (x%6)

def entrance (hit : Hit) : Bool :=
  every (fun x => anyN (fun i =>
    every (fun y => y%3 == 0 || every (fun j => hit i j x y) 20) 243) 200) 64

def baseCell (hit : Hit) (p q c i j : Nat) : Bool :=
  every (fun x =>
    (p*(2*x+1)+c) % min 128 q != 0 ||
    every (fun y =>
      (q*y) % min 243 p != c % min 243 p || !(hit i j x y)) 243) 64

def baseTriple (hit : Hit) (a b c : Nat) : Bool :=
  let p := 3^a
  let q := 2^(b+1)
  fits a b (c+1) ||
  every (fun i =>
    if edge 20 i*p ≤ 640*c ∧ 640*c < edge 20 (i+1)*p then
      every (fun j =>
        if edge 20 j*q ≤ 320*c ∧ 320*c < edge 20 (j+1)*q then
          baseCell hit p q c i j
        else true) 180
    else true) 200

def base (hit : Hit) : Bool :=
  every (fun a => every (fun b =>
    every (fun c => baseTriple hit a b (c+1)) 288) 12) 9

@[inline] def inside (hit : Hit) (box : Option Box) (x y : Nat) : Bool :=
  match box with
  | none => false
  | some z =>
    every (fun i =>
      every (fun j => hit (z.il+i) (z.jl+j) x y) (z.jh-z.jl)) (z.ih-z.il)

@[inline] def firstOK (hit : Hit) (box : Option Box) (r x y : Nat) : Bool :=
  let n := r*(2*x+1)
  n%4 == 1 && inside hit box (n/4%64) y

@[inline] def lastOK (hit : Hit) (box : Option Box) (r x y : Nat) : Bool :=
  box.isSome &&
  every (fun t =>
    let n := 4*(y + t*243)+1
    let v := (n-r)/(2*r)
    n == r*(2*v+1) && v%3 != 0 && inside hit box x (v%243)) r

-- Cache the eight rectangles for the duration of a cell scan.
structure FourBoxes where
  a : Option Box
  b : Option Box
  c : Option Box
  d : Option Box

@[noinline] def cache (f : Nat → Option Box) : FourBoxes :=
  ⟨f 0,f 1,f 2,f 3⟩

@[inline] def lookup (z : FourBoxes) (k : Nat) : Option Box :=
  match k with
  | 0 => z.a
  | 1 => z.b
  | 2 => z.c
  | _ => z.d

@[inline] def four (f : Nat → Bool) : Bool := f 0 || f 1 || f 2 || f 3

def closedCell (hit : Hit) (i j : Nat) : Bool :=
  let pre := cache fun k => arc 20 20 i j (3^k) false
  let post := cache fun k => arc 20 20 i j (3^k) true
  every (fun y =>
    y%3 == 0 || every (fun x =>
      !(hit i j x y) ||
      four (fun k => lastOK hit (lookup post k) (3^k) x y) ||
      (four (fun k => firstOK hit (lookup pre k) (3^k) x y) &&
       four (fun k => firstOK hit (lookup pre k) (3^k) (x+64) y))) 64) 243

def closed (hit : Hit) : Bool :=
  every (fun i => every (fun j => closedCell hit i j) 180) 200

def checked (t : ByteArray) : Bool :=
  let hit := readHit t
  entrance hit && base hit && closed hit

end CapThree
