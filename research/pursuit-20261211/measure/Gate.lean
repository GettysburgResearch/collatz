import OneBit
import Diagonal

/-!
A finite reverse-gap inequality. The witness uses length 4k and
the dyadic comparison with exponent 7k. Its absence is sandwiched
between two uniform first-arrival bounds measured in shortcut steps.
All arithmetic is over the natural numbers.
-/

namespace Gate
open Pointwise63.Atoms Fiber Decode Symbolic63.Horizon

def witness (x k : Nat) : Prop :=
  ∃ g : List Nat, ∃ y : Nat, Positive g ∧ g.length=4*k ∧ y%2=1 ∧
      2^g.sum*y=3^g.length*x+num g ∧ 2^g.sum ≤ 2^(7*k)*x

def clear (j k : Nat) : Prop := ∀ x, x%2=1 → x≤2^j → ¬ witness x k
def hit (x n : Nat) : Prop := ∃ t, t≤n ∧ run x t=1
def finish (j n : Nat) : Prop := ∀ x, 0<x → x≤2^j → hit x n

theorem positive {x : Nat} (hx : 0<x) (n : Nat) : 0<run x n := by
  induction n with
  | zero => exact hx
  | succ n ih => rw [run]; unfold T; split <;> omega

theorem make {x : Nat} (hx : 0<x) (n : Nat) :
    ∃ c, Path 1 x n (odds x n) (run x n) c := by
  induction n with
  | zero => exact ⟨0,Path.nil⟩
  | succ n ih =>
    obtain ⟨c,p⟩ := ih
    exact ⟨_,p.next (positive hx n) (by omega : run x n % 2≤1) (OneBit.branch _)⟩

theorem read {x n q y c : Nat} (p : Path 1 x n q y c) :
    run x n=y ∧ odds x n=q := by
  induction p with
  | nil => exact ⟨rfl,rfl⟩
  | @next i q y c z e _ _ b step ih =>
    obtain ⟨a,d⟩ := ih
    rw [run,odds,a,d]
    rcases (show e=0 ∨ e=1 by omega) with rfl|rfl <;>
       simp at step <;> unfold T <;> split <;> omega

theorem through (x t : Nat) : odds x t ≤ t := by
  induction t with
  | zero => simp [odds]
  | succ t ih => rw [odds]; omega

theorem add (x t n : Nat) :
    run x (t+n) = run (run x t) n ∧
    odds x (t+n) = odds x t + odds (run x t) n := by
  induction n with
  | zero => simp [run,odds]
  | succ n ih =>
    rw [← Nat.add_assoc,run,run,odds,odds,ih.1,ih.2,Nat.add_assoc]
    exact ⟨rfl,rfl⟩

theorem coast {x : Nat} (hx : 0<x) :
    ∃ n, run x n%2=1 ∧ odds x n=0 ∧ 2^n≤x := by
  induction x using Nat.strongRecOn with
  | ind x ih =>
    by_cases e : x%2=1
    · exact ⟨0,e,rfl,by simp; omega⟩
    have u : run x 1=x/2 := by simp [run,T,show x%2=0 by omega]
    have v : odds x 1=0 := by simp [odds,run,show x%2=0 by omega]
    obtain ⟨t,h,p,d⟩ := ih (x/2) (by omega) (by omega)
    exact ⟨1+t,by rw [(add _ _ _).1,u,h],by rw [(add _ _ _).2,u,v,p],
      by rw [Nat.pow_add];omega⟩

theorem endpoint {x : Nat} (hx : 0<x) (q : Nat) :
    ∃ n, run x n%2=1 ∧ odds x n=q := by
  induction q with
  | zero =>
    obtain ⟨t,a,b,_⟩ := coast hx
    exact ⟨t,a,b⟩
  | succ q ih =>
    obtain ⟨n,h,e⟩ := ih
    obtain ⟨t,a,b,_⟩ := coast (positive hx (n+1))
    refine ⟨n+1+t,by rw [(add _ _ _).1,a],?_⟩
    rw [(add _ _ _).2,odds,b,h,e,Nat.add_zero]

