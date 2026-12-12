import PrefixWindow

/-!
A polynomial cutoff for the final nonalternating one.  The first
argument in PrefixWindow searched a whole period modulo 3^q.
Here it suffices to find an even numerator by binary truncation.
-/

namespace PolynomialCut
open BoundaryCollision PrefixWindow

lemma negative (D s v d z : ℕ) (hD : D%2=1) (h9 : D%9=0)
    (hd : 0<d) (hs : 2*d≤D) (hc : d%3≠0 ∨ 3*d<D) (he : D*v+d=2^s*z) :
    2^s ≤ d*(D+3)^(count v s+1) := by
  induction s generalizing v d z with
  | zero =>
      rw [pow_zero]
      exact Nat.mul_pos hd (by positivity)
  | succ s ih =>
      rw [pow_succ,show 2^s*2*z=2*(2^s*z) by ring] at he
      have hp : d%2=v%2 := by
        have hr : D*v%2=v%2 := by rw [Nat.mul_mod,hD,one_mul,Nat.mod_mod]
        omega
      rw [count]
      rcases Nat.mod_two_eq_zero_or_one v with h|h
      · have hh : 2*T v=v := by unfold T; split <;> omega
        have h0 : 2*(D*T v)=D*v := by rw [←mul_assoc,mul_comm 2 D,mul_assoc,hh]
        have he' : D*T v+d/2=2^s*z := by omega
        have h' := ih (T v) (d/2) z (by omega) (by omega) (.inr (by omega)) he'
        rw [pow_succ 2,h,add_zero]
        calc
          _ ≤ d/2*(D+3)^(count (T v) s+1)*2 := Nat.mul_le_mul_right 2 h'
          _ = _ := by rw [mul_right_comm,show d/2*2=d by omega]
      · have hh : 2*T v=3*v+1 := by unfold T; split <;> omega
        have h0 : 2*(D*T v)=3*(D*v)+D := by
          rw [←mul_assoc,mul_comm 2 D,mul_assoc,hh]; ring
        have h1 : 2^s*(3*z)=3*(2^s*z) := by ring
        rw [pow_succ 2,h]
        by_cases h3 : D<3*d
        · have he' : D*T v+(3*d-D)/2=2^s*(3*z) := by omega
          have h' := ih (T v) ((3*d-D)/2) (3*z) (by omega) (by omega) (.inr (by omega)) he'
          calc
            _ ≤ (3*d-D)/2*(D+3)^(count (T v) s+1)*2 := Nat.mul_le_mul_right 2 h'
            _ ≤ d*(D+3)^(count (T v) s+1+1) := by
              rw [mul_right_comm]
              exact Nat.mul_le_mul (by omega) (Nat.pow_le_pow_right (by omega) (by omega))
        · have he' : D*T v=(D-3*d)/2+2^s*(3*z) := by omega
          have hne : D≠3*d := by
            intro heq
            rw [heq] at h9 hc
            have hdd : 3∣d := Nat.dvd_of_mul_dvd_mul_left (by decide : 0<3) (Nat.dvd_iff_mod_eq_zero.mpr h9)
            have hz := Nat.mod_eq_zero_of_dvd hdd
            omega
          have hpos : 3*d<D := by omega
          have h' := PrefixRigidity.numerator D hD s (T v) ((D-3*d)/2) (3*z)
            (by omega) he'
          calc
            _ ≤ (D+3)^(count (T v) s)*((D-3*d)/2)*2 := Nat.mul_le_mul_right 2 h'
            _ ≤ (D+3)^(count (T v) s+1) := by
              rw [mul_assoc,pow_succ _ (count (T v) s)]
              exact Nat.mul_le_mul_left _ (by omega)
            _ ≤ d*(D+3)^(count (T v) s+1+1) :=
              (Nat.pow_le_pow_right (by omega : D+3>0) (by omega : count (T v) s+1 ≤ count (T v) s+1+1)).trans
                (Nat.le_mul_of_pos_left _ hd)

def good (v s R : ℕ) := ∀ j ≤ s, count (v/2^j) (s-j) ≤ R

lemma shift {v s R : ℕ} (h : good v s R) (j t : ℕ) (ht : j+t ≤ s) :
    good (v/2^j) t R := by
  intro i hi
  rw [Nat.div_div_eq_div_mul,← pow_add]
  exact (count_mono _ (by omega : t-i ≤ s-(j+i))).trans (h _ (by omega))

