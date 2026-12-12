import PrefixRigidity
import Mathlib.Data.Nat.ModEq

/-!
A finite version of the bounded-count rigidity theorem. The estimate
will use a common length for the gaps between successive odd ticks.
-/
namespace PrefixWindow
open BoundaryCollision

lemma jump (e : ℕ) :
    ∃ d : ℕ, 2^(2*3^e)=1+3^(e+1)*d ∧ d%3=1 := by
  induction e with
  | zero => exact ⟨1, by decide, by decide⟩
  | succ e ih =>
      obtain ⟨d,hd,hr⟩ := ih
      refine ⟨d+3*(3^e*d^2+3^(2*e)*d^3),?_, ?_⟩
      · rw [pow_succ 3 e, ← mul_assoc, pow_mul, hd, pow_succ 3 (e+1),
          pow_succ 3 e, mul_comm 2 e, pow_mul]
        ring
      · omega

lemma two_unit (j : ℕ) : 2^j%3 ≠ 0 := by
  induction j with
  | zero => decide
  | succ j ih => rw [pow_succ]; omega

lemma lift (m U V Y d : ℕ) (hm' : m%3=0)
    (hc : U ≡ V [MOD m]) (hu : U%3 ≠ 0)
    (hy : Y=1+m*d) (hd : d%3=1) :
    U ≡ V [MOD m*3] ∨ U*Y ≡ V [MOD m*3] ∨ U*Y*Y ≡ V [MOD m*3] := by
  let a := U/m
  let b := V/m
  let r := U%m
  have ha : U=r+m*a := (Nat.mod_add_div U m).symm
  have hb : V=r+m*b := by
    unfold r b
    rw [show U%m=V%m from hc, Nat.mod_add_div]
  have hu1 : U*Y=r+m*(a+U*d) := by rw [hy,mul_add,mul_one]; nth_rw 1 [ha]; ring
  have hu2 : U*Y*Y=r+m*(a+U*d+U*Y*d) := by
    calc
      _ = U*Y+m*(U*Y*d) := by nth_rw 2 [hy]; ring
      _ = _ := by rw [hu1]; ring
  have hd1 : U*d%3=U%3 := by rw [Nat.mul_mod,hd,mul_one,Nat.mod_mod]
  have hd2 : U*Y*d%3=U%3 := by
    have hY : Y%3=1 := by rw [hy,Nat.add_mod,Nat.mul_mod,hm']; simp
    rw [Nat.mul_mod _ d,hd,mul_one,Nat.mod_mod,Nat.mul_mod U Y,hY,mul_one,Nat.mod_mod]
  have cmp (s : ℕ) (h : s%3=b%3) : r+m*s ≡ V [MOD m*3] := by
    rw [hb]
    exact ((show s ≡ b [MOD 3] from h).mul_left' m).add_left r
  rcases (show a%3=b%3 ∨ (a+U*d)%3=b%3 ∨ (a+U*d+U*Y*d)%3=b%3 by
    rw [Nat.add_mod _ (U*Y*d),Nat.add_mod a (U*d),hd2,hd1]
    have : U%3=1 ∨ U%3=2 := by omega
    rcases this with h|h <;> rw [h] <;> omega) with h|h|h
  · left; exact ha ▸ cmp _ h
  · right; left; rw [hu1]; exact cmp _ h
  · right; right; rw [hu2]; exact cmp _ h

/-- A matching exponent in every full period. -/
theorem find (e A s : ℕ) (ha : A%3≠0) :
    ∃ j, s≤j ∧ j<s+2*3^e ∧ 2^j ≡ A [MOD 3^(e+1)] := by
  induction e with
  | zero =>
      have h := two_unit s
      have h' : 2^s%3=A%3 ∨ 2^s*2%3=A%3 := by omega
      rcases h' with h'|h'
      · exact ⟨s,le_rfl,by simp,h'⟩
      · exact ⟨s+1,by omega,by simp,by rw [pow_succ]; exact h'⟩
  | succ e ih =>
      obtain ⟨j,hj,hj',hc⟩ := ih
      obtain ⟨d,hY,hd⟩ := jump e
      have hl := lift (3^(e+1)) (2^j) A (2^(2*3^e)) d
        (by rw [pow_succ]; omega) hc (two_unit j) hY hd
      rw [pow_succ 3 (e+1)]
      rcases hl with h|h|h
      · exact ⟨j,hj,by rw [pow_succ]; omega,h⟩
      · exact ⟨j+2*3^e,by omega,by rw [pow_succ]; omega,by rw [pow_add 2]; exact h⟩
      · exact ⟨j+2*3^e+2*3^e,by omega,by rw [pow_succ]; omega,
          by rw [pow_add 2,pow_add 2]; exact h⟩


lemma split_count (u p j : ℕ) : count u (p+j) = count u p + count (T^[p] u) j := by
  induction p generalizing u with
  | zero => simp [count]
  | succ p ih =>
      rw [Nat.succ_add,count,ih,count,Function.iterate_succ_apply]
      omega

lemma count_mono (u : ℕ) {a b : ℕ} (h : a≤b) : count u a ≤ count u b := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le h
  rw [split_count]
  omega

lemma zero_count (v s : ℕ) (h : count v s = 0) : v=2^s*T^[s] v := by
  induction s generalizing v with
  | zero => simp
  | succ s ih =>
      rw [count] at h
      have ht : 2*T v=v := by unfold T; split <;> omega
      rw [Function.iterate_succ_apply,pow_succ',mul_assoc,← ih (T v) (by omega),ht]

lemma unroll (v s : ℕ) : ∃ A : ℕ,
    2^s*T^[s] v=3^(count v s)*v+A ∧
    A<3^(count v s)*2^s := by
  induction s generalizing v with
  | zero => exact ⟨0,by simp [count]⟩
  | succ s ih =>
      obtain ⟨A,ha,hb⟩ := ih (T v)
      let q := count (T v) s
      have hb' : A < 3^q*2^s := hb
      have eq : 2^(s+1)*T^[s+1] v = 3^q*(2*T v)+2*A := by
        rw [pow_succ',Function.iterate_succ_apply,mul_assoc,ha]
        unfold q; ring
      rw [count]
      rcases Nat.mod_two_eq_zero_or_one v with h|h
      · have ht : 2*T v=v := by unfold T; split <;> omega
        refine ⟨2*A,by rw [eq,h,ht,add_zero],?_⟩
        rw [h,add_zero,pow_succ 2,← mul_assoc]
        omega
      · have ht : 2*T v=3*v+1 := by unfold T; split <;> omega
        refine ⟨3^q+2*A,?_,?_⟩
        · rw [eq,ht,h,pow_succ 3]
          unfold q; ring
        · rw [h,pow_succ 3,pow_succ 2]
          have h' : 3^q ≤ 3^q * 2^s := Nat.le_mul_of_pos_right _ (by positivity)
          change 3^q+2*A < 3^q*3*(2^s*2)
          linarith

lemma unit_iter {v : ℕ} (hv : v%3 ≠ 0) (s : ℕ) : (T^[s] v)%3≠0 := by
  induction s generalizing v with
  | zero => exact hv
  | succ s ih =>
      rw [Function.iterate_succ_apply]
      apply ih
      unfold T; split <;> omega

lemma bridge (u p i q : ℕ) (hu : u%2=1) (hp : 0<p) (hi : p≤i)
    (h1 : count u p=q) (h2 : count u i=q) :
    ∃ A : ℕ, A<3^q*2^p ∧ A%3≠0 ∧ 2^i ∣ 3^q*u+A := by
  obtain ⟨A,ha,hb⟩ := unroll u p
  rw [h1] at ha hb
  have hn : (T^[p] u)%3 ≠ 0 := by
    cases p with
    | zero => omega
    | succ p =>
        rw [Function.iterate_succ_apply]
        apply unit_iter
        unfold T; split <;> omega
  have hq : 0<q := by
    cases p with
    | zero => omega
    | succ p => rw [count] at h1; omega
  refine ⟨A,hb,?_,?_⟩
  · have ht : 3^q*u%3=0 := Nat.mod_eq_zero_of_dvd
      (dvd_mul_of_dvd_left (by simpa using Nat.pow_dvd_pow 3 hq) _)
    have hz : (2^p*T^[p] u)%3 ≠ 0 := by
      rw [Nat.mul_mod]
      have h := two_unit p
      rcases (show 2^p%3=1 ∨ 2^p%3=2 by omega) with h|h <;> rw [h] <;> omega
    rw [ha,Nat.add_mod,ht] at hz
    omega
  · obtain ⟨s,rfl⟩ := Nat.exists_eq_add_of_le hi
    rw [split_count,h1] at h2
    have hd := zero_count (T^[p] u) s (by omega)
    rw [← ha,hd,pow_add,← mul_assoc]
    exact dvd_mul_right _ _


lemma cut (u j i A m : ℕ) (ha : A<2^j) (hm : 1<m)
    (h : 2^j ≡ A [MOD m]) (hc : m.Coprime (2^j))
    (hi : 2^(j+i) ∣ m*u+A) :
    2^i ∣ m*(u/2^j)+1 := by
  have he : m*u+A=2^j*(m*(u/2^j))+(m*(u%2^j)+A) := by
    calc
      _ = m * (u%2^j+2^j*(u/2^j)) + A := by rw [Nat.mod_add_div]
      _ = _ := by ring
  rw [pow_add,he] at hi
  have hd : 2^j ∣ m*(u%2^j)+A :=
    (Nat.dvd_add_iff_right (dvd_mul_right _ _)).mpr ((dvd_mul_right _ _).trans hi)
  obtain ⟨b,hb⟩ := hd
  have hb1 : b ≡ 1 [MOD m] := by
    apply Nat.ModEq.cancel_left_of_coprime hc
    rw [← hb,mul_one]
    exact (Nat.ModEq.modulus_mul_add (m:=m) (a:=u%2^j) (b:=A)).trans h.symm
  have hb2 : b<m+1 := by
    apply (Nat.mul_lt_mul_left (by positivity : 0<2^j)).mp
    rw [← hb,mul_add,mul_one,mul_comm (2^j) m]
    exact Nat.add_lt_add (Nat.mul_lt_mul_of_pos_left (Nat.mod_lt _ (by positivity)) (by omega)) ha
  have hb3 : b=1 := by
    have h0 : b%m=1 := by
      rw [show b%m=1%m from hb1, Nat.mod_eq_of_lt hm]
    rcases lt_or_eq_of_le (show b≤m by omega) with hlt|rfl
    · exact (Nat.mod_eq_of_lt hlt).symm.trans h0
    · simp at h0
  rw [hb,hb3,← mul_add] at hi
  exact (Nat.dvd_of_mul_dvd_mul_left (by positivity : 0<2^j) hi)


def cap (R q : ℕ) := 3^q+(R+2)*q*(q+1)

lemma last_block (R e u i p : ℕ) (hu : u%2=1) (hp : 0<p) (hpi : p ≤ i)
    (h1 : count u p=e+1) (h2 : count u i=e+1) (he : 0<e)
    (prefixes : ∀ j ≤ i, count (u/2^j) (i-j) ≤ R) :
    i < p+2*3^e+2*(e+1)*(R+2) := by
  obtain ⟨A,ha,ha',hd⟩ := bridge u p i (e+1) hu hp hpi h1 h2
  obtain ⟨j,hj,hj',hc⟩ := find e A (p+2*(e+1)) ha'
  by_cases hh : i≤j
  · nlinarith
  have heq : A<2^j := by
    have h3 : 3^(e+1)≤2^(2*(e+1)) := by
      rw [pow_mul]; exact Nat.pow_le_pow_left (by decide) _
    apply ha.trans_le
    rw [mul_comm]
    refine (Nat.mul_le_mul_left (2^p) h3).trans ?_
    rw [← pow_add]
    exact Nat.pow_le_pow_right (by decide) hj
  let L := i-j-1
  have hi : i=j+(L+1) := by unfold L; omega
  have h3 : 1<3^e := by simpa using Nat.pow_lt_pow_right (by decide : 1<3) he
  have hc' : (3^(e+1)).Coprime (2^j) :=
    ((show Nat.Coprime 3 2 by decide).pow_left _).pow_right _
  rw [hi] at hd
  obtain ⟨z,hz⟩ := cut u j (L+1) A (3^(e+1)) heq (by rw [pow_succ]; omega) hc hc' hd
  rw [pow_succ'] at hz
  have hn : count (u/2^j) (L+1) ≤ R := by
    simpa only [show i-j=L+1 by omega] using prefixes j (by omega)
  have hodd : 3^e%2=1 := by
    have h : 3^e ≡ 1^e [MOD 2] := (show 3 ≡ 1 [MOD 2] by decide).pow e
    simpa using (show 3^e%2=1^e%2 from h)
  have ht : 3^e+3 ≤ 2^(2*(e+1)) := by
    rw [pow_mul, pow_succ]
    have hn' := Nat.pow_le_pow_left (by decide : 3≤2^2) e
    omega
  have hL : L < 2*(e+1)*(R+1) := by
    apply (Nat.pow_lt_pow_iff_right (by decide : 1<2)).mp
    rw [pow_mul 2 (2*(e+1)),pow_succ _ R]
    exact lt_of_le_of_lt (PrefixRigidity.rigid _ _ _ _ _ hodd h3 hz hn)
      (Nat.mul_lt_mul_of_le_of_lt (Nat.pow_le_pow_left ht R) (by omega) (by positivity))
  nlinarith


lemma base (u i : ℕ) (hu : u%2=1) (hn : u%8 ≠ 5) (h : count u i ≤ 1) :
    i≤2 := by
  cases i with
  | zero => omega
  | succ i =>
      rw [count] at h
      have he := zero_count (T u) i (by omega)
      have ht : 2*T u = 3*u+1 := by unfold T; split <;> omega
      by_contra! hc
      have hd : 8 ∣ 3*u+1 := by
        rw [←ht,he,←mul_assoc,←pow_succ']
        exact dvd_mul_of_dvd_left (Nat.pow_dvd_pow 2 (by omega : 3≤i+1)) _
      omega

lemma cap_bound (u R : ℕ) (hu : u%2=1) (hn : u%8≠5) (q i : ℕ)
    (prefixes : ∀ j ≤ i, count (u/2^j) (i-j) ≤ R) (hc : count u i ≤ q) :
    i ≤ cap R q := by
  induction q generalizing i with
  | zero =>
      cases i with
      | zero => omega
      | succ i => rw [count] at hc; omega
  | succ q ih =>
      by_cases hq : q=0
      · subst q
        apply (base u i hu hn hc).trans
        unfold cap; simp; omega
      by_contra! hbig
      let p := cap R q+1
      have hp : 0<p := by unfold p; omega
      have diff : cap R (q+1) = cap R q+2*3^q+2*(q+1)*(R+2) := by
        unfold cap; rw [pow_succ]; ring
      have hi : p≤i := by unfold p; omega
      have hh : q<count u p := by
        by_contra! h
        have hpref (j : ℕ) (hj : j ≤ p) : count (u/2^j) (p-j) ≤ R :=
          (count_mono _ (Nat.sub_le_sub_right hi j)).trans (prefixes j (hj.trans hi))
        have h' := ih p hpref h
        unfold p at h'; omega
      have hm := count_mono u hi
      have h' := last_block R q u i p hu hp hi (by omega) (by omega) (by omega) prefixes
      unfold p at h'
      omega

/-- The rigidity test for all the prefixes of a binary word ending in one.
The arbitrary integer above the word is allowed to be nonzero. -/
theorem odd_end (u R i : ℕ) (hu : u%2=1)
    (prefixes : ∀ j ≤ i, count (u/2^j) (i-j) ≤ R)
    (large : 3^R+(R+2)*R*(R+1)<i) : u%8=5 := by
  by_contra hn
  have hc : count u i ≤ R := by simpa using prefixes 0 (by omega)
  exact (Nat.not_le_of_gt large) (cap_bound u R hu hn R i prefixes hc)

lemma truncate (u : ℕ → ℕ) (hu : ∀ i, u (i+1)/2=u i) (i j : ℕ) (hj : j≤i) :
    u i/2^j=u (i-j) := by
  induction j with
  | zero => simp
  | succ j ih =>
      rw [pow_succ,← Nat.div_div_eq_div_mul,ih (by omega),
        show i-j=i-(j+1)+1 by omega,hu]

/-- One direction of the infinite classification from bounded prefix counts.
An infinite binary expansion may retain either representation at a dyadic. -/
theorem dichotomy (u : ℕ → ℕ) (hu : ∀ i, u (i+1)/2=u i)
    (R : ℕ) (hc : ∀ i, count (u i) i ≤ R) :
    (∃ n, ∀ i ≥ n, u i%2=0) ∨ (∃ n, ∀ i ≥ n, u i%2 ≠ u (i+1)%2) := by
  let m := 3^R+(R+2)*R*(R+1)
  have force (i : ℕ) (hi : m<i) (ho : u i%2=1) : u i%8=5 := by
    apply odd_end (u i) R i ho _ hi
    intro j hj
    rw [truncate u hu i j hj]
    exact hc _
  by_cases h : ∃ i ≥ m, u i%2=0 ∧ u (i+1)%2=0
  · obtain ⟨n,hn,h1,h2⟩ := h
    left
    refine ⟨n,?_⟩
    intro i hi
    obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hi
    clear hi
    suffices u (n+d)%2=0 ∧ u (n+d+1)%2=0 from this.1
    induction d with
    | zero => exact ⟨h1,h2⟩
    | succ d ih =>
        refine ⟨ih.2,?_⟩
        change u (n+d+1+1)%2=0
        by_contra! h'
        have he := force (n+d+1+1) (by omega) (by omega)
        have a := hu (n+d)
        have b := hu (n+d+1)
        omega
  · right
    refine ⟨m,?_⟩
    intro i hi he
    have hf : u (i+1)%2=1 := by
      by_contra! h'
      exact h ⟨i,hi,by omega,by omega⟩
    have hr := force (i+1) (by omega) hf
    have ha := hu i
    omega

end PrefixWindow

#print axioms PrefixWindow.odd_end
#print axioms PrefixWindow.dichotomy