private theorem excursion {x n : Nat} (hx : 0<x)
    (h : ∀ i, i<n → run x i≠1) {k : Nat} (q : odds x n=4*k) :
    2^n ≤ 2^(7*k)*x := by
  have a := OneBit.expansion x n (fun i hi =>
    by have := h i hi; have := positive hx i; omega)
  rw [q] at a
  have b : (2^n)^4 ≤ (2^(7*k)*x)^4 := by
    rw [Nat.mul_pow,← Nat.pow_mul,← Nat.pow_mul,Nat.mul_comm n 4,
        show 7*k*4=7*(4*k) by omega]
    exact Nat.le_trans (Nat.le_mul_of_pos_right _ (Nat.pow_pos (positive hx n))) a
  exact (Nat.pow_le_pow_iff_left (by decide : 4≠0)).mp b

theorem long {x k : Nat} (o : x%2=1) (hk : 0<k) (h : ¬witness x k)
    {j : Nat} (size : x≤2^j) : hit x (8*k+j) := by
  have hx : 0<x := by omega
  obtain ⟨n,p,q⟩ := endpoint hx (4*k)
  have pn : 0<n := by have := through x n;omega
  obtain ⟨c,r⟩ := make hx n
  have bd := Diagonal.scale r
  have u : 2^n≤2^(8*k+j) := by
    rw [q] at bd
    apply Nat.le_trans (Nat.le_mul_of_pos_right _ (positive hx n))
    apply Nat.le_trans bd
    rw [show 8*k=2*(4*k) by omega, Nat.pow_add, Nat.pow_mul 2 2]
    exact Nat.mul_le_mul_left _ size
  have l : n≤8*k+j := (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp u
  by_cases a : ∃ i, i<n ∧ run x i=1
  · obtain ⟨i,b,d⟩ := a
    exact ⟨i,by omega,d⟩
  obtain ⟨g,hg⟩ := Decode.encode r
  have gs := (Parity.first_bit r hg pn).mp o
  have gq := hg.2.1
  have gc : c=num g := by simpa [gs] using hg.2.2.2
  exact False.elim (h ⟨g,run x n,hg.1,gq.trans q,p,by rw [gs,gq,← gc,affine r],
      by rw [gs]; exact excursion hx (fun i hi e => a ⟨i,hi,e⟩) q⟩)



theorem alternating (t : Nat) :
    (run 1 t=1 ∧ 2*odds 1 t=t) ∨ (run 1 t=2 ∧ 2*odds 1 t=t+1) := by
  induction t with
  | zero => simp [run,odds]
  | succ t ih =>
    rw [run,odds]
    rcases ih with ⟨h,q⟩ | ⟨h,q⟩ <;> rw [h] <;> simp [T] <;> omega

private theorem strict {k p r : Nat} (hk : 0<k) (hp : p≤k) (e : p+r=4*k) :
    2^(7*k) < 3^p*2^(2*r) := by
  have d : 2^(2*p)<3^p*2^k := by
    by_cases a : p=0
    · rw [a,Nat.pow_zero,Nat.one_mul]
      exact Nat.pow_lt_pow_right (by decide) hk
    · rw [Nat.two_mul,Nat.pow_add]
      exact Nat.lt_of_lt_of_le
        (Nat.mul_lt_mul_of_pos_right (Nat.pow_lt_pow_left (by decide : 2<3) a)
          (Nat.two_pow_pos _)) (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) hp))
  apply Nat.lt_of_mul_lt_mul_right (a:=2^(2*p))
  rw [Nat.mul_assoc,← Nat.pow_add 2 (2*r),
      show 2*r+2*p=k+7*k by omega, Nat.pow_add 2 k,← Nat.mul_assoc,
      Nat.mul_comm (2^(7*k)) (2^(2*p))]
  exact Nat.mul_lt_mul_of_pos_right d (Nat.two_pow_pos _)

theorem short {x k : Nat} (hx : 0<x) (hk : 0<k) (h : hit x k) :
    ¬ witness x k := by
  rintro ⟨g,y,gp,gl,o,a,b⟩
  obtain ⟨t,tk,one⟩ := h
  obtain ⟨r,q⟩ := read (LocalHit.realize hx (by omega) g gp a)
  rw [gl] at q
  have tn : t≤g.sum := by have := through x g.sum; omega
  obtain ⟨m,em⟩ := Nat.exists_eq_add_of_le tn
  rw [em] at r q b
  rw [(add _ _ _).1,one] at r
  rw [(add _ _ _).2,one] at q
  have u : 2*odds 1 m=m := by rcases alternating m with e|e <;> omega
  obtain ⟨c,pc⟩ := make hx t
  have l := affine pc
  rw [one,Nat.mul_one] at l
  have lt := strict hk (Nat.le_trans (through x t) tk) q
  have d := Nat.mul_lt_mul_of_pos_right lt hx
  have f : 3^odds x t*x ≤ 2^t := by omega
  have z : 2^(7*k)*x<2^(t+m) := by
    rw [Nat.pow_add]
    apply Nat.lt_of_lt_of_le d
    rw [u,Nat.mul_right_comm]
    exact Nat.mul_le_mul_right _ f
  omega