lemma deficit (D s v b z R : ℕ) (hD : D%2=1) (h9 : D%9=0)
    (hb : b<D) (hc : b%3≠0) (he : D*v+b=2^s*z) (h : good v s R) :
    2^s ≤ (D-b)*(D+3)^(R+2) := by
  induction s generalizing v b with
  | zero => rw [pow_zero]; exact Nat.mul_pos (by omega) (by positivity)
  | succ s ih =>
      rw [pow_succ,show 2^s*2*z=2*(2^s*z) by ring] at he
      have hp : b%2=v%2 := by
        have hr : D*v%2=v%2 := by rw [Nat.mul_mod,hD,one_mul,Nat.mod_mod]
        omega
      rw [pow_succ 2]
      rcases Nat.mod_two_eq_zero_or_one v with h0|h0
      · have h1 : 2*(D*(v/2))=D*v := by
          rw [←mul_assoc, mul_comm 2 D, mul_assoc, show 2*(v/2)=v by omega]
        have hb2 : 0<b/2 := by
          by_contra! hlt
          have he0 : b=0 := by omega
          simp [he0] at hc
        have h' := negative D s (v/2) (b/2) z hD h9 hb2 (by omega)
          (.inl (by omega)) (by omega)
        have hcnt : count (v/2) s≤R := by
          simpa using shift h 1 s (by omega) 0 (by omega)
        calc
          _ ≤ b/2*(D+3)^(count (v/2) s+1)*2 := Nat.mul_le_mul_right 2 h'
          _ ≤ (D+3)^(R+2) := by
            rw [mul_right_comm, pow_succ _ (R+1), mul_comm ((D+3)^(R+1))]
            exact Nat.mul_le_mul (by omega) (Nat.pow_le_pow_right (by omega) (by omega))
          _ ≤ _ := Nat.le_mul_of_pos_left _ (by omega)
      · have heq : 2*(D*(v/2))+D=D*v := by
          calc
            _ = D*(2*(v/2)+1) := by ring
            _ = _ := by rw [show 2*(v/2)+1=v by omega]
        have hc' : (b+D)/2%3≠0 := by omega
        have h' := ih (v/2) ((b+D)/2) (by omega) hc' (by omega)
          (by simpa using shift h 1 s (by omega))
        calc
          _ ≤ (D-(b+D)/2)*(D+3)^(R+2)*2 := Nat.mul_le_mul_right 2 h'
          _ = _ := by rw [mul_right_comm, show (D-(b+D)/2)*2=D-b by omega]

lemma carry (u j i A D : ℕ) (ha : A<2^j) (hn : A%3≠0)
    (hm : D%3=0) (hi : 2^(j+i) ∣ D*u+A) :
    ∃ b z : ℕ, b<D ∧ b%3≠0 ∧ D*(u/2^j)+b=2^i*z := by
  have he : D*u+A=2^j*(D*(u/2^j))+(D*(u%2^j)+A) := by
    calc
      _ = D * (u%2^j+2^j*(u/2^j)) + A := by rw [Nat.mod_add_div]
      _ = _ := by ring
  rw [pow_add,he] at hi
  have hd : 2^j ∣ D*(u%2^j)+A :=
    (Nat.dvd_add_iff_right (dvd_mul_right _ _)).mpr ((dvd_mul_right _ _).trans hi)
  obtain ⟨b,hb⟩ := hd
  have hb' : b%3≠0 := by
    intro h
    have e := congrArg (fun v : ℕ => v%3) hb
    rw [Nat.add_mod,Nat.mul_mod D,hm,Nat.mul_mod (2^j) b,h] at e
    simp [hn] at e
  have hD : 0<D := by
    by_contra! h; have hz : D=0 := by omega
    simp only [hz,zero_mul,zero_add] at hb
    exact ha.not_ge (by rw [hb];exact Nat.le_mul_of_pos_right _ (by omega))
  have hb2 : b<D+1 := by
    apply (Nat.mul_lt_mul_left (by positivity : 0<2^j)).mp
    rw [← hb,mul_add,mul_one,mul_comm (2^j) D]
    exact Nat.add_lt_add (Nat.mul_lt_mul_of_pos_left (Nat.mod_lt _ (by positivity)) hD) ha
  rw [hb,← mul_add] at hi
  obtain ⟨z,hz⟩ := Nat.dvd_of_mul_dvd_mul_left (by positivity : 0<2^j) hi
  exact ⟨b,z,by omega,hb',hz⟩

