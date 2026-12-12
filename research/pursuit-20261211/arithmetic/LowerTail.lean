import Delay

/-! Detect repetition directly from a large deficit of odd
departures at the critical scale. No logarithms in the test. -/
namespace LowerTail
open Pointwise63.Atoms

private theorem prod_perm {l r : List Nat} (h : l.Perm r) : l.prod = r.prod := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap x y l =>
    simp only [List.prod_cons]
    ac_rfl
  | trans _ _ ih jh => exact ih.trans jh

private theorem prod_pos (l : List Nat) (p : ∀ x ∈ l, 0 < x) : 0 < l.prod := by
  induction l with
  | nil => decide
  | cons a l ih =>
    rw [List.prod_cons]
    exact Nat.mul_pos (p a (by simp)) (ih (fun y hy => p y (by simp [hy])))

theorem cost (l : List Nat) (p : ∀ x ∈ l, 0 < x) (d : l.Nodup) :
    (l.map (·+1)).prod ≤ (l.length+1)*l.prod := by
  by_cases e : l=[]
  · simp [e]
  let m := l.max e
  have hm : m ∈ l := List.max_mem e
  let r := l.erase m
  have h : l.Perm (m::r) := List.perm_cons_erase hm
  have le : l.length ≤ m := by
    have sub : l ⊆ (List.range m).map (·+1) := by
      intro x hx
      have a := p x hx
      have b : x ≤ m := List.le_max_of_mem hx
      exact List.mem_map.mpr ⟨x-1,List.mem_range.mpr (by omega),by omega⟩
    simpa using d.length_le_of_subset sub
  have hl : l.length = r.length+1 := h.length_eq
  have pl (x) (hx : x ∈ r) := p x (h.mem_iff.mpr (by simp [hx]))
  have smaller := cost r pl (List.Nodup.erase m d)
  rw [prod_perm (h.map (·+1)),prod_perm h,List.map_cons,
      List.prod_cons,List.prod_cons]
  calc
    _ ≤ (m+1)*((r.length+1)*r.prod) := Nat.mul_le_mul_left _ smaller
    _ = ((m+1)*l.length)*r.prod := by rw [hl,Nat.mul_assoc]
    _ ≤ ((l.length+1)*m)*r.prod := by
      apply Nat.mul_le_mul_right
      rw [Nat.add_mul, Nat.add_mul l.length, Nat.mul_comm m]
      omega
    _ = _ := Nat.mul_assoc ..
termination_by l.length
decreasing_by
  exact Nat.lt_of_succ_le (Nat.le_of_eq hl.symm)

def path (x : Nat) : Nat → List Nat
  | 0 => []
  | k+1 => run x k :: path x k

theorem len (x n : Nat) : (path x n).length = n := by
  induction n <;> simp_all [path]

theorem member (x n y : Nat) :
    y ∈ path x n ↔ ∃ i, i<n ∧ run x i=y := by
  induction n with
  | zero => simp [path]
  | succ n ih =>
    rw [path,List.mem_cons,ih]
    constructor
    · rintro (e|⟨i,h,g⟩)
      · exact ⟨n,by omega,e.symm⟩
      · exact ⟨i,by omega,g⟩
    · rintro ⟨i,h,g⟩
      by_cases a : i=n
      · subst i; exact Or.inl g.symm
      · exact Or.inr ⟨i,by omega,g⟩

theorem physical (x n : Nat) :
    2^n * run x n * (path x n).prod ≤
      3^odds x n * x * ((path x n).map (·+1)).prod := by
  induction n with
  | zero => simp [run,path,odds]
  | succ n ih =>
    let y := run x n
    have step : 2*T y ≤ 3^(y%2)*(y+1) := by
      rw [OneBit.branch,Nat.mul_add,Nat.mul_one]
      have := Nat.pow_pos (by decide : 0 < 3) (n:=y%2)
      omega
    rw [run,odds,path,Nat.pow_succ,Nat.pow_add,
        List.map_cons,List.prod_cons,List.prod_cons]
    calc
      _ = (2*T y)*(2^n*y*(path x n).prod) := by dsimp [y]; ac_rfl
      _ ≤ _ := Nat.mul_le_mul step ih
      _ = _ := by dsimp [y]; ac_rfl