theorem compare {j k : Nat} (hk : 0<k) :
    (finish j k → clear j k) ∧
    (clear j k → finish j (8*k+2*j)) := by
  constructor
  · intro a x o size
    have h : 0<x := by omega
    exact short h hk (a x h size)
  · intro a x h size
    obtain ⟨r,o,z,lo⟩ := coast h
    have rj := (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp (Nat.le_trans lo size)
    have e : run x r≤x := by
      obtain ⟨_,p⟩ := make h r
      have q := Diagonal.scale p
      rw [z,Nat.pow_zero,Nat.one_mul] at q
      exact Nat.le_trans (Nat.le_mul_of_pos_left _ (Nat.two_pow_pos _)) q
    obtain ⟨t,ht,u⟩ := long o hk (a _ o (Nat.le_trans e size)) (Nat.le_trans e size)
    exact ⟨r+t,by omega,by rw [(add _ _ _).1,u]⟩

theorem uniform :
    (∃ C, 0<C ∧ ∀ j, finish j (C*(j+1))) ↔
    (∃ C, 0<C ∧ ∀ j, clear j (C*(j+1))) := by
  constructor
  · rintro ⟨C,p,a⟩
    exact ⟨C,p,fun j => (compare (Nat.mul_pos p (by omega))).1 (a j)⟩
  · rintro ⟨C,p,a⟩
    refine ⟨8*C+2,by omega,?_⟩
    intro j x hx b
    obtain ⟨t,ht,e⟩ := (compare (Nat.mul_pos p (by omega))).2 (a j) x hx b
    exact ⟨t,by rw [Nat.add_mul, Nat.mul_assoc];omega,e⟩



private theorem finite (h : ∀ x, 0<x → ∃ t, run x t=1) (b : Nat) :
    ∃ k, 0<k ∧ ∀ x, 0<x → x≤b → hit x k := by
  induction b with
  | zero => exact ⟨1,by decide,fun x p q => False.elim (by omega)⟩
  | succ b ih =>
    obtain ⟨m,p,q⟩ := ih
    obtain ⟨t,e⟩ := h (b+1) (by omega)
    refine ⟨m+t,by omega,?_⟩
    intro x hx xl
    by_cases f : x=b+1
    · exact ⟨t,by omega,by rw [f,e]⟩
    · obtain ⟨s,a,d⟩ := q x hx (by omega)
      exact ⟨s,by omega,d⟩

theorem all :
    (∀ x, 0<x → ∃ t, run x t=1) ↔ ∀ j, ∃ k, 0<k ∧ clear j k := by
  constructor
  · intro h j
    obtain ⟨k,hk,f⟩ := finite h (2^j)
    exact ⟨k,hk,(compare hk).1 f⟩
  · intro h x hx
    obtain ⟨k,hk,c⟩ := h x
    obtain ⟨s,_,d⟩ := (compare hk).2 c x hx (Nat.le_of_lt Nat.lt_two_pow_self)
    exact ⟨s,d⟩

theorem finite_bounds {j k x : Nat} {g : List Nat} {y : Nat}
    (size : x≤2^j) (o : x%2=1) (pos : Positive g) (len : g.length=4*k)
    (endOdd : y%2=1) (rel : 2^g.sum*y=3^g.length*x+num g)
    (small : 2^g.sum ≤ 2^(7*k)*x) : g.sum≤7*k+j ∧ y≤2^(8*k+j) := by
  constructor
  · apply (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp
    rw [Nat.pow_add]
    exact Nat.le_trans small (Nat.mul_le_mul_left _ size)
  · have d := Diagonal.scale (LocalHit.realize (by omega) (by omega) g pos rel)
    rw [len] at d
    rw [Nat.pow_add,show 8*k=2*(4*k) by omega,Nat.pow_mul]
    exact Nat.le_trans (Nat.le_mul_of_pos_left _ (Nat.two_pow_pos _))
      (Nat.le_trans d (Nat.mul_le_mul_left _ size))

end Gate

#print axioms Gate.long
#print axioms Gate.short
#print axioms Gate.compare
#print axioms Gate.uniform
#print axioms Gate.all
#print axioms Gate.finite_bounds