lemma block (R q u i p : ℕ) (hu : u%2=1) (hp : 0<p) (hpi : p ≤ i)
    (h1 : count u p=q) (h2 : count u i=q) (hq : 2≤q) (h : good u i R) :
    i < p+2*q*(R+4) := by
  obtain ⟨A,ha,ha',hd⟩ := bridge u p i q hu hp hpi h1 h2
  let j := p+2*q
  by_cases hh : i≤j
  · unfold j at hh; nlinarith
  have h3 : 3^q+3 ≤ 2^(2*q) := by
    obtain ⟨r,hr⟩ := Nat.exists_eq_add_of_le hq
    rw [hr,pow_mul,pow_add 3,pow_add (2^2)]
    have hle := Nat.pow_le_pow_left (by decide : 3≤2^2) r
    have hp' := Nat.pow_pos (n:=r) (by decide : 0<3)
    norm_num at hle ⊢
    omega
  have heq : A<2^j := by
    unfold j; rw [pow_add]
    apply ha.trans_le
    rw [mul_comm]
    exact Nat.mul_le_mul_left _ (by omega)
  have hi : i=j+(i-j) := by omega
  have h9 : (3^q)%9=0 := Nat.mod_eq_zero_of_dvd (Nat.pow_dvd_pow 3 hq)
  have hodd : 3^q%2=1 := by
    have h' : 3^q ≡ 1^q [MOD 2] := (show 3 ≡ 1 [MOD 2] by decide).pow q
    simpa using (show 3^q%2=1^q%2 from h')
  have hd' : 2^(j+(i-j)) ∣ 3^q*u+A := by rw [← hi]; exact hd
  obtain ⟨b,z,hb,hb',hz⟩ := carry u j (i-j) A (3^q) heq ha' (by omega) hd'
  have H := deficit (3^q) (i-j) (u/2^j) b z R hodd h9 hb hb' hz (shift h j _ (by omega))
  have H1 : i-j < 2*q*(R+3) := by
    apply (Nat.pow_lt_pow_iff_right (by decide : 1<2)).mp
    rw [pow_mul 2 (2*q),pow_succ' _ (R+2)]
    exact H.trans_lt (Nat.mul_lt_mul_of_lt_of_le (by omega)
      (Nat.pow_le_pow_left h3 _) (by positivity))
  unfold j at H1 hh
  have he : i-(p+2*q)+(p+2*q)=i := by omega
  nlinarith only [he,H1]

def budget (R q : ℕ) := (R+4)*q*(q+1)

lemma bound (u R : ℕ) (hu : u%2=1) (hn : u%8≠5) (q i : ℕ)
    (h : good u i R) (hc : count u i ≤ q) : i ≤ budget R q := by
  induction q generalizing i with
  | zero =>
      cases i with
      | zero => omega
      | succ i => rw [count] at hc; omega
  | succ q ih =>
      by_cases hq : q=0
      · subst q
        apply (base u i hu hn hc).trans
        unfold budget; simp
      by_contra! hbig
      let p := budget R q+1
      have hp : 0<p := by unfold p; omega
      have diff : budget R (q+1) = budget R q+2*(q+1)*(R+4) := by
        unfold budget; ring
      have hi : p≤i := by unfold p; omega
      have hh : q<count u p := by
        by_contra! h'
        have hpref : good u p R := by simpa using shift h 0 p (by omega)
        have hi' := ih p hpref h'
        unfold p at hi'; omega
      have hm := count_mono u hi
      have h' := block R (q+1) u i p hu hp hi (by omega) (by omega) (by omega) h
      unfold p at h'
      omega

/-- A final odd digit that is not preceded by 10 is possible only up to a
cubic depth in the maximal prefix odd count. -/
theorem cubic (u R i : ℕ) (hu : u%2=1)
    (prefixes : ∀ j ≤ i, count (u/2^j) (i-j) ≤ R)
    (large : (R+4)*R*(R+1)<i) : u%8=5 := by
  by_contra hn
  have hc : count u i ≤ R := by simpa using prefixes 0 (by omega)
  exact (Nat.not_le_of_gt large) (bound u R hu hn R i prefixes hc)

end PolynomialCut
#print axioms PolynomialCut.cubic