theorem simple_bound (x n : Nat) (pos : 0 < x) (simple : (path x n).Nodup) :
    2^n * run x n ≤ 3^odds x n * x * (n+1) := by
  have p (y) (h : y ∈ path x n) : 0 < y := by
    obtain ⟨i,_,rfl⟩ := (member x n y).mp h
    exact Delay.positive x i pos
  have b := cost _ p simple
  rw [len] at b
  apply Nat.le_of_mul_le_mul_right _ (prod_pos _ p)
  rw [Nat.mul_assoc (3^odds x n*x)]
  exact Nat.le_trans (physical x n) (Nat.mul_le_mul_left _ b)

theorem repeated {x n : Nat} (pos : 0 < x)
    (scale : 3^n*x^2 ≤ 4*4^n)
    (tail : 4*(n+1)^2*3^(2*odds x n) < 3^n) :
    ∃ i j, i < j ∧ j < n ∧ run x i=run x j := by
  have fail : ¬ (path x n).Nodup := by
    intro d
    have b := simple_bound x n pos d
    have u := Nat.le_trans (Nat.le_mul_of_pos_right _ (Delay.positive x n pos)) b
    have h := Nat.pow_le_pow_left u 2
    rw [Nat.mul_pow,Nat.mul_pow,← Nat.pow_mul,Nat.mul_comm n,
        Nat.pow_mul,← Nat.pow_mul 3,Nat.mul_comm (odds x n)] at h
    have w : 3^n * 4^n ≤ 4*(n+1)^2*3^(2*odds x n)*4^n := by
      calc
        _ ≤ 3^n*(3^(2*odds x n)*x^2*(n+1)^2) := Nat.mul_le_mul_left _ h
        _ = (3^n*x^2)*(3^(2*odds x n)*(n+1)^2) := by ac_rfl
        _ ≤ _ := Nat.mul_le_mul_right _ scale
        _ = _ := by ac_rfl
    exact Nat.not_le_of_gt (Nat.mul_lt_mul_of_pos_right tail (by exact Nat.pow_pos (by decide))) w
  clear scale tail
  induction n with
  | zero => simp [path] at fail
  | succ n ih =>
    rw [path,List.nodup_cons] at fail
    by_cases h : run x n ∈ path x n
    · obtain ⟨i,hi,he⟩ := (member x n _).mp h
      exact ⟨i,n,hi,by omega,he⟩
    · obtain ⟨i,j,a,b,g⟩ := ih (fun d => fail ⟨h,d⟩)
      exact ⟨i,j,a,by omega,g⟩

end LowerTail

#print axioms LowerTail.cost
#print axioms LowerTail.physical
#print axioms LowerTail.simple_bound
#print axioms LowerTail.repeated

namespace LowerTail
open Pointwise63.Atoms

theorem cycle_bias {x p : Nat} (high : ∀ i, i<p → 1 < run x i)
    (pos : 0 < x) (cycle : run x p = x) :
    4*p ≤ 7*odds x p := by
  have h := OneBit.expansion x p high
  rw [cycle] at h
  have h' := Nat.le_of_mul_le_mul_right h (Nat.pow_pos pos)
  apply Nat.le_of_not_gt
  intro f
  exact Nat.not_le_of_gt (Nat.pow_lt_pow_right (by decide : 1<2) f) h'

-- At a replacement time with r steps remaining, d is a
-- nonnegative bound on minus the prefix sign, in the same units
-- as the requested deficit t. Here the height exponent h is integral.
theorem crossing {y h r t d : Nat} (pos : 0 < y) (small : y^4 ≤ 2^h)
    (low : (t:Int) + Delay.excess y r ≤ d) :
    7*t + Delay.spent y r ≤ 7*d + 2*h := by
  have e := (Delay.bounds (n:=r) pos small).1
  omega

theorem other_component {y h r t d : Nat} (pos : 0 < y)
    (small : y^4 ≤ 2^h) (miss : ∀ i, i<r → run y i ≠ 1)
    (low : (t:Int) + Delay.excess y r ≤ d) :
    7*t + r ≤ 7*d + 2*h := by
  have a := crossing pos small low
  have w : Delay.spent y r = r := by
    cases r with
    | zero => rfl
    | succ n => exact (Delay.survives_to_bound y n pos).mp (fun i hi => miss i (by omega))
  omega

theorem factor_two : (4:Nat)^7 < 3^9 := by decide

end LowerTail
#print axioms LowerTail.cycle_bias
#print axioms LowerTail.crossing
#print axioms LowerTail.other_component
#print axioms LowerTail.factor_two
