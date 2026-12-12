import Tubes
/-!
All meeting times are allowed. A meeting can be extended by any common
suffix, including any number of laps of the shortcut cycle of 1.
The final inequality is a deterministic count across dyadic octaves.
-/
namespace Jumps
open Tubes Pointwise63Window

def L (x : Int) (n : Nat) : Int := (n : Int) - 2 * (q x n : Int)
def reaches (x : Int) := ∃ n, go x n = 1

theorem splitL (x : Int) (i j : Nat) :
    L x (i+j) = L x i + L (go x i) j := by
  unfold L
  rw [(append x i j).2]
  omega

theorem lap : ∀ t, go 1 t = 1 → L 1 t = 0
  | 0, _ => rfl
  | 1, h => by contradiction
  | t+2, h => by
    have hh : go 1 t = 1 := h
    rw [Nat.add_comm, splitL]
    have u : go 1 2 = 1 := rfl
    have v : L 1 2 = 0 := rfl
    rw [u,v,lap t hh,Int.zero_add]

theorem same {x : Int} {a b : Nat} (ha : go x a = 1) (hb : go x b = 1) :
    L x a = L x b := by
  have aux : ∀ a b, go x a = 1 → go x b = 1 → a ≤ b → L x a = L x b := by
    intro i j hi hj e
    obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le e
    rw [(append x i t).1,hi] at hj
    rw [splitL,hi,lap t hj,Int.add_zero]
  by_cases e : a ≤ b
  · exact aux a b ha hb e
  · exact (aux b a hb ha (by omega)).symm

open Classical in
noncomputable def height (x : Int) :=
  if e : reaches x then L x e.choose else 0

theorem identify {x : Int} {n : Nat} (h : go x n = 1) : height x = L x n := by
  have e : reaches x := ⟨_,h⟩
  unfold height
  rw [dite_eq_left e]
  exact same e.choose_spec h

theorem extend {x : Int} {i : Nat} (h : reaches (go x i)) :
    reaches x ∧ height x = L x i + height (go x i) := by
  obtain ⟨t,ht⟩ := h
  have a := (append x i t).1.trans ht
  refine ⟨⟨_,a⟩,?_⟩
  rw [identify a,identify ht,splitL]

theorem later {x : Int} (h : reaches x) (n : Nat) : reaches (go x n) := by
  obtain ⟨t,ht⟩ := h
  have even : ∀ i : Nat, go 1 (2*i) = 1 := by
    intro i
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [Nat.mul_succ,(append 1 (2*i) 2).1,ih]
      rfl
  refine ⟨t+n,?_⟩
  rw [← (append x n (t+n)).1,show n+(t+n)=t+2*n by omega,
    (append x t (2*n)).1,ht,even]

theorem meeting {x y : Int} {i j : Nat} (hx : reaches x) (meet : go x i = go y j) :
    reaches y ∧ height x - height y = L x i - L y j := by
  have g := later hx i
  have h := extend g
  rw [meet] at g h
  have a := extend g
  exact ⟨a.1, by omega⟩

def clip (W a : Int) := min W (max 0 a)
open Classical in
noncomputable def value (W j x : Int) :=
  if reaches x then clip W (height x - j) else 0

theorem range {W : Int} (p : 0 ≤ W) (j x : Int) :
    0 ≤ value W j x ∧ value W j x ≤ W := by
  unfold value clip
  split <;> omega

theorem double (W j x : Int) : value W (j+1) (2*x) = value W j x := by
  have d : go (2*x) 1 = x := by simp [go,run,step,show 2*x%2=0 by omega]
  have g : L (2*x) 1 = 1 := by simp [L,q,odds,show 2*x%2=0 by omega]
  by_cases h : reaches x
  · have a : reaches (go (2*x) 1) := by rwa [d]
    have b := extend a
    rw [d,g] at b
    simp only [value,ite_eq_left h,ite_eq_left b.1,b.2]
    rw [show 1+height x-(j+1)=height x-j by omega]
  · have ne : ¬ reaches (2*x) := fun e => h (d ▸ later e 1)
    simp [value,h,ne]

