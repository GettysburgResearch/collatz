import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Endpoint comparison for arbitrary inverse Syracuse paths.
Each gap is the total number of divisions by two after the odd numerator.
-/

namespace InverseMinimum

def Path : List ℕ → ℕ → ℕ → Prop
  | [], x, t => x = t
  | g::w, x, t => 0 < g ∧ ∃ y, 2^g*y = 3*x+1 ∧ Path w y t

def mass (w : List ℕ) := 3^w.length

def cost : List ℕ → ℕ
  | [] => 1
  | g::w => mass w + 2^g*cost w

/-- Every suffix has cost at most seven times its mass. -/
def Admitted : List ℕ → Prop
  | [] => True
  | g::w => (g=1 ∨ g=2) ∧ cost (g::w) ≤ 7*mass (g::w) ∧ Admitted w

def StartsLight : List ℕ → Prop
  | [] => True
  | g::_ => g=1

def Separated : List ℕ → Prop
  | [] => True
  | g::w => (g=1 ∨ (g=2 ∧ StartsLight w)) ∧ Separated w

theorem mass_cons (g : ℕ) (w : List ℕ) : mass (g::w) = 3*mass w := by
  simp [mass,pow_succ,Nat.mul_comm]

theorem mass_pos (w : List ℕ) : 0 < mass w := Nat.pow_pos (by decide)

theorem admissible {w : List ℕ} (h : Separated w) :
    Admitted w ∧ cost w ≤ 7*mass w ∧ (StartsLight w → cost w ≤ 5*mass w) := by
  induction w with
  | nil => simp [mass,cost,Admitted]
  | cons g w ih =>
    obtain ⟨hg,hs⟩ := h
    obtain ⟨ha,hb,hc⟩ := ih hs
    rcases hg with rfl | ⟨rfl,hd⟩
    · simp only [Admitted,StartsLight,cost,mass_cons]
      norm_num
      exact ⟨⟨by omega,ha⟩,by omega,by omega⟩
    · have := hc hd
      simp only [Admitted,StartsLight,cost,mass_cons]
      norm_num
      exact ⟨⟨by omega,ha⟩,by omega⟩

theorem budget {w : List ℕ} {x t : ℕ} (h : Path w x t) :
    w.length ≤ w.sum ∧ mass w ≤ cost w ∧ (w.length < w.sum → mass w < cost w) := by
  induction w generalizing x with
  | nil => simp [mass,cost]
  | cons g w ih =>
    obtain ⟨hg,y,_,hy⟩ := h
    obtain ⟨hl,hb,hs⟩ := ih hy
    have hp := mass_pos w
    simp only [List.length_cons,List.sum_cons,cost,mass_cons]
    by_cases he : g = 1
    · subst g
      norm_num
      exact ⟨by omega,by omega,fun h' => by have := hs (by omega); omega⟩
    · have h2 : 4 ≤ 2^g := Nat.pow_le_pow_right (show 0 < (2 : ℕ) by decide) (show 2≤g by omega)
      have := Nat.mul_le_mul_right (cost w) h2
      exact ⟨by omega,by omega,by omega⟩

theorem affine {w : List ℕ} {x t : ℕ} (h : Path w x t) :
    mass w*x + cost w = 2^w.sum*(t+1) := by
  induction w generalizing x with
  | nil => simp [mass,cost,show x=t from h]
  | cons g w ih =>
    obtain ⟨_,y,he,hy⟩ := h
    simp only [cost,mass_cons,List.sum_cons,pow_add]
    calc
      _ = mass w*(3*x+1) + 2^g*cost w := by ring
      _ = 2^g*(mass w*y+cost w) := by rw [← he]; ring
      _ = _ := by rw [ih hy]; ring

