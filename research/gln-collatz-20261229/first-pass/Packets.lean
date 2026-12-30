import Std

/-!
A finite identity on five offsets for the shortcut 3x+1 map.
No Mathlib or native decision procedure is needed.
-/

namespace Packets

def step (x : Nat) : Nat :=
  if x % 2 = 0 then x / 2 else (3*x + 1) / 2

def walk (x : Nat) : Nat → Nat × Nat
  | 0 => (x, 0)
  | n+1 =>
    let z := walk (step x) n
    (z.1, z.2 + x % 2)

theorem shift_step (x h : Nat) :
    step (x + 2*h) = step x + 3^(x%2)*h := by
  unfold step
  have k : x % 2 = 0 ∨ x % 2 = 1 := by omega
  rcases k with e|e <;>
    simp [Nat.add_mod, e] <;> omega

theorem lift (n x h : Nat) :
    walk (x + 2^n*h) n = ((walk x n).1 + 3^(walk x n).2*h, (walk x n).2) := by
  induction n generalizing x h with
  | zero => simp [walk]
  | succ n ih =>
    rw [show 2^(n+1)*h = 2*(2^n*h) by rw [Nat.pow_succ', Nat.mul_assoc]]
    have e : (x + 2*(2^n*h)) % 2 = x % 2 := by omega
    simp only [walk, shift_step, e]
    rw [show 3^(x%2)*(2^n*h) = 2^n*(3^(x%2)*h) by ac_rfl]
    rw [ih, Nat.pow_add, Nat.mul_assoc]

def a : Bool → Nat | false => 27 | true => 30
def b : Bool → Nat | false => 17 | true => 19
def c : Bool → Nat | false => 1334023736 | true => 12480152170
def z : Bool → Nat | false => 26815128 | true => 262444962
def y : Bool → Nat | false => 25800700 | true => 284081026

def d : Fin 5 → Nat
  | 0 => 0
  | 1 => 13
  | 2 => 9
  | 3 => 4
  | 4 => 7

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

theorem cells : ∀ t : Bool, ∀ i : Fin 5,
    walk (z t + d i) (a t) = (y t + d (i+1), b t) ∧
    2^a t * y t = 3^b t * z t + c t := by decide

theorem unbounded_lift (t : Bool) (i : Fin 5) (h : Nat) :
    walk (z t + 2^a t*h + d i) (a t) =
      (y t + 3^b t*h + d (i+1), b t) := by
  rw [Nat.add_right_comm, lift, (cells t i).1]
  simp only
  rw [Nat.add_right_comm]


/-- An honest binary word of length n, grade k and numerator D. -/
inductive Word : Nat → Nat → Nat → Prop
| nil : Word 0 0 0
| even {n k D} : Word n k D → Word (n+1) k (2*D)
| odd {n k D} : Word n k D → Word (n+1) (k+1) (3^k+2*D)

theorem Word.join {m i U n j V : Nat} (u : Word m i U) (v : Word n j V) :
    Word (m+n) (i+j) (3^j*U+2^m*V) := by
  induction u with
  | nil => simpa using v
  | @even m i U _ ih =>
    rw [Nat.succ_add, Nat.pow_succ]
    rw [show 3^j*(2*U)+2^m*2*V = 2*(3^j*U+2^m*V) by grind]
    exact Word.even ih
  | @odd m i U _ ih =>
    rw [Nat.succ_add, Nat.succ_add, Nat.pow_succ]
    have h := Word.odd ih
    rw [Nat.pow_add] at h
    rw [show 3^j*(3^i+2*U)+2^m*2*V = 3^i*3^j+2*(3^j*U+2^m*V) by grind]
    exact h

def run (q x : Nat) : Nat → Nat × Nat
  | 0 => (x, 0)
  | n+1 =>
    let z := run q (if x % 2 = 0 then x/2 else (3*x+q)/2) n
    (z.1, z.2 + x%2)

theorem Word.realize {n k D : Nat} (hw : Word n k D) {q : Nat}
    (hq : q%2 = 1) (x y : Nat) (h : 2^n*y = 3^k*x + q*D) :
    run q x n = (y,k) := by
  induction hw generalizing x with
  | nil =>
    simp at h
    simp [run,h]
  | @even n k D _ ih =>
    rw [Nat.pow_succ] at h
    have odd : 3^k%2 = 1 := by rw [Nat.pow_mod]; simp
    have e : 2 ∣ 3^k*x := (Nat.dvd_add_left (show 2 ∣ q*(2*D) from
      ⟨q*D, by grind⟩)).mp ⟨2^n*y, by grind⟩
    have hx : x%2 = 0 := by
      have hh := Nat.mod_eq_zero_of_dvd e
      rw [Nat.mul_mod, odd, Nat.one_mul, Nat.mod_mod] at hh
      exact hh
    have hx' : 2*(x/2) = x := by omega
    have hz : 2^n*y = 3^k*(x/2)+q*D := by
      apply Nat.eq_of_mul_eq_mul_left (n:=2) (by decide)
      grind
    simp [run,hx,ih _ hz]
  | @odd n k D _ ih =>
    rw [Nat.pow_succ, Nat.pow_succ] at h
    have e : 2 ∣ 3^k*(3*x+q) := (Nat.dvd_add_left (show 2 ∣ q*(2*D) from
      ⟨q*D, by grind⟩)).mp ⟨2^n*y, by grind⟩
    have eo := ((show Nat.Coprime 2 3 by decide).pow_right k).dvd_of_dvd_mul_left e
    have hx : x%2 = 1 := by omega
    have hx' : 2*((3*x+q)/2) = 3*x+q := by omega
    have hz : 2^n*y = 3^k*((3*x+q)/2)+q*D := by
      apply Nat.eq_of_mul_eq_mul_left (n:=2) (by decide)
      grind
    simp [run,hx,ih _ hz]

theorem actual (n x : Nat) :
    ∃ D, Word n (walk x n).2 D ∧
      2^n*(walk x n).1 = 3^(walk x n).2*x + D := by
  induction n generalizing x with
  | zero => exact ⟨0, Word.nil, by simp [walk]⟩
  | succ n ih =>
    obtain ⟨D, hw, he⟩ := ih (step x)
    rcases (show x%2 = 0 ∨ x%2 = 1 by omega) with hx|hx
    · have ex : 2*step x = x := by simp [step,hx]; omega
      simp only [walk,hx,Nat.add_zero]
      refine ⟨_,Word.even hw,?_⟩
      rw [Nat.pow_succ]
      grind
    · have ex : 2*step x = 3*x+1 := by simp [step,hx]; omega
      simp only [walk,hx]
      refine ⟨_,Word.odd hw,?_⟩
      rw [Nat.pow_succ, Nat.pow_succ]
      grind

def len : List Bool → Nat
  | [] => 0
  | t::ts => a t + len ts
def wt : List Bool → Nat
  | [] => 0
  | t::ts => b t + wt ts
def center : List Bool → Nat
  | [] => 0
  | t::ts => 3^(wt ts)*c t + 2^(a t)*center ts

def dest : List Bool → Fin 5 → Fin 5
  | [], i => i
  | _::ts, i => dest ts (i+1)

theorem offset (t : Bool) (i : Fin 5) : ∃ D, Word (a t) (b t) D ∧
    3^b t*d i + D = c t + 2^a t*d (i+1) := by
  have h := actual (a t) (z t + d i)
  obtain ⟨hc, he⟩ := cells t i
  rw [hc] at h
  obtain ⟨D, hw, h⟩ := h
  refine ⟨D,hw,?_⟩
  simp only [Nat.mul_add] at h
  omega

theorem packet (s : List Bool) (i : Fin 5) :
    ∃ D, Word (len s) (wt s) D ∧
      3^wt s*d i + D = center s + 2^len s*d (dest s i) := by
  induction s generalizing i with
  | nil => exact ⟨0,Word.nil,by simp [len,wt,center,dest]⟩
  | cons t s ih =>
    obtain ⟨U, hu, eu⟩ := offset t i
    obtain ⟨V, hv, ev⟩ := ih (i+1)
    refine ⟨_,Word.join hu hv,?_⟩
    simp only [len, wt, center, dest, Nat.pow_add]
    grind

def rotate (i : Fin 5) (j : Nat) : Fin 5 :=
  ⟨(i.val+j)%5, by omega⟩

theorem dest_eq (s : List Bool) (i : Fin 5) :
    dest s i = rotate i s.length := by
  induction s generalizing i with
  | nil =>
    apply Fin.ext
    simp [dest, rotate, Nat.mod_eq_of_lt i.isLt]
  | cons t s ih =>
    rw [dest, ih, List.length_cons]
    apply Fin.ext
    change (((i.val+1)%5)+s.length)%5 = (i.val+(s.length+1))%5
    omega

/-- This applies to every schedule and any odd scale q.
    It is the map n ↦ n/2 or (3n+q)/2 on the numerator grid. -/
theorem transport (s : List Bool) (i : Fin 5) (q x : Nat) (hq : q%2 = 1)
    (fix : 2^len s*x = 3^wt s*x + q*center s) :
    run q (x+q*d i) (len s) = (x+q*d (rotate i s.length), wt s) := by
  obtain ⟨D,hD,e⟩ := packet s i
  rw [dest_eq] at e
  apply hD.realize hq
  grind

theorem natural_scale (s : List Bool) (h : 3^wt s < 2^len s) :
    let q := 2^len s - 3^wt s
    ∀ i : Fin 5, run q (center s + q*d i) (len s) =
      (center s + q*d (rotate i s.length), wt s) := by
  intro q i
  have pos : 0 < len s := by
    apply Nat.pos_of_ne_zero
    intro E
    have hn : len s = 0 := by omega
    rw [hn,Nat.pow_zero] at h
    have : 0 < 3^wt s := Nat.pow_pos (by decide)
    omega
  have even : 2^len s % 2 = 0 := by
    obtain ⟨n,hn⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt pos)
    rw [hn,Nat.pow_succ]
    omega
  have odd : 3^wt s%2 = 1 := by rw [Nat.pow_mod]; simp
  have hq : q % 2 = 1 := by unfold q; omega
  apply transport s i q _ hq
  have k : 2^len s = 3^wt s + q := by unfold q; omega
  exact (congrArg (fun n => n*center s) k).trans (Nat.add_mul ..)

end Packets

#print axioms Packets.cells
#print axioms Packets.unbounded_lift
#print axioms Packets.transport
#print axioms Packets.natural_scale
