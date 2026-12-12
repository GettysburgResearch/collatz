import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Words for the uphill map. The letter false is A and true is B.
Each word has a binary source class and a ternary target class.
-/

namespace GrowthCode

def Run : List Bool → ℕ → ℕ → Prop
  | [], x, y => x = y
  | false::w, x, y => ∃ v, x = 2*v ∧ Run w (3*v) y
  | true::w, x, y => ∃ v, x = 8*v+7 ∧ Run w (9*v+8) y

def p : List Bool → ℕ
  | [] => 0
  | false::w => p w + 1
  | true::w => p w + 3

def q : List Bool → ℕ
  | [] => 0
  | false::w => q w + 1
  | true::w => q w + 2

def C : List Bool → ℕ
  | [] => 0
  | false::w => 2*C w
  | true::w => 3^q w + 8*C w

theorem prime (i j : ℕ) : Nat.Coprime (2^i) (3^j) :=
  ((show Nat.Coprime 2 3 by decide).pow_left i).pow_right j

theorem equation (w : List Bool) (x y : ℕ) :
    Run w x y ↔ 2^p w*y = 3^q w*x + C w := by
  induction w generalizing x y with
  | nil => simp [Run,p,q,C,eq_comm]
  | cons b w ih =>
    cases b
    · simp only [Run,p,q,C,pow_add]
      constructor
      · rintro ⟨v,rfl,h⟩
        nlinarith only [(ih _ _).mp h]
      · intro e
        have h : 2 ∣ 3^(q w+1)*x := by
          refine (Nat.dvd_add_iff_left (Nat.dvd_mul_right 2 (C w))).mpr ?_
          rw [pow_add,← e]
          exact ⟨2^p w*y, by ring⟩
        obtain ⟨v,hv⟩ := (prime 1 (q w+1)).dvd_of_dvd_mul_left h
        refine ⟨v,hv,(ih _ _).mpr ?_⟩
        rw [hv] at e
        apply Nat.eq_of_mul_eq_mul_left (show 0 < 2 by decide)
        nlinarith only [e]
    · simp only [Run,p,q,C,pow_add]
      constructor
      · rintro ⟨v,rfl,h⟩
        nlinarith only [(ih _ _).mp h]
      · intro e
        have h : 8 ∣ 3^q w*(9*x+1) := by
          refine (Nat.dvd_add_iff_left (Nat.dvd_mul_right 8 (C w))).mpr ?_
          exact ⟨2^p w*y, by nlinarith only [e]⟩
        have h8 : 8 ∣ 9*x+1 := (prime 3 (q w)).dvd_of_dvd_mul_left h
        obtain ⟨v,hv⟩ : ∃ v, x = 8*v+7 := ⟨x/8,by omega⟩
        refine ⟨v,hv,(ih _ _).mpr ?_⟩
        rw [hv] at e
        apply Nat.eq_of_mul_eq_mul_left (show 0 < 8 by decide)
        nlinarith only [e]

theorem append (w v : List Bool) (x z : ℕ) :
    Run (w++v) x z ↔ ∃ y, Run w x y ∧ Run v y z := by
  induction w generalizing x with
  | nil => simp [Run]
  | cons b w ih =>
    cases b <;> simp only [List.cons_append,Run,ih]
    all_goals
      constructor
      · rintro ⟨r,hr,y,hy,hz⟩
        exact ⟨y,⟨r,hr,hy⟩,hz⟩
      · rintro ⟨y,⟨r,hr,hy⟩,hz⟩
        exact ⟨r,hr,y,hy,hz⟩

theorem bounds (w : List Bool) : C w + 2^p w ≤ 3^q w := by
  induction w with
  | nil => simp [C,p,q]
  | cons b w ih =>
    cases b <;> simp only [C,p,q,pow_add] <;> norm_num <;> omega

theorem small {w : List Bool} {r d : ℕ} (h : Run w r d) (hr : r < 2^p w) :
    d < 3^q w := by
  have e := (equation _ _ _).mp h
  have hp : 0 < 2^p w := Nat.pow_pos (by decide)
  have h₁ := Nat.mul_le_mul_left (3^q w) (show r+1 ≤ 2^p w by omega)
  apply Nat.lt_of_mul_lt_mul_left (a := 2^p w)
  nlinarith [bounds w]

private theorem separate {w : List Bool} {r d x y : ℕ}
    (h : Run w r d) (g : Run w x y) : 2^p w ∣ x-r := by
  refine (prime (p w) (q w)).dvd_of_dvd_mul_left ?_
  refine ⟨y-d, ?_⟩
  rw [Nat.mul_sub_left_distrib,Nat.mul_sub_left_distrib,(equation _ _ _).mp h,
      (equation _ _ _).mp g]
  omega

