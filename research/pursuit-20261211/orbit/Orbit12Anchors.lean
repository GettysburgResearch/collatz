import Orbit12Clocks

/-!
Arithmetic behind the integer offsets in ANCHORS.md. The assumptions
on an offset state a weaker upper bound than (3), in integer form.
-/

namespace Orbit12.Anchors

open Orbit12.Clocks

variable {A U w : Word} {b x y z δ : Int} {d : Nat}

/-- The restriction on the *last* letter makes the offset nonzero
when the source is divisible by the relevant power of three. -/
theorem last_odd (h : hits (A++[true]) x y) : ∃ r : Int, 2*y = 3*r+1 := by
  induction A generalizing x with
  | nil =>
    simp [hits] at h
    exact ⟨x,h⟩
  | cons a A ih =>
    cases a
    · obtain ⟨u,_,hu⟩ := h
      exact ih hu
    · obtain ⟨u,_,hu⟩ := h
      exact ih hu

theorem small_cycle (h : hits A x y) (hx : x=1 ∨ x=2) : y=1 ∨ y=2 := by
  induction A generalizing x with
  | nil =>
    have : x=y := h
    omega
  | cons a A ih =>
    cases a
    · obtain ⟨u,hu,hh⟩ := h
      exact ih hh (by omega)
    · obtain ⟨u,hu,hh⟩ := h
      exact ih hh (by omega)

theorem min_correction (A : Word) (hq : 0 < wt A) :
    (3:Int)^wt A ≤ 3 * num A := by
  induction A with
  | nil => simp [wt] at hq
  | cons a A ih =>
    have := num_nonneg A
    cases a
    · have := ih hq
      rw [wt,num]
      omega
    · rw [wt,num,Int.pow_succ]
      omega

theorem shadow_offset
    (hl : U.length = w.length+d) (hc : wt U = wt w)
    (ht : hits w x y) (hu : hits U z y) :
    (3:Int)^wt w * (z-2^d*x) = 2^d*num w-num U := by
  have h := formula ht
  have g := formula hu
  rw [hl, Int.pow_add, hc] at g
  grind

theorem exact_tie
    (hl : U.length = w.length) (hc : wt U = wt w)
    (ht : hits w x y) (hu : hits U z y)
    (low : -(3:Int)^wt w < num w-num U)
    (high : num w-num U < (3:Int)^wt w) : U=w ∧ z=x := by
  have eq := shadow_offset (d:=0) hl hc ht hu
  simp at eq
  have hpos : 0 < (3:Int)^wt w := Int.pow_pos (by decide)
  have ez : z=x := by
    by_cases h : x<z
    · have t := Int.mul_le_mul_of_nonneg_left (show 1≤z-x by omega) (Int.le_of_lt hpos)
      rw [Int.mul_one] at t
      omega
    by_cases g : z<x
    · have t := Int.mul_le_mul_of_nonneg_left (show z-x≤ -1 by omega) (Int.le_of_lt hpos)
      rw [Int.mul_neg,Int.mul_one] at t
      omega
    omega
  rw [ez] at eq
  simp at eq
  exact ⟨decode _ _ hl hc (by omega),ez⟩

/-- At a divisible trit anchor, peel off the large ordinary multiple.
The unshifted offset is itself a positive reachable integer. -/
theorem anchor
    (h : hits (A++[true]) b (2^d*x + δ))
    (hx : (3:Int)^wt (A++[true]) ∣ x)
    (hn : 0 ≤ δ) :
    ∃ b₀ : Int, 0 < b₀ ∧ hits (A++[true]) b₀ δ := by
  obtain ⟨t,ht⟩ := hx
  obtain ⟨r,hr⟩ := last_odd h
  have hpos : 0 < δ := by
    rw [ht,wt_append,wt,wt,Int.pow_succ] at hr
    have : 2 * δ = 3 * (r-2*2^d*3^wt A*t)+1 := by grind
    omega
  apply realize _ _ hpos
  have hf := formula h
  rw [ht] at hf
  exact ⟨b-2^(A++[true]).length*2^d*t,by grind⟩

theorem gain_bound
    (h : hits (A++[true]) b δ) (hb : 0 < b)
    (hi : 8*(δ+1) ≤ 9*2^d) :
    8*(3:Int)^wt (A++[true]) ≤ 3*2^(A++[true]).length*2^d := by
  have hf := formula h
  have hn := num_nonneg (A++[true])
  have hp : 0 < (2:Int)^(A++[true]).length := Int.pow_pos (by decide)
  have hq : 0 < (3:Int)^wt (A++[true]) := Int.pow_pos (by decide)
  by_cases hsmall : b≤2
  · obtain ⟨r,hr⟩ := last_odd h
    have := small_cycle h (by omega)
    have he : δ=2 := by omega
    rw [he] at hf
    have h4 : 4 ≤ (2:Int)^d := by
      cases d with
      | zero => rw [Int.pow_zero] at hi; omega
      | succ d =>
        cases d with
        | zero => rw [Int.pow_one] at hi; omega
        | succ d =>
          have : 0 < (2:Int)^d := Int.pow_pos (by decide)
          rw [Int.pow_succ, Int.pow_succ]
          omega
    have h1 := Int.mul_le_mul_of_nonneg_left (show 1 ≤ b by omega) (Int.le_of_lt hq)
    have h2 := Int.mul_le_mul_of_nonneg_left h4 (Int.le_of_lt hp)
    have h3 := min_correction (A++[true]) (by simp [wt_append,wt])
    rw [Int.mul_one] at h1
    rw [Int.mul_assoc]
    omega
  · have h1 := Int.mul_le_mul_of_nonneg_left (show 3 ≤ b by omega) (Int.le_of_lt hq)
    have h2 := Int.mul_le_mul_of_nonneg_left hi (Int.le_of_lt hp)
    grind

theorem physical_gap
    (h : hits (A++[true]) b (2^d*x + δ))
    (hx : (3:Int)^wt (A++[true]) ∣ x) (hp : 0 < x)
    (hn : 0 ≤ δ) (hi : 8*(δ+1) ≤ 9*2^d) :
    8*x+3 ≤ 3*b := by
  obtain ⟨b₀,hb₀,h₀⟩ := anchor h hx hn
  have hh := gain_bound h₀ hb₀ hi
  have h1 := Int.mul_le_mul_of_nonneg_right hh (Int.le_of_lt hp)
  have h2 := formula h
  have h3 := formula h₀
  have hq : 0 < (3:Int)^wt (A++[true]) := Int.pow_pos (by decide)
  have h4 := Int.mul_le_mul_of_nonneg_left (show 1 ≤ b₀ by omega) (Int.le_of_lt hq)
  apply Int.le_of_mul_le_mul_left (a := (3:Int)^wt (A++[true]))
  · grind
  · omega

#print axioms exact_tie
#print axioms anchor
#print axioms gain_bound
#print axioms physical_gap

end Orbit12.Anchors