private theorem strict {w v : List ℕ} {x z t i d : ℕ}
    (hx : Path w x t) (hz : Path v z t) (len : v.length=w.length)
    (he : v.sum=w.sum+i) (hd : z=2^i*x+d) (hs : w.length<v.sum) :
    mass w*(d+1) < 2^i*cost w := by
  have hm : mass v=mass w := by unfold mass;rw [len]
  have b := (budget hz).2.2 (by omega)
  have e := affine hz
  rw [he,Nat.add_comm w.sum,pow_add,Nat.mul_assoc,← affine hx,hd,hm] at e
  rw [hm] at b
  nlinarith only [e,b]

private theorem even_prod {i : ℕ} (hi : 0<i) (x : ℕ) : 2 ∣ 2^i*x := by
  cases i with
  | zero => omega
  | succ i => exact ⟨2^i*x,by rw [pow_succ];ring⟩

/-- If the next comparison has lag k and correction d, the preceding
comparison has lag i and correction c. This records all integer arithmetic. -/
private theorem transition {g h x z y r k d : ℕ}
    (hg : g=1 ∨ g=2) (hh : 0<h)
    (ex : 2^g*y=3*x+1) (ez : 2^h*r=3*z+1)
    (hr : r=2^k*y+d) (hk : k=0 → d=0) :
    ∃ i c, k+h=i+g ∧ z=2^i*x+c ∧ 3*c+1=2^h*d+2^i := by
  have le : g ≤ k+h := by
    by_contra hn
    have hk' : k=0 := by omega
    have hg' : g=2 := by omega
    have hh' : h=1 := by omega
    simp [hk',hk hk'] at hr
    rw [hg'] at ex
    rw [hh',hr] at ez
    norm_num at ex ez
    omega
  let i := k+h-g
  have hi : k+h=i+g := by unfold i;omega
  have hp : 0 < 2^i := Nat.pow_pos (by decide)
  have e : 3*z+1 = 2^i*(3*x+1)+2^h*d := by
    rw [←ez,hr,Nat.mul_add,←Nat.mul_assoc,←pow_add,Nat.add_comm h k,hi,pow_add,
        Nat.mul_assoc,ex]
  have hu : 2^i*x ≤ z := by nlinarith [Nat.zero_le (2^h*d)]
  obtain ⟨c,hc⟩ := Nat.exists_eq_add_of_le hu
  exact ⟨i,c,hi,hc,by rw [hc] at e; nlinarith only [e]⟩

/-- The same statement can be applied at every cut by taking the suffixes. -/
theorem compare {w v : List ℕ} {x z t : ℕ}
    (hw : Admitted w) (hx : Path w x t) (hz : Path v z t)
    (len : v.length=w.length) :
    ∃ k d, v.sum=w.sum+k ∧ z=2^k*x+d ∧
      (k=0 → v=w ∧ d=0) ∧ (k=1 → d≠3) ∧
      (0<k → d%2=1 ∧ mass w*(d+1)<2^k*cost w) := by
  induction w generalizing v x z with
  | nil =>
    have hv : v=[] := List.eq_nil_of_length_eq_zero len
    subst v
    exact ⟨0,0,by simp,by simp [show x=t from hx,show z=t from hz],by simp,
      by simp,by simp⟩
  | cons g w ih =>
    cases v with
    | nil => simp at len
    | cons h v =>
      obtain ⟨hg,hb,hw'⟩ := hw
      obtain ⟨_,y,ex,px⟩ := hx
      obtain ⟨hh,r,ez,pz⟩ := hz
      have pl : v.length=w.length := by simpa using len
      obtain ⟨k,d,he,hr,hzero,hone,hpos⟩ := ih hw' px pz pl
      obtain ⟨i,c,hi,hc,ec⟩ := transition hg hh ex ez hr (fun hk => (hzero hk).2)
      have total : (h::v).sum=(g::w).sum+i := by simp only [List.sum_cons]; omega
      have p1 : Path (g::w) x t := ⟨by omega,y,ex,px⟩
      have p2 : Path (h::v) z t := ⟨hh,r,ez,pz⟩
      have hlen := (budget px).1
      have limit := strict p1 p2 len total hc
      refine ⟨i,c,total,hc,?_,?_,?_⟩
      · intro ih0
        by_cases hk : k=0
        · obtain ⟨hv,hd⟩ := hzero hk
          have hhg : h=g := by omega
          rw [ih0,hd] at ec
          simp at ec
          exact ⟨by rw [hv,hhg],by omega⟩
        · have eg : g=2 := by omega
          have eh : h=1 := by omega
          have ek : k=1 := by omega
          have b := limit (by simp only [List.length_cons,List.sum_cons]; omega)
          rw [ih0] at ec b
          rw [eh] at ec
          norm_num at ec b
          have hlt : c+1<7 := Nat.lt_of_mul_lt_mul_left (a := mass (g::w))
            (by rw [Nat.mul_comm _ 7];exact lt_of_lt_of_le b hb)
          have := (hpos (by omega)).1
          have := hone ek
          omega
      · intro ei ec3
        rw [ec3,ei] at ec
        by_cases hk : k=0
        · rw [(hzero hk).2] at ec;norm_num at ec
        · have := (hpos (by omega)).1
          have eh : h=1 ∨ h=2 := by omega
          rcases eh with rfl | rfl <;> norm_num at ec <;> omega
      · intro epos
        have ev := even_prod hh d
        have ev' := even_prod epos 1
        rw [Nat.mul_one] at ev'
        exact ⟨by omega,limit (by simp only [List.length_cons,List.sum_cons]; omega)⟩

theorem seven {w : List ℕ} (hw : Admitted w) : cost w ≤ 7*mass w := by
  cases w with
  | nil => decide
  | cons a v => exact hw.2.1

theorem addOne {w : List ℕ} (hw : Admitted w) : Admitted (1::w) := by
  refine ⟨Or.inl rfl,?_,hw⟩
  have := seven hw
  simp only [cost,mass_cons,pow_one]
  omega

theorem addPair {w : List ℕ} (hw : Admitted w) : Admitted (2::1::w) := by
  refine ⟨Or.inr rfl,?_,addOne hw⟩
  have := seven hw
  simp only [cost,mass_cons]
  norm_num
  omega

/-- Two consecutive gaps equal to two are allowed in this larger language. -/
theorem addDouble {w : List ℕ} (hw : Admitted w) :
    Admitted (2::2::1::1::1::w) := by
  refine ⟨Or.inr rfl,?_,addPair (addOne (addOne hw))⟩
  have := seven hw
  simp only [cost,mass_cons]
  norm_num
  omega

theorem distinct {w v : List ℕ} {x z t : ℕ}
    (hw : Admitted w) (hx : Path w x t) (hz : Path v z t)
    (len : v.length=w.length) (hne : v ≠ w) :
    ∃ k d, 0 < k ∧ v.sum=w.sum+k ∧ z=2^k*x+d ∧ d%2=1 ∧
      d+2 ≤ 7*2^k ∧ (StartsLight w → d+2 ≤ 5*2^k) ∧ (k=1 → d≠3) := by
  obtain ⟨k,d,he,hz',hk,hd,hpos⟩ := compare hw hx hz len
  have hb : 0<k := Nat.pos_of_ne_zero (fun h => hne (hk h).1)
  obtain ⟨odd,b⟩ := hpos hb
  have lim (M : ℕ) (hm : cost w ≤ M*mass w) : d+2 ≤ M*2^k := by
    have hlt : d+1 < M*2^k := Nat.lt_of_mul_lt_mul_left (a := mass w)
      (calc
        _ < _ := b
        _ ≤ 2^k*(M*mass w) := Nat.mul_le_mul_left _ hm
        _ = _ := by ring)
    omega
  refine ⟨k,d,hb,he,hz',odd,lim 7 (seven hw),?_,hd⟩
  intro h
  apply lim
  cases w with
  | nil => decide
  | cons a w =>
    have : a=1 := h
    subst a
    have := seven hw.2.2
    simp only [cost,mass_cons,pow_one]
    omega

theorem minimum {w v : List ℕ} {x z t : ℕ}
    (hw : Admitted w) (hx : Path w x t) (hz : Path v z t)
    (len : v.length=w.length) :
    (v=w ∧ z=x) ∨ (w.sum<v.sum ∧ 2*x+1 ≤ z) := by
  by_cases he : v=w
  · subst v
    obtain ⟨k,d,hk,hd,hh,_⟩ := compare hw hx hz rfl
    have hk' : k=0 := by omega
    rw [hk',(hh hk').2] at hd
    exact Or.inl ⟨rfl,by simpa using hd⟩
  · obtain ⟨k,d,hk,hs,hd,ho,_⟩ := distinct hw hx hz len he
    have ht : 2 ≤ 2^k := Nat.pow_le_pow_right (show 0 < (2:ℕ) by decide)
      (show 1 ≤ k from hk)
    have := Nat.mul_le_mul_right x ht
    exact Or.inr ⟨by omega,by omega⟩

theorem separated_minimum {w v : List ℕ} {x z t : ℕ}
    (hw : Separated w) (hx : Path w x t) (hz : Path v z t)
    (len : v.length=w.length) :
    (v=w ∧ z=x) ∨ (w.sum<v.sum ∧ 2*x+1 ≤ z) :=
  minimum (admissible hw).1 hx hz len

/-! A larger cutoff need not preserve minimality, even without three twos in a row. -/
namespace Example

def x : ℕ := 33303149360112675116285945
def z : ℕ := 16651574680056337558142975
def t : ℕ := 218958700672862089089325265249
def w : List ℕ := [2,1,2,1,2,1,2,1,2,1,2,1,2,1,2,2,1,2,2,1,2,1,2,1,1,2,1,1,1,2,1,1,1,2,1,1,2,1,1,1,1,1,1,2,2,1,2,1,1,1,1,1,2,1,2,2,1,1,1,1,1]
def v : List ℕ := [1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,2,1,1,1,1,1,1,1,1,1,4,1,1,1,1,1,1,1,3,1,3,1,1,3,1,2,1,2,1,1,2,1,1,1,2,1,2,4,5]

def Check : List ℕ → ℕ → ℕ → Bool
  | [], n, m => n == m
  | g::u, n, m => decide (0 < g) && (3*n+1) % 2^g == 0 &&
      Check u ((3*n+1)/2^g) m

theorem sound {u : List ℕ} {n m : ℕ} (h : Check u n m = true) : Path u n m := by
  induction u generalizing n with
  | nil => simpa [Check,Path] using h
  | cons g u ih =>
    simp only [Check,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at h
    exact ⟨h.1.1,_,Nat.mul_div_cancel' (Nat.dvd_iff_mod_eq_zero.mpr h.1.2),ih h.2⟩

def Loose : List ℕ → Bool
  | [] => true
  | g::u => (g == 1 || g == 2) && decide (1000 * cost (g::u) ≤ 7001 * mass (g::u))
      && Loose u

def AvoidTriple : List ℕ → Bool
  | [] => true
  | g::u => !(g == 2 && u.take 2 == [2,2]) && AvoidTriple u

set_option maxRecDepth 8192 in
set_option maxHeartbeats 1000000 in
theorem failure :
    Path w x t ∧ Path v z t ∧ v.length=w.length ∧ v.sum<w.sum ∧
    0<z ∧ z<x ∧ Loose w = true ∧ AvoidTriple w = true := by
  refine ⟨sound ?_,sound ?_,?_⟩ <;> decide +kernel

end Example

#print axioms InverseMinimum.compare
#print axioms InverseMinimum.addDouble
#print axioms InverseMinimum.distinct
#print axioms InverseMinimum.separated_minimum
#print axioms InverseMinimum.Example.failure
end InverseMinimum
