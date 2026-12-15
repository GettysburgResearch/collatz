import Branch

/-!
Finite arithmetic in AUXSCALES.md. Each word is chronological.
The signed sum and the alternating walk use pairs of words.
The measure, entropy and Fourier estimates remain written proofs.
-/

namespace Collatz.Gaps.Auxiliary

open Branch

abbrev Word := List Bool

def Cong (M x y : Int) : Prop := x % M = y % M

private theorem add {M x y a b : Int} (h : Cong M x y) (g : Cong M a b) :
    Cong M (x+a) (y+b) := by
  unfold Cong at *
  rw [Int.add_emod, Int.add_emod y, h, g]

private theorem sub {M x y a b : Int} (h : Cong M x y) (g : Cong M a b) :
    Cong M (x-a) (y-b) := by
  unfold Cong at *
  rw [Int.sub_emod, Int.sub_emod y, h, g]

private theorem mul {M x y : Int} (a : Int) (h : Cong M x y) :
    Cong M (a*x) (a*y) := by
  unfold Cong at *
  rw [Int.mul_emod, Int.mul_emod a y, h]

private theorem cancel {M x y a b : Int} (g : Cong M (b*a) 1)
    (k : Nat) (h : Cong M (a^k*x) (a^k*y)) : Cong M x y := by
  induction k with
  | zero => simpa using h
  | succ k ih =>
    apply ih
    rw [Int.pow_succ,Int.mul_comm (a^k) a,Int.mul_assoc,Int.mul_assoc] at h
    have h' := mul b h
    simp only [← Int.mul_assoc b a] at h'
    have ga := mul (a^k*x) g
    have gb := mul (a^k*y) g
    rw [Int.mul_comm,Int.mul_one] at ga gb
    unfold Cong at *
    exact ga.symm.trans (h'.trans gb)

private theorem two {M : Int} (h : M%2=1) : Cong M ((M/2+1)*2) 1 := by
  have g : (M/2+1)*2=1+M := by omega
  unfold Cong
  rw [g,show 1+M=1+M*1 by simp,Int.add_mul_emod_self_left]

private theorem three {M : Int} (h : M%3≠0) :
    ∃ b, Cong M (b*3) 1 := by
  by_cases g : M%3=1
  · refine ⟨(2*M+1)/3,?_⟩
    unfold Cong
    rw [show (2*M+1)/3*3=1+M*2 by omega,Int.add_mul_emod_self_left]
  · refine ⟨(M+1)/3,?_⟩
    unfold Cong
    rw [show (M+1)/3*3=1+M*1 by omega,Int.add_mul_emod_self_left]

def Edge (M : Int) (m p : Nat) (u v : Int) (w : Word) : Prop :=
  w.length=m ∧ q w=p ∧ Cong M (2^m*v) (3^p*u+B w)

theorem start (x m : Nat) :
    (2:Int)^m * iter x m = 3^q (word x m) * (x:Int) + B (word x m) := by
  have h := congrArg (fun t : Nat => (t:Int)) (affine x m)
  simpa using h

theorem actual (M : Int) (x m : Nat) :
    Edge M m (q (word x m)) ((x:Int)%M) ((iter x m:Int)%M) (word x m) := by
  refine ⟨Branch.length x m,rfl,?_⟩
  have h : Cong M ((iter x m:Int)%M) (iter x m) := Int.emod_emod _ M
  have g : Cong M ((x:Int)%M) x := Int.emod_emod _ M
  have h' := mul ((2:Int)^m) h
  have g' := add (mul ((3:Int)^q (word x m)) g)
    (show Cong M (B (word x m)) (B (word x m)) by unfold Cong; rfl)
  rw [start] at h'
  unfold Cong at *
  exact h'.trans g'.symm

theorem forward {M u v v' : Int} {m p : Nat} {w : Word}
    (h : M%2=1) (f : Edge M m p u v w) (g : Edge M m p u v' w) :
    Cong M v v' :=
  cancel (two h) m (Eq.trans f.2.2 (Eq.symm g.2.2))

theorem backward {M u u' v : Int} {m p : Nat} {w : Word}
    (h : M%3≠0) (f : Edge M m p u v w) (g : Edge M m p u' v w) :
    Cong M u u' := by
  obtain ⟨b, hb⟩ := three h
  apply cancel hb p
  have h₀ : Cong M (3^p*u+B w) (3^p*u'+B w) := Eq.trans (Eq.symm f.2.2) g.2.2
  simpa using sub h₀ (show Cong M (B w) (B w) by unfold Cong; rfl)

def signed : List (Word × Word) → Int
  | [] => 0
  | (w,z)::l => (B w : Int) - B z + signed l

inductive Walk (M : Int) (m p : Nat) : Int → Int → List (Word × Word) → Prop
  | nil (u : Int) : Walk M m p u u []
  | step {u v t y : Int} {w z : Word} {l : List (Word × Word)}
      (f : Edge M m p u v w) (g : Edge M m p t v z) (r : Walk M m p t y l) :
      Walk M m p u y ((w,z)::l)

theorem endpoint {M u y : Int} {m p : Nat} {l : List (Word × Word)}
    (h : Walk M m p u y l) : Cong M (signed l) (3^p*(y-u)) := by
  induction h with
  | nil u => simp [signed,Cong]
  | @step u v t y w z l f g _ ih =>
    have hc : Cong M (3^p*t+B z) (3^p*u+B w) := Eq.trans (Eq.symm g.2.2) f.2.2
    have h₂ := sub hc (show Cong M (3^p*u+B z) (3^p*u+B z) by unfold Cong; rfl)
    rw [show 3^p*t+(B z:Int)-(3^p*u+B z)=3^p*(t-u) by rw [Int.mul_sub]; omega,
        show 3^p*u+(B w:Int)-(3^p*u+B z)=B w-(B z:Int) by omega] at h₂
    have ha : Cong M ((B w:Int)-B z) (3^p*(t-u)) := Eq.symm h₂
    have hz := add ha ih
    rw [← Int.mul_add,show t-u+(y-t)=y-u by omega] at hz
    exact hz

theorem endpoint_unique {M u y y' : Int} {m p : Nat}
    {l l' : List (Word × Word)} (h : M%3≠0)
    (f : Walk M m p u y l) (g : Walk M m p u y' l')
    (e : Cong M (signed l) (signed l')) : Cong M y y' := by
  have a := endpoint f
  have b := endpoint g
  obtain ⟨c,hc⟩ := three h
  have t := cancel hc p (x := y-u) (y := y'-u)
    (Eq.trans (Eq.symm a) (Eq.trans e b))
  simpa using add t (show Cong M u u by unfold Cong; rfl)

/-- Independent starting integers for the signed sum test in (3). -/
abbrev Samples := List (Nat × Nat)

def paths (m : Nat) (l : Samples) : List (Word × Word) :=
  l.map (fun p => (word p.1 m, word p.2 m))

def total (f : Nat → Nat) : Samples → Int
  | [] => 0
  | (x,y)::l => (f x : Int) - f y + total f l

def common (m p : Nat) (l : Samples) : Prop :=
  ∀ (x y : Nat), (x,y) ∈ l → q (word x m)=p ∧ q (word y m)=p

theorem formula {m p : Nat} {l : Samples} (h : common m p l) :
    (2:Int)^m*total (fun x => iter x m) l =
           (3:Int)^p*total id l + signed (paths m l) := by
  induction l with
  | nil => simp [paths,signed,total]
  | cons a l ih =>
    rcases a with ⟨x,y⟩
    obtain ⟨hx,hy⟩ := h x y (by simp)
    have e := ih (fun u v hu => h u v (by simp [hu]))
    simp only [paths,List.map_cons,signed,total,id,Int.mul_add,Int.mul_sub]
    unfold paths at e
    rw [start,start,hx,hy]
    omega

private theorem two_pow (m : Nat) : (2:Int)^m%3≠0 := by
  induction m with
  | zero => decide
  | succ m ih =>
    rw [Int.pow_succ,Int.mul_emod]
    omega

theorem equal_offsets {m p : Nat} {l k : Samples} (h : common m p l)
    (g : common m p k) (e : signed (paths m l) = signed (paths m k)) :
    Cong (2^m) (total id l) (total id k) := by
  obtain ⟨b,hb⟩ := three (two_pow m)
  apply cancel hb p
  have a := formula h
  have c := formula g
  have t : Cong (2^m) ((2:Int)^m*total (fun x => iter x m) l)
      ((2:Int)^m*total (fun x => iter x m) k) := by
    unfold Cong
    rw [Int.mul_emod_right,Int.mul_emod_right]
  rw [a,c,e] at t
  simpa using sub t (show Cong (2^m) (signed (paths m k)) (signed (paths m k))
      by unfold Cong; rfl)

private theorem divide {x y d : Int} (e : Cong d x y) (h : x/d=y/d) :
    x=y := by
  calc
    x = x%d + d*(x/d) := (Int.emod_add_mul_ediv x d).symm
    _ = y%d + d*(y/d) := by rw [show x%d=y%d from e,h]
    _ = y := Int.emod_add_mul_ediv y d

/-- The modular target and two integer quotients fix the signed source sum. -/
theorem lifts {M : Int} {m p : Nat} {l k : Samples} (h : common m p l)
    (g : common m p k) (e : Cong M (signed (paths m l)) (signed (paths m k)))
    (d : signed (paths m l)/M=signed (paths m k)/M)
    (s : total id l/2^m=total id k/2^m) : total id l=total id k :=
  divide (equal_offsets h g (divide e d)) s

end Collatz.Gaps.Auxiliary
