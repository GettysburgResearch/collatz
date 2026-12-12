import AllClocks

/-!
Factor any inverse word at a chosen ternary depth above a true
integer input. No valuation or real drift estimate is assumed.
-/
namespace TritCut

open Orbit12.Clocks AllClocks

variable {w u f b : Word} {x a y : Int} {N : Nat}

def chart (w u f : Word) (a h : Int) : Prop :=
  (3:Int)^wt f ∣ 2^f.length * (2^w.length*a + 2^u.length*h) - 2^w.length * num f

theorem expand (p : hits w x y) (a : Int) (h : Int) (u f : Word)
    (cnt : wt u = wt w + N) :
    (2:Int)^(f++u).length * (3^wt w*(x+3^N*h) + num w) -
        2^w.length * num (f++u) =
      3^wt u * (2^f.length * (2^w.length*a + 2^u.length*h) - 2^w.length * num f)
         + 2^f.length * 2^w.length * (2^u.length*y - (3^wt u*a + num u)) := by
  have eq := formula p
  rw [List.length_append, Int.pow_add, num_append, cnt, Int.pow_add]
  grind

theorem cancel_factor (k : Nat) (a b : Int) :
    (3:Int)^k * a ∣ 3^k * b ↔ a ∣ b := by
  constructor
  · rintro ⟨r,hr⟩
    refine ⟨r,?_⟩
    have pos : 0 < (3:Int)^k := Int.pow_pos (by decide)
    apply Int.eq_of_mul_eq_mul_left (Int.ne_of_gt pos)
    rw [hr, Int.mul_assoc]
  · rintro ⟨r,rfl⟩
    exact ⟨r,by rw [Int.mul_assoc]⟩

theorem exact_chart (p : hits w x y) (q : hits u a y)
    (cnt : wt u = wt w + N) (f : Word) (h : Int) :
    joint w (x+3^N*h) (f++u) ↔ chart w u f a h := by
  unfold joint chart
  rw [expand p a h u f cnt,formula q, Int.sub_self, Int.mul_zero, Int.add_zero,
      wt_append, Nat.add_comm, Int.pow_add]
  exact cancel_factor _ _ _

theorem factor (p : hits w x y) (hy : 0 < y) (cnt : wt u = wt w + N)
    (f : Word) (h : Int) :
    joint w (x+3^N*h) (f++u) ↔
      ∃ a, 0 < a ∧ hits u a y ∧ chart w u f a h := by
  constructor
  · intro ht
    have hd : (3:Int)^wt u ∣ 2^u.length*y-num u := by
      apply cancel_power (k := f.length+w.length)
      rw [Int.pow_add]
      unfold joint at ht
      rw [expand p 0 h u f cnt,wt_append,Int.pow_add] at ht
      obtain ⟨r,hr⟩ := ht
      refine ⟨3^wt f*r - (2^f.length * (2^w.length*0 + 2^u.length*h) -
                  2^w.length * num f),?_⟩
      grind
    obtain ⟨a,ha,q⟩ := realize u _ hy hd
    exact ⟨a,ha,q,(exact_chart p q cnt f h).mp ht⟩
  · rintro ⟨a,_,q,hc⟩
    exact (exact_chart p q cnt f h).mpr hc

theorem chart_class (r : chart w u f a x) (s : chart w u f a y) :
    (3:Int)^wt f ∣ x-y := by
  obtain ⟨i,hi⟩ := r
  obtain ⟨j,hj⟩ := s
  apply cancel_power (k := f.length+u.length)
  rw [Int.pow_add]
  exact ⟨i-j,by grind⟩

theorem chart_extend (b : Word) (h : Int) :
    chart (w++b) (u++b) f a h ↔ chart w u f a h := by
  unfold chart
  rw [List.length_append, List.length_append, Int.pow_add, Int.pow_add]
  constructor
  · rintro ⟨r,hr⟩
    apply cancel_power (k := b.length)
    exact ⟨r,by grind⟩
  · rintro ⟨r,hr⟩
    exact ⟨2^b.length*r,by grind⟩

theorem short (cnt : wt u ≤ wt w + N) (h : Int) :
    joint w (x+3^N*h) u ↔ joint w x u := by
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le cnt
  have eq : (3:Int)^wt w*3^N = 3^wt u*3^k := by
    rw [← Int.pow_add,hk,Int.pow_add]
  unfold joint
  constructor
  · rintro ⟨i,hi⟩
    refine ⟨i-2^u.length*3^k*h, ?_⟩
    grind
  · rintro ⟨i,hi⟩
    refine ⟨i+2^u.length*3^k*h, ?_⟩
    grind

#print axioms expand
#print axioms exact_chart
#print axioms factor
#print axioms chart_class
#print axioms chart_extend
#print axioms short

end TritCut
