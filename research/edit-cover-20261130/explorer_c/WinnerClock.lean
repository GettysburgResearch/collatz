import Std

/- Finite local-potential certificate for the clock bound on maximizing
   inverse leaves. Word legality and the three ordinary arithmetic
   replacements are proved separately in the accompanying note. -/
namespace WinnerClock

abbrev State := Fin 625
abbrev Letter := Fin 5

/-- Zero erases the four-letter memory and represents a clock drop. -/
def advance (s : State) (e : Letter) : State :=
  if e.val = 0 then 0 else ⟨(5 * s.val + e.val) % 625, Nat.mod_lt _ (by decide)⟩

def allowed (s : State) (e : Letter) : Bool :=
  let p := s.val % 5
  let q := (s.val / 5) % 5
  let r := (s.val / 25) % 5
  let a := s.val / 125
  e.val == 0 ||
    (!(p >= 3 && e.val % 2 == 1) &&
     !(r != 0 && q == 4 && p == 4 && e.val == 4) &&
     !(a != 0 && ((r == 4 && q == 2) || (r == 2 && q == 3)) && p == 4 && e.val == 4))

def clock (e : Letter) : Int := if e.val = 0 then -1 else Int.ofNat e.val

private def four : Letter := ⟨4, by decide⟩

/-- Count up to three immediately available consecutive fours. -/
def reserve (s : State) : Nat :=
  if !allowed s four then 0
  else if !allowed (advance s four) four then 1
  else if !allowed (advance (advance s four) four) four then 2
  else 3

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
private theorem local_bound :
    ∀ (s : State) (e : Letter), allowed s e = true →
      clock e + Int.ofNat (reserve (advance s e)) ≤ 3 + Int.ofNat (reserve s) := by
  decide

/-- A run records the actual sum; a reset may stand for any increment ≤−1. -/
inductive Run : State → List Letter → Int → State → Prop where
  | nil (s : State) : Run s [] 0 s
  | cons {s u : State} {e : Letter} {es : List Letter} {d total : Int}
      (legal : allowed s e = true) (bound : d ≤ clock e)
      (tail : Run (advance s e) es total u) : Run s (e :: es) (d + total) u

theorem telescope {s u : State} {es : List Letter} {total : Int}
    (h : Run s es total u) :
    total + Int.ofNat (reserve u) ≤ 3 * Int.ofNat es.length + Int.ofNat (reserve s) := by
  induction h with
  | nil => simp
  | @cons s u e es d total hlegal hd _ ih =>
    have hc := local_bound s e hlegal
    have hs : Int.ofNat (es.length + 1) = Int.ofNat es.length + 1 := rfl
    rw [List.length_cons, hs]
    omega

theorem total_bound {u : State} {es : List Letter} {total : Int}
    (h : Run 0 es total u) : total ≤ 3 * Int.ofNat es.length + 3 := by
  have ht := telescope h
  have h₀ : reserve 0 = 3 := by decide
  rw [h₀] at ht
  change total + Int.ofNat (reserve u) ≤ 3 * Int.ofNat es.length + 3 at ht
  have hn : 0 ≤ Int.ofNat (reserve u) := Int.natCast_nonneg _
  omega

end WinnerClock
