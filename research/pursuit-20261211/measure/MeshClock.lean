import Std

/-!
An odd denominator is kept fixed, even when it could be cancelled.
The first N parities at the positive representatives 1,...,2^N are fair.
The state at this date is a strict upper lift of the affine offset.
-/
namespace MeshClock

def step (D p : Nat) := if p%2=0 then p/2 else (3*p+D)/2

def walk (D p : Nat) : Nat → Nat
  | 0 => p
  | n+1 => step D (walk D p n)

def code (D p : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => 2*code D p n + walk D p n%2

def grade (D p : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => grade D p n + walk D p n%2

def carry (D p : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => 3^(walk D p n%2)*carry D p n + 2^n*(walk D p n%2)

theorem branch {D : Nat} (odd : D%2=1) (p : Nat) :
    2*step D p = 3^(p%2)*p + D*(p%2) := by
  rcases Nat.mod_two_eq_zero_or_one p with h|h <;> simp [step,h] <;> omega

theorem affine {D : Nat} (odd : D%2=1) (p n : Nat) :
    2^n*walk D p n = 3^grade D p n*p + D*carry D p n := by
  induction n with
  | zero => simp [walk, grade, carry]
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_assoc, walk, branch odd, grade, carry, Nat.pow_add]
    rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm (2^n), Nat.mul_assoc, ih]
    grind

theorem translate (D p n d : Nat) :
    code D (p+d*2^n) n = code D p n ∧
    walk D (p+d*2^n) n = walk D p n + 3^grade D p n*d := by
  induction n generalizing d with
  | zero => simp [walk, code, grade]
  | succ n ih =>
    rw [Nat.pow_succ,show d*(2^n*2)=d*2*2^n by ac_rfl]
    obtain ⟨c,e⟩ := ih (d*2)
    rw [← Nat.mul_assoc] at e
    rw [code, code, walk, walk, grade,c,e]
    let x := walk D p n
    let a := 3^grade D p n*d
    rw [Nat.pow_add]
    by_cases b : x%2=0
    · rw [show walk D p n%2=0 from b, Nat.pow_zero, Nat.mul_one]
      change 2*code D p n+(x+a*2)%2 = 2*code D p n+0 ∧
        step D (x+a*2) = step D x+a
      unfold step; split <;> omega
    · have f : walk D p n%2=1 := by change x%2=1;omega
      rw [f,Nat.pow_one,show 3^grade D p n*3*d=3*a by unfold a;ac_rfl]
      change 2*code D p n+(x+a*2)%2 = 2*code D p n+1 ∧
        step D (x+a*2) = step D x+3*a
      unfold step; split <;> omega

theorem flip (D p n : Nat) :
    code D (p+2^n) n=code D p n ∧
    walk D (p+2^n) n%2 + walk D p n%2 = 1 := by
  have h := translate D p n 1
  simp only [Nat.one_mul,Nat.mul_one] at h
  have a : 3^grade D p n%2=1 := by
    rw [Nat.pow_mod]; simp
  exact ⟨h.1,by rw [h.2]; omega⟩

private theorem pairSum (l : List Nat) (f g h : Nat → Nat)
    (p : ∀ i, f i+g i=h i) :
    (l.map f).sum + (l.map g).sum = (l.map h).sum := by
  induction l with
  | nil => simp
  | cons i l ih =>
    simp only [List.map_cons,List.sum_cons]
    have := p i
    omega

def sumAt (n : Nat) (f : Nat → Nat) :=
  ((List.range (2^n)).map (fun i => f (i+1))).sum

theorem pair (n : Nat) (f : Nat → Nat) :
    sumAt (n+1) f = sumAt n (fun p => f p+f (p+2^n)) := by
  unfold sumAt
  rw [Nat.pow_succ,Nat.mul_two,List.range_add,List.map_append,List.sum_append,List.map_map]
  apply pairSum
  intro i
  simp only [Function.comp_apply]
  rw [show 2^n+i+1=i+1+2^n by omega]

def allWords (g : Nat → Nat) : Nat → Nat
  | 0 => g 0
  | n+1 => allWords (fun j => g (2*j) + g (2*j+1)) n

theorem fair (D n : Nat) (g : Nat → Nat) :
    sumAt n (fun p => g (code D p n)) = allWords g n := by
  induction n generalizing g with
  | zero => rfl
  | succ n ih =>
    rw [pair,allWords,← ih]
    apply congrArg (sumAt n)
    funext p
    obtain ⟨h,a⟩ := flip D p n
    simp only [code,h]
    rcases Nat.mod_two_eq_zero_or_one (walk D p n) with t|t
    · rw [t,show walk D (p+2^n) n%2=1 by omega,Nat.add_zero]
    · rw [t,show walk D (p+2^n) n%2=0 by omega,Nat.add_zero (2 * code D p n),Nat.add_comm (g _)]

theorem grade_code (D p q n : Nat) (h : code D p n=code D q n) :
    grade D p n = grade D q n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [code,code] at h
    have t := ih (by omega)
    rw [grade,grade,t]
    omega

theorem weight (D n : Nat) :
    2*sumAt n (fun p => grade D p n) = n*2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pair]
    let h := fun p => grade D p n
    have v : (fun p => grade D p (n+1) + grade D (p+2^n) (n+1)) =
        fun p => h p+h p+1 := by
      funext p
      obtain ⟨_,a⟩ := flip D p n
      have e : grade D (p+2^n) n=grade D p n := by
        exact grade_code _ _ _ _ (flip D p n).1
      simp only [grade,e,h]; omega
    have add (f g : Nat → Nat) :
        sumAt n (fun i => f i+g i)=sumAt n f+sumAt n g :=
      (pairSum _ _ _ _ (fun _ => rfl)).symm
    have one : sumAt n (fun _ => 1) = 2^n := by
      simp [sumAt,List.map_const',List.sum_replicate_nat]
    rw [v,add,add,one,Nat.pow_succ,Nat.succ_mul n,Nat.mul_comm (2^n) 2,Nat.mul_left_comm n 2]
    unfold h
    omega


/-- With the signed level represented by a ratio u/v of powers of three,
    z/v is a lift of the offset (the offset denominator is 2^n).
    The lower edge is open. -/
def upper (n u v A z : Nat) :=
  (∃ t, 2^n*z=v*A+u*t) ∧ v*A<2^n*z ∧ 2^n*z≤v*A+u*2^n

theorem locate {p n j q u v a : Nat}
    (hp : 0<p) (hi : p≤2^n)
    (g : grade (3^j) p n=q)
    (e : 3^j=3^a*v) (f : 3^q=3^a*u) :
    ∃ z, walk (3^j) p n=3^a*z ∧ upper n u v (carry (3^j) p n) z := by
  have o : 3^j%2=1 := by rw [Nat.pow_mod];simp
  have r := affine o p n
  rw [g,f] at r
  have b : 2^n*walk (3^j) p n =
      3^a*(u*p+v*carry (3^j) p n) := by
    rw [r,Nat.mul_add,← Nat.mul_assoc,← Nat.mul_assoc,← e]
  have co : Nat.Coprime (3^a) (2^n) :=
     ((show Nat.Coprime 3 2 by decide).pow_left a).pow_right n
  have dvd : 3^a ∣ walk (3^j) p n :=
    co.dvd_of_dvd_mul_left ⟨_,b⟩
  obtain ⟨z,ez⟩ := dvd
  rw [ez,Nat.mul_left_comm] at b
  have r' := Nat.eq_of_mul_eq_mul_left (Nat.pow_pos (by decide)) b
  have up : 0<u := by
    have s : 0<3^a*u := f ▸ Nat.pow_pos (by decide)
    exact Nat.pos_of_mul_pos_left s
  have := Nat.mul_pos up hp
  have := Nat.mul_le_mul_left u hi
  exact ⟨z,ez,⟨p,by omega⟩,by omega,by omega⟩

theorem upper_unique {n u v A z w : Nat}
    (ou : u=3^j)
    (a : upper n u v A z) (b : upper n u v A w) : z=w := by
  have no {x y : Nat} (h : upper n u v A x)
      (k : upper n u v A y) (lt : x<y) : False := by
    obtain ⟨⟨c,ec⟩,_,_⟩ := h
    obtain ⟨⟨d,ed⟩,_,_⟩ := k
    have co : Nat.Coprime u (2^n) := by
      rw [ou]
      exact ((show Nat.Coprime 3 2 by decide).pow_left j).pow_right n
    have h' : u∣ 2^n*(y-x) := by
      rw [Nat.mul_sub, ed, ec,Nat.add_sub_add_left, ← Nat.mul_sub]
      exact Nat.dvd_mul_right _ _
    have lo := Nat.le_of_dvd (show 0<y-x by omega) (co.dvd_of_dvd_mul_left h')
    have := Nat.mul_le_mul_left (2^n) lo
    rw [Nat.mul_sub,Nat.mul_comm (2^n) u] at this
    have l := a
    have m := b
    unfold upper at *
    omega
  by_cases l : z<w
  · exact False.elim (no a b l)
  by_cases r : w<z
  · exact False.elim (no b a r)
  omega

end MeshClock
#print axioms MeshClock.affine
#print axioms MeshClock.fair
#print axioms MeshClock.weight
#print axioms MeshClock.locate
#print axioms MeshClock.upper_unique