theorem progression {w : List Bool} {r d : ℕ} (h : Run w r d) (hr : r < 2^p w)
    (x y : ℕ) :
    Run w x y ↔ ∃ t, x = r + 2^p w*t ∧ y = d + 3^q w*t := by
  constructor
  · intro g
    have le : r ≤ x := by
      by_contra hn
      have := Nat.le_of_dvd (show 0 < r-x by omega) (separate g h)
      omega
    obtain ⟨t,ht⟩ := separate h g
    have ht' : x = r + 2^p w*t := by omega
    refine ⟨t,ht',?_⟩
    have e := (equation _ _ _).mp g
    rw [ht'] at e
    apply Nat.eq_of_mul_eq_mul_left (show 0 < 2^p w from Nat.pow_pos (by decide))
    nlinarith only [e,(equation _ _ _).mp h]
  · rintro ⟨t,rfl,rfl⟩
    apply (equation _ _ _).mpr
    nlinarith only [(equation _ _ _).mp h]

private theorem solve (a b i : ℕ) (ha : a%2=1) :
    ∃ r < 2^i, 2^i ∣ a*r+b := by
  induction i with
  | zero => exact ⟨0,by decide,one_dvd _⟩
  | succ i ih =>
    rcases ih with ⟨r,hr,t,ht⟩
    rw [pow_succ]
    by_cases he : t%2=0
    · obtain ⟨s,hs⟩ : ∃ s, t=2*s := ⟨t/2,by omega⟩
      exact ⟨r,by omega,s,by rw [ht,hs]; ring⟩
    · obtain ⟨s,hs⟩ : ∃ s, t+a=2*s := ⟨(t+a)/2,by omega⟩
      refine ⟨r+2^i,by omega,s,?_⟩
      calc
        a*(r+2^i)+b = a*r+b+2^i*a := by ring
        _ = 2^i*(t+a) := by rw [ht]; ring
        _ = _ := by rw [hs]; ring

theorem exists_packet (w : List Bool) :
    ∃ r d, r < 2^p w ∧ d < 3^q w ∧ Run w r d := by
  have odd : 3^q w%2=1 := by rw [Nat.pow_mod]; simp
  obtain ⟨r,hr,d,hd⟩ := solve (3^q w) (C w) (p w) odd
  have h := (equation _ _ _).mpr hd.symm
  exact ⟨r,d,hr,small h hr,h⟩

theorem join {w v : List Bool} {r d u e : ℕ}
    (h : Run w r d) (hr : r < 2^p w) (g : Run v u e) (hu : u < 2^p v)
    (R z : ℕ) :
    (∃ x < 2^(p w+R), Run (w++v) x z) ↔
    ∃ t < 2^R, (d+3^q w*t)%2^p v = u ∧
        z = e + 3^q v*((d+3^q w*t)/2^p v) := by
  have hpos : 0 < 2^p v := Nat.pow_pos (by decide)
  rw [pow_add]
  constructor
  · rintro ⟨x,hx,hxz⟩
    obtain ⟨y,hxy,hyz⟩ := (append _ _ _ _).mp hxz
    obtain ⟨t,ht,hd⟩ := (progression h hr x y).mp hxy
    obtain ⟨k,hk,he⟩ := (progression g hu y z).mp hyz
    have lt : t < 2^R := Nat.lt_of_mul_lt_mul_left (a := 2^p w) (by omega)
    refine ⟨t,lt,?_⟩
    rw [← hd,hk,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hu,
      Nat.add_mul_div_left _ _ hpos,Nat.div_eq_of_lt hu,Nat.zero_add]
    exact ⟨rfl,he⟩
  · rintro ⟨t,ht,hu',hz⟩
    refine ⟨r+2^p w*t,?_,(append _ _ _ _).mpr ?_⟩
    · have := Nat.mul_le_mul_left (2^p w) (show t+1 ≤ 2^R by omega)
      rw [Nat.mul_add,Nat.mul_one] at this
      omega
    · refine ⟨d+3^q w*t,(progression h hr _ _).mpr ⟨t,rfl,rfl⟩,?_⟩
      apply (progression g hu _ _).mpr
      refine ⟨(d+3^q w*t)/2^p v,?_,hz⟩
      rw [← hu']
      exact (Nat.mod_add_div _ _).symm

private theorem invert {a m inv : ℕ} (h : inv*a%m = 1%m) (d t : ℕ) :
    (inv*(d+a*t))%m = (inv*d+t)%m := by
  rw [Nat.mul_add,← Nat.mul_assoc,Nat.add_mod,
    Nat.mul_mod (inv*a) t,h,← Nat.mul_mod 1 t,one_mul,← Nat.add_mod]

theorem probe {a m inv u : ℕ} (h : inv*a%m = 1%m) (hu : u<m) (d t : ℕ) :
    (d+a*t)%m=u ↔ (inv*d+t)%m = inv*u%m := by
  rw [← invert h]
  constructor
  · intro he
    rw [← Nat.mul_mod_mod inv,he]
  · intro he
    have h' : a*inv%m=1%m := by rw [Nat.mul_comm]; exact h
    have j (x : ℕ) : a*(inv*x%m)%m=x%m := by
      rw [Nat.mul_mod_mod,←Nat.mul_assoc,Nat.mul_mod,h',← Nat.mul_mod 1 x,one_mul]
    rw [← j,he,j,Nat.mod_eq_of_lt hu]

theorem bucket {R Q m t d u : ℕ} (h : (d+t)%m=u%m)
    (ht : t<R) (hq : R*Q ∣ m) :
    d/R%Q=u/R%Q ∨ (d/R+1)%Q=u/R%Q := by
  have eq : (d+t)/R%Q=u/R%Q := by
    have he := congrArg (fun n => n%(R*Q)) h
    simp only [Nat.mod_mod_of_dvd _ hq] at he
    rw [← Nat.mod_mul_right_div_self,he,Nat.mod_mul_right_div_self]
  rw [Nat.add_div (show 0 < R by omega),Nat.div_eq_of_lt ht,Nat.add_zero] at eq
  split at eq
  · exact Or.inr eq
  · exact Or.inl eq

#print axioms GrowthCode.exists_packet
#print axioms GrowthCode.join
#print axioms GrowthCode.probe
#print axioms GrowthCode.bucket

end GrowthCode