-- If this bound fails, every meeting has a strictly larger oriented lag.
def near (B x y : Int) :=
  ∃ i k : Nat, go x i = go y k ∧ L x i - L y k ≤ B

theorem bound {W j x y B : Int} (p : 0 ≤ W) (b : 0 ≤ B) (h : near B x y) :
    value W j x - value W j y ≤ B := by
  obtain ⟨i,k,h₁,h₂⟩ := h
  by_cases hx : reaches x
  · have t := meeting hx h₁
    simp only [value,ite_eq_left hx,ite_eq_left t.1,clip]
    omega
  · have u := (range p j y).1
    rw [show value W j x = 0 by simp [value,hx]]
    omega

open Classical in
noncomputable def cost (B W x y : Int) : Int :=
  (if near 0 x y then 0 else B) + (if near B x y then 0 else W)

theorem edge {W B : Int} (p : 0 ≤ W) (b : 0 ≤ B) (j x : Int) :
    value W j x - value W (j+1) (2*x+1) ≤ cost B W (2*x) (2*x+1) := by
  rw [← double W j x]
  have a := range p (j+1) (2*x)
  have c := range p (j+1) (2*x+1)
  unfold cost
  by_cases u : near 0 (2*x) (2*x+1)
  · have r := bound (j:=j+1) p (Int.le_refl 0) u
    rw [ite_eq_left u]
    split <;> omega
  · rw [ite_eq_right u]
    split
    · rename_i h
      have := bound (j:=j+1) p b h
      omega
    · omega

def line (f : Int → Int) (x : Int) : Nat → Int
  | 0 => 0
  | n+1 => line f x n + f (x+n)

noncomputable def charge (B W x : Int) (n : Nat) :=
  line (fun y => cost B W (2*y) (2*y+1)) x n

theorem packet {W B : Int} (p : 0 ≤ W) (b : 0 ≤ B) (j x : Int) (n : Nat) :
    2 * line (value W j) x n ≤ line (value W (j+1)) (2*x) (2*n) + charge B W x n := by
  induction n with
  | zero => simp [line,charge]
  | succ n ih =>
    have h := edge p b j (x+n)
    have e := double W j (x+n)
    unfold charge at ih ⊢
    rw [Nat.mul_succ,line,line,line,line]
    rw [show 2*(x+(n:Int))= 2*x+↑(2*n : Nat) by omega] at h e
    rw [show 2*(x+(n:Int)) = 2*x+↑(2*n : Nat) by omega,
        show 2*x+↑(2*n+1 : Nat) = 2*x+↑(2*n : Nat)+1 by omega]
    omega

noncomputable def bill (B W : Int) : Nat → Int → Nat → Int
  | 0, _, _ => 0
  | d+1, x, n => (2:Int)^d * charge B W x n + bill B W d (2*x) (2*n)

theorem telescope {W B : Int} (p : 0 ≤ W) (b : 0 ≤ B) (j x : Int) (n d : Nat) :
    (2:Int)^d * line (value W j) x n ≤
      line (value W (j+d)) ((2:Int)^d*x) (2^d*n) + bill B W d x n := by
  induction d generalizing j x n with
  | zero => simp [bill]
  | succ d ih =>
    have t := ih (j+1) (2*x) (2*n)
    have a := Int.mul_le_mul_of_nonneg_left (packet p b j x n)
      (Int.pow_nonneg (m:=d) (by decide : (0:Int) ≤ 2))
    rw [Int.mul_add,←Int.mul_assoc] at a
    rw [bill, Int.pow_succ,Nat.pow_succ,Int.mul_assoc _ 2 x,Nat.mul_assoc _ 2 n,
      show j+↑(d+1 : Nat)=j+1+(d:Int) by omega]
    omega

end Jumps
#print axioms Jumps.lap
#print axioms Jumps.meeting
#print axioms Jumps.edge
#print axioms Jumps.telescope
