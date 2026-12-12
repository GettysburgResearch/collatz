/-
Finite additive obstruction for the shortcut dynamics.
Lean v4.36.0 with Mathlib v4.36.0. See SUMPRODUCT.md §§1–4.
This checks the argument from approximate returns and two local counting
bounds to a finite inequality constraining the doubling of a set.
-/
import Mathlib.Combinatorics.Additive.RuzsaCovering
import Mathlib.Combinatorics.Additive.PluenneckeRuzsa
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr

noncomputable section
open Finset
open scoped Pointwise
namespace OrbitSum

set_option maxHeartbeats 900000

/-- Auxiliary lengths of the signed sumsets in the Horner construction. -/
def width : ℕ → ℕ
  | 0 => 0
  | n+1 => 1 + (width n + width n) + (width n + width n)

/-- Number of translates needed when each initial dilation uses at most K. -/
def copies (K : ℕ) : ℕ → ℕ
  | 0 => 1
  | n+1 => K * (K * K) * (copies K n * copies K n) *
      (copies K n * copies K n)

/-- Actual accumulated additive error, with all intermediate slopes bounded by 4. -/
def radius (δ : ℝ) : ℕ → ℝ
  | 0 => 0
  | n+1 => 18 * δ + 4 * radius δ n

def signed (E : Finset ℝ) (n : ℕ) := (n • E) - (n • E)

def Models (E : Finset ℝ) (t : ℝ) (F : Finset ℝ) (n : ℕ) (ε : ℝ) :=
  ∀ x ∈ E, ∃ f ∈ F, ∃ y ∈ signed E n, |t*x - (f+y)| ≤ ε

/-- Some subset of E obeys the approximate dilation, with the ratio from
Ruzsa's covering lemma at most K. -/
def Hit (E : Finset ℝ) (K : ℕ) (δ t : ℝ) :=
  ∃ B : Finset ℝ, B ⊆ E ∧ B.Nonempty ∧ #(E+B) ≤ K * #B ∧
    ∀ x ∈ B, ∃ y ∈ E, |t*x - y| ≤ δ

lemma signed_add {E : Finset ℝ} {i j : ℕ} {u v : ℝ}
    (hu : u ∈ signed E i) (hv : v ∈ signed E j) :
    u+v ∈ signed E (i+j) := by
  obtain ⟨a,ha,b,hb,rfl⟩ := mem_sub.mp hu
  obtain ⟨c,hc,d,hd,rfl⟩ := mem_sub.mp hv
  unfold signed
  rw [add_nsmul]
  exact mem_sub.mpr ⟨a+c, mem_add.mpr ⟨a,ha,c,hc,rfl⟩,
    b+d, mem_add.mpr ⟨b,hb,d,hd,rfl⟩, by ring⟩

lemma signed_sub {E : Finset ℝ} {i j : ℕ} {u v : ℝ}
    (hu : u ∈ signed E i) (hv : v ∈ signed E j) :
    u-v ∈ signed E (i+j) := by
  obtain ⟨c,hc,d,hd,rfl⟩ := mem_sub.mp hv
  rw [sub_eq_add_neg, neg_sub]
  exact signed_add hu (mem_sub.mpr ⟨d, hd, c, hc, rfl⟩)

lemma Hit.models {E : Finset ℝ} {K : ℕ} {δ t : ℝ} (h : Hit E K δ t) :
    ∃ F : Finset ℝ, #F ≤ K ∧ Models E t F 1 (2*δ) := by
  obtain ⟨B,_,hne,hsize,hB⟩ := h
  obtain ⟨S,_,hS,hcover⟩ := ruzsa_covering_add (A := E) (K := (K:ℝ)) hne
    (by exact_mod_cast hsize)
  refine ⟨S.image (fun x => t*x),card_image_le.trans (by exact_mod_cast hS),?_⟩
  intro x hx
  obtain ⟨s,hs,v,hv,rfl⟩ := mem_add.mp (hcover hx)
  obtain ⟨b,hb,c,hc,rfl⟩ := mem_sub.mp hv
  obtain ⟨y,hy,ey⟩ := hB b hb
  obtain ⟨z,hz,ez⟩ := hB c hc
  refine ⟨t*s,mem_image.mpr ⟨s,hs,rfl⟩, y-z, ?_, ?_⟩
  · simpa only [signed,one_nsmul] using (mem_sub.mpr ⟨y,hy,z,hz,rfl⟩ : y-z ∈ E-E)
  · rw [show t*(s+(b-c))-(t*s+(y-z)) = (t*b-y)-(t*c-z) by ring]
    exact (abs_sub _ _).trans ((add_le_add ey ez).trans (by linarith))

lemma signed_one {E : Finset ℝ} {u : ℝ} (hu : u ∈ signed E 1) :
    ∃ a ∈ E, ∃ b ∈ E, a-b=u := by
  simpa only [signed,one_nsmul,mem_sub] using hu

lemma model_diff {E F : Finset ℝ} {j : ℕ} {u x ε : ℝ}
    (h : Models E u F j ε) (hx : x ∈ signed E 1) :
    ∃ f ∈ F-F, ∃ y ∈ signed E (j+j), |u*x - (f+y)| ≤ 2*ε := by
  obtain ⟨a,ha,b,hb,rfl⟩ := signed_one hx
  obtain ⟨f,hf,y,hy,ey⟩ := h a ha
  obtain ⟨g,hg,z,hz,ez⟩ := h b hb
  refine ⟨f-g,mem_sub.mpr ⟨f,hf,g,hg,rfl⟩,y-z,signed_sub hy hz,?_⟩
  rw [show u*(a-b)-(f-g+(y-z)) = (u*a-(f+y))-(u*b-(g+z)) by ring]
  exact (abs_sub _ _).trans ((add_le_add ey ez).trans (by linarith))

lemma pluennecke {E : Finset ℝ} {k : ℕ} (hne : E.Nonempty)
    (hsmall : #(E+E) ≤ k * #E) (m n : ℕ) :
    #(m • E - n • E) ≤ k^(m+n)* #E := by
  have h := pluennecke_ruzsa_inequality_nsmul_sub_nsmul_add hne E m n
  have hpos : (0 : ℚ≥0) < #E := by exact_mod_cast card_pos.mpr hne
  have hle : (#(E+E) / #E : ℚ≥0) ≤ k :=
    (div_le_iff₀ hpos).mpr (by exact_mod_cast hsmall)
  have h' := h.trans (mul_le_mul_of_nonneg_right
    (pow_le_pow_left₀ (by positivity) hle (m+n)) (Nat.cast_nonneg #E))
  exact_mod_cast h'



lemma model_step {E F : Finset ℝ} {K N j : ℕ} {δ ε u d p q : ℝ}
    (hF : #F ≤ N) (hu : Models E u F j ε) (habs : |u| ≤ 4)
    (hd : Hit E K δ d) (hp : Hit E K δ p) (hq : Hit E K δ q)
    (_hδ : 0 ≤ δ) :
    ∃ G : Finset ℝ, #G ≤ K*(K*K)*(N*N)*(N*N) ∧
      Models E (d+(p-q)*u) G (1+(j+j)+(j+j)) (18*δ+4*ε) := by
  obtain ⟨D,hD,hmd⟩ := hd.models
  obtain ⟨P,hP,hmp⟩ := hp.models
  obtain ⟨Q,hQ,hmq⟩ := hq.models
  let M := (P-Q).image (fun f => u*f)
  have hM : #M ≤ K*K := card_image_le.trans
    (card_sub_le.trans (Nat.mul_le_mul hP hQ))
  have hN : #(F-F) ≤ N*N := card_sub_le.trans (Nat.mul_le_mul hF hF)
  refine ⟨D + M + (F-F) - (F-F), ?_, ?_⟩
  · exact card_sub_le.trans (Nat.mul_le_mul
      (card_add_le.trans (Nat.mul_le_mul
        (card_add_le.trans (Nat.mul_le_mul hD hM)) hN)) hN)
  intro x hx
  obtain ⟨a,ha,y,hy,ey⟩ := hmd x hx
  obtain ⟨b,hb,z,hz,ez⟩ := hmp x hx
  obtain ⟨c,hc,v,hv,ev⟩ := hmq x hx
  obtain ⟨m,hm,r,hr,er⟩ := model_diff hu hz
  obtain ⟨n,hn,s,hs,es⟩ := model_diff hu hv
  have hbc : u*(b-c) ∈ M := mem_image.mpr ⟨b-c,
    mem_sub.mpr ⟨b,hb,c,hc,rfl⟩,rfl⟩
  refine ⟨a+u*(b-c)+m-n,
    mem_sub.mpr ⟨_,mem_add.mpr ⟨_,mem_add.mpr ⟨a,ha,_,hbc,rfl⟩,m,hm,rfl⟩,n,hn,rfl⟩,
    y+r-s, signed_sub (signed_add hy hr) hs, ?_⟩
  have e1 : |u*((p*x-(b+z))-(q*x-(c+v)))| ≤ 4 * (4 * δ) := by
    rw [abs_mul]
    exact mul_le_mul habs ((abs_sub _ _).trans
      ((add_le_add ez ev).trans (by linarith))) (abs_nonneg _) (by norm_num)
  rw [show (d+(p-q)*u)*x-(a+u*(b-c)+m-n+(y+r-s)) =
    (d*x-(a+y)) + (u*((p*x-(b+z))-(q*x-(c+v)))) +
      ((u*z-(m+r))-(u*v-(n+s))) by ring]
  exact (abs_add_le _ _).trans ((add_le_add
    ((abs_add_le _ _).trans (add_le_add ey e1))
    ((abs_sub _ _).trans (add_le_add er es))).trans (by linarith))

/-- Dilation digits, evaluated by Horner's rule. -/
def grid (C : Finset ℝ) (g : ℝ) : ℕ → Finset ℝ
  | 0 => {0}
  | n+1 => (C ×ˢ grid C g n).image (fun p => p.1+g*p.2)

lemma grid_abs {C : Finset ℝ} {g : ℝ}
    (hC : ∀ d ∈ C, |d| ≤ 2) (hg : |g| ≤ 1/2)
    (n : ℕ) (z : ℝ) (hz : z ∈ grid C g n) : |z| ≤ 4 := by
  induction n generalizing z with
  | zero =>
    simp [grid] at hz
    rw [hz,abs_zero]
    norm_num
  | succ n ih =>
    obtain ⟨⟨d,x⟩,hx,rfl⟩ := mem_image.mp hz
    obtain ⟨hd,hx⟩ := mem_product.mp hx
    change |d+g*x| ≤ 4
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul]
    exact (add_le_add (hC d hd)
      (mul_le_mul hg (ih x hx) (abs_nonneg _) (by norm_num))).trans (by norm_num)

lemma grid_model {E C : Finset ℝ} {g δ p q : ℝ} {K : ℕ}
    (hC : ∀ d ∈ C, |d| ≤ 2) (hg : |g| ≤ 1/2) (he : g=p-q)
    (hδ : 0 ≤ δ) (hp : Hit E K δ p) (hq : Hit E K δ q)
    (hd : ∀ d ∈ C, Hit E K δ d)
    (n : ℕ) (z : ℝ) (hz : z ∈ grid C g n) :
    ∃ F : Finset ℝ, #F ≤ copies K n ∧ Models E z F (width n) (radius δ n) := by
  induction n generalizing z with
  | zero =>
    simp [grid] at hz
    refine ⟨{0},by simp [copies],?_⟩
    intro x _
    exact ⟨0,by simp,0,by simp [signed,width],by simp [hz,radius]⟩
  | succ n ih =>
    obtain ⟨⟨d,x⟩,hx,rfl⟩ := mem_image.mp hz
    obtain ⟨hc,hx⟩ := mem_product.mp hx
    obtain ⟨F,hF,hmod⟩ := ih x hx
    change ∃ F : Finset ℝ, #F ≤ copies K (n+1) ∧
      Models E (d+g*x) F (width (n+1)) (radius δ (n+1))
    have h := model_step hF hmod (grid_abs hC hg n x hx) (hd d hc) hp hq hδ
    rw [← he] at h
    exact h

/-- A finite quantitative version of the covering estimate for E+zE. -/
theorem projection_cover {E C : Finset ℝ} {g δ p q : ℝ} {k K : ℕ}
    (hne : E.Nonempty) (hsmall : #(E+E) ≤ k * #E)
    (hC : ∀ d ∈ C, |d| ≤ 2) (hg : |g| ≤ 1/2) (he : g=p-q)
    (hδ : 0 ≤ δ) (hp : Hit E K δ p) (hq : Hit E K δ q)
    (hd : ∀ d ∈ C, Hit E K δ d)
    (n : ℕ) (z : ℝ) (hz : z ∈ grid C g n) :
    ∃ F : Finset ℝ, #F ≤ copies K n * (k^(width n+1+width n)* #E) ∧
      ∀ x ∈ E, ∀ y ∈ E, ∃ f ∈ F, |x+z*y-f| ≤ radius δ n := by
  obtain ⟨F,hF,h⟩ := grid_model hC hg he hδ hp hq hd n z hz
  refine ⟨F + (((width n+1) • E) - width n • E),
    card_add_le.trans (Nat.mul_le_mul hF (pluennecke hne hsmall _ _)),?_⟩
  intro x hx y hy
  obtain ⟨f,hf,t,ht,et⟩ := h y hy
  obtain ⟨a,ha,b,hb,rfl⟩ := mem_sub.mp ht
  have hxa : a+x ∈ (width n+1) • E := by
    rw [add_nsmul,one_nsmul]
    exact mem_add.mpr ⟨a,ha,x,hx,rfl⟩
  refine ⟨f+(a+x-b),mem_add.mpr ⟨f,hf,_,
    mem_sub.mpr ⟨_,hxa,b,hb,rfl⟩,rfl⟩,?_⟩
  rwa [show x+z*y-(f+(a+x-b)) = z*y-(f+(a-b)) by ring]



def Spaced (T : Finset ℝ) (r : ℝ) :=
  ∀ x ∈ T, ∀ y ∈ T, x ≠ y → r ≤ |x-y|

lemma point_sep {C : Finset ℝ} {g : ℝ}
    (hC : ∀ d ∈ C, |d| ≤ 2) (hg : 0 < g) (hg' : g ≤ 1/2)
    (hs : Spaced C (10*g)) {n : ℕ} (ht : Spaced (grid C g n) (g^n))
    (p : ℝ × ℝ) (hp : p ∈ C ×ˢ grid C g n)
    (q : ℝ × ℝ) (hq : q ∈ C ×ˢ grid C g n) (hne : p ≠ q) :
    g^(n+1) ≤ |p.1+g*p.2-(q.1+g*q.2)| := by
  obtain ⟨hp₁,hp₂⟩ := mem_product.mp hp
  obtain ⟨hq₁,hq₂⟩ := mem_product.mp hq
  by_cases hd : p.1 = q.1
  · have hx : p.2 ≠ q.2 := fun e => hne (Prod.ext hd e)
    rw [hd,add_sub_add_left_eq_sub, ← mul_sub,abs_mul,abs_of_pos hg,pow_succ']
    exact mul_le_mul_of_nonneg_left (ht _ hp₂ _ hq₂ hx) hg.le
  have ha : |g| ≤ 1/2 := by rwa [abs_of_pos hg]
  have hdiff : |g*(p.2-q.2)| ≤ g*8 := by
    rw [abs_mul,abs_of_pos hg]
    exact mul_le_mul_of_nonneg_left
      ((abs_sub _ _).trans ((add_le_add
        (grid_abs hC ha _ _ hp₂) (grid_abs hC ha _ _ hq₂)).trans (by norm_num))) hg.le
  have hmain : |p.1-q.1| ≤ |p.1+g*p.2-(q.1+g*q.2)| + |g*(p.2-q.2)| := by
    convert abs_sub (p.1+g*p.2-(q.1+g*q.2)) (g*(p.2-q.2)) using 2
    ring
  have hpow : g^(n+1) ≤ g := by
    rw [pow_succ']
    exact (mul_le_of_le_one_right hg.le (pow_le_one₀ hg.le (by linarith)))
  linarith [hs _ hp₁ _ hq₁ hd]

theorem grid_count {C : Finset ℝ} {g : ℝ}
    (hC : ∀ d ∈ C, |d| ≤ 2) (hg : 0 < g) (hg' : g ≤ 1/2)
    (hs : Spaced C (10*g)) (n : ℕ) :
    #(grid C g n) = (#C)^n ∧ Spaced (grid C g n) (g^n) := by
  induction n with
  | zero =>
    constructor
    · simp [grid]
    · simp [Spaced,grid]
  | succ n ih =>
    have hsep := point_sep hC hg hg' hs ih.2
    constructor
    · rw [grid, card_image_of_injOn, card_product, ih.1,pow_succ']
      intro p hp q hq he
      by_contra h
      have hh := hsep p hp q hq h
      change p.1+g*p.2=q.1+g*q.2 at he
      rw [he,sub_self,abs_zero] at hh
      exact (not_le.mpr (pow_pos hg (n+1))) hh
    intro x hx y hy hne
    obtain ⟨p,hp,rfl⟩ := mem_image.mp hx
    obtain ⟨q,hq,rfl⟩ := mem_image.mp hy
    exact hsep p hp q hq (by intro he; subst q; exact hne rfl)

lemma spaced_card {D : Finset ℝ} {r a b : ℝ}
    (hr : 0 < r) (hs : Spaced D r) (hab : a ≤ b)
    (hin : ∀ x ∈ D, a ≤ x ∧ x ≤ b) :
    ((#D:ℝ)-1)*r ≤ b-a := by
  induction D using Finset.strongInductionOn generalizing a
  · rename_i D ih
    by_cases hn : D.Nonempty
    · let x := D.min' hn
      have hx : x ∈ D := min'_mem D hn
      have hax := (hin x hx).1
      have hs' : Spaced (D.erase x) r := fun u hu v hv =>
        hs u (mem_of_mem_erase hu) v (mem_of_mem_erase hv)
      have hin' : ∀ u ∈ D.erase x, x+r ≤ u ∧ u ≤ b := by
        intro u hu
        have hu' := mem_of_mem_erase hu
        have hh := hs _ hu' _ hx (mem_erase.mp hu).1
        have hxu : x ≤ u := min'_le D u hu'
        rw [abs_of_nonneg (sub_nonneg.mpr hxu)] at hh
        exact ⟨by linarith,(hin u hu').2⟩
      by_cases h : (D.erase x).Nonempty
      · obtain ⟨u,hu⟩ := h
        have hb := (hin' u hu).1.trans (hin' u hu).2
        have hih := ih _ (erase_ssubset hx) hs' hb hin'
        have hc : ((#(D.erase x)):ℝ) + 1 = #D := by
          exact_mod_cast card_erase_add_one hx
        rw [← hc]
        linarith
      · have h0 := not_nonempty_iff_eq_empty.mp h
        have hc := card_erase_add_one hx
        rw [h0,card_empty] at hc
        rw [← hc]
        norm_num
        linarith
    · rw [not_nonempty_iff_eq_empty.mp hn,card_empty]
      norm_num
      linarith



def agree (ε z : ℝ) (p q : ℝ × ℝ) : ℕ :=
  if |(p.1+z*p.2)-(q.1+z*q.2)| ≤ 2*ε then 1 else 0

def mass (E : Finset ℝ) (ε z : ℝ) :=
  ∑ p ∈ E ×ˢ E, ∑ q ∈ E ×ˢ E, agree ε z p q

lemma moment_lower {E F : Finset ℝ} {ε z : ℝ}
    (h : ∀ x ∈ E, ∀ y ∈ E, ∃ f ∈ F, |x+z*y-f| ≤ ε) :
    (#E)^4 ≤ #F * mass E ε z := by
  classical
  let U := E ×ˢ E
  have hh : ∀ p : ℝ × ℝ, ∃ f : ℝ, p ∈ U →
      f ∈ F ∧ |p.1+z*p.2-f| ≤ ε := by
    intro p
    by_cases hp : p ∈ U
    · obtain ⟨hx,hy⟩ := mem_product.mp hp
      obtain ⟨f,hf,hr⟩ := h _ hx _ hy
      exact ⟨f,fun _ => ⟨hf,hr⟩⟩
    · exact ⟨0,fun he => (hp he).elim⟩
  choose f hf using hh
  have hm : ∀ p ∈ U, f p ∈ F := fun p hp => (hf p hp).1
  let V := fun v => U.filter (fun p => f p=v)
  have hd : (∑ v ∈ F, #(V v)) = #U :=
    (card_eq_sum_card_fiberwise (f := f) (s := U) (t := F)
      (fun p hp => hm p hp)).symm
  have hu : #U ^ 2 ≤ #F * ∑ v ∈ F, #(V v) ^ 2 := by
    simpa only [one_mul, one_pow, sum_const, smul_eq_mul, mul_one, hd]
      using sum_mul_sq_le_sq_mul_sq F (fun _ => (1:ℕ)) (fun v => #(V v))
  have hb : ∑ v ∈ F, #(V v) ^ 2 ≤ mass E ε z := by
    unfold mass
    change _ ≤ ∑ p ∈ U, ∑ q ∈ U, agree ε z p q
    rw [← sum_fiberwise_of_maps_to hm (fun p => ∑ q ∈ U, agree ε z p q)]
    apply sum_le_sum
    intro v _
    change (#(V v))^2 ≤ ∑ p ∈ V v, ∑ q ∈ U, agree ε z p q
    calc
      _ = ∑ _p ∈ V v, ∑ _q ∈ V v, (1 : ℕ) := by simp [sq]
      _ ≤ _ := by
        apply sum_le_sum
        intro p hp
        calc
          _ ≤ ∑ q ∈ V v, agree ε z p q := by
            apply sum_le_sum
            intro q hq
            obtain ⟨hp,ep⟩ := mem_filter.mp hp
            obtain ⟨hq,eq⟩ := mem_filter.mp hq
            have hp' := (hf p hp).2
            have hq' := (hf q hq).2
            rw [ep] at hp'
            rw [eq] at hq'
            have he : |(p.1+z*p.2)-(q.1+z*q.2)| ≤ 2*ε := by
              rw [← sub_sub_sub_cancel_right _ _ v]
              exact (abs_sub _ _).trans ((add_le_add hp' hq').trans (by linarith))
            simp only [agree, ite_eq_left he, le_refl]
          _ ≤ _ := sum_le_sum_of_subset (filter_subset _ _)
  have me : #U ^ 2 = (#E)^4 := by
    unfold U
    rw [card_product]
    ring
  rw [← me]
  exact hu.trans (Nat.mul_le_mul_left _ hb)

def Crowding (E : Finset ℝ) (r : ℝ) (B : ℕ) :=
  ∀ c : ℝ, #(E.filter (fun x => |x-c| ≤ r)) ≤ B

lemma crowding_spaced {E : Finset ℝ} {r t : ℝ} {B : ℕ}
    (hr : 0 < r) (ht : 0 ≤ t) (hs : Spaced E r)
    (hb : 2*t ≤ ((B:ℝ)-1)*r) : Crowding E t B := by
  intro c
  let D := E.filter (fun x => |x-c| ≤ t)
  have hd : Spaced D r :=
    fun x hx y hy => hs x (mem_filter.mp hx).1 y (mem_filter.mp hy).1
  have hi : ∀ x ∈ D, c-t ≤ x ∧ x ≤ c+t := by
    intro x hx
    obtain ⟨a,b⟩ := abs_le.mp (mem_filter.mp hx).2
    exact ⟨by linarith, by linarith⟩
  have h := spaced_card hr hd (by linarith : c-t ≤ c+t) hi
  have he : ((#D:ℝ)-1)*r ≤ ((B:ℝ)-1)*r := by linarith
  have hl := le_of_mul_le_mul_right he hr
  have : (#D : ℝ) ≤ B := by linarith
  exact_mod_cast this

lemma row_bound {E D : Finset ℝ} {ε ρ : ℝ} {N R : ℕ}
    (hρ : 0 < ρ) (hε : 0 ≤ ε)
    (hR : Crowding E (2*ε) R) (hN : Crowding D (2*ε/ρ) N)
    (p : ℝ × ℝ) (y : ℝ) :
    ∑ z ∈ D, ∑ x ∈ E, agree ε z p (x,y) ≤
      (if |y-p.2| ≤ ρ then 1 else 0) * (#D * R) + #E * N := by
  by_cases hc : |y-p.2| ≤ ρ
  · rw [ite_eq_left hc,one_mul]
    apply le_trans _ (Nat.le_add_right _ _)
    calc
      _ ≤ ∑ _z ∈ D, R := by
        apply sum_le_sum
        intro z _
        simp only [agree]
        rw [← card_filter]
        refine le_trans (card_le_card ?_) (hR (p.1+z*p.2-z*y))
        intro x hx
        obtain ⟨hx,he⟩ := mem_filter.mp hx
        refine mem_filter.mpr ⟨hx,?_⟩
        rwa [show x-(p.1+z*p.2-z*y) = -((p.1+z*p.2)-(x+z*y)) by ring,abs_neg]
      _ = _ := by simp
  rw [ite_eq_right hc,zero_mul,zero_add,sum_comm]
  calc
    _ ≤ ∑ _x ∈ E, N := by
      apply sum_le_sum
      intro x _
      simp only [agree]
      rw [← card_filter]
      refine le_trans (card_le_card ?_) (hN ((p.1-x)/(y-p.2)))
      intro z hz
      obtain ⟨hz,he⟩ := mem_filter.mp hz
      refine mem_filter.mpr ⟨hz,?_⟩
      have hp := lt_of_lt_of_le hρ (le_of_not_ge hc)
      have hn := abs_pos.mp hp
      rw [sub_div' hn,abs_div]
      refine (div_le_div_of_nonneg_right ?_ hp.le).trans
        (div_le_div_of_nonneg_left (by positivity) hρ (le_of_not_ge hc))
      rwa [show z*(y-p.2)-(p.1-x) = -((p.1+z*p.2)-(x+z*y)) by ring,abs_neg]
    _ = _ := by simp



lemma moment_upper {E D : Finset ℝ} {ε ρ : ℝ} {M N R : ℕ}
    (hρ : 0 < ρ) (hε : 0 ≤ ε)
    (hM : Crowding E ρ M)
    (hR : Crowding E (2*ε) R) (hN : Crowding D (2*ε/ρ) N) :
    ∑ z ∈ D, mass E ε z ≤ (#E)^2 * (M * (#D * R) + #E * (#E * N)) := by
  unfold mass
  rw [sum_comm]
  calc
    _ ≤ ∑ _p ∈ E ×ˢ E, (M * (#D * R) + #E * (#E * N)) := by
      apply sum_le_sum
      intro p _
      simp_rw [sum_product E E (agree ε _ p)]
      conv_lhs =>
        arg 2
        ext z
        rw [sum_comm]
      rw [sum_comm]
      refine (sum_le_sum (fun y _ => row_bound hρ hε hR hN p y)).trans ?_
      rw [sum_add_distrib,← sum_mul, ← card_filter, sum_const, smul_eq_mul]
      exact Nat.add_le_add_right (Nat.mul_le_mul_right _ (hM p.2)) _
    _ = _ := by simp [sq]

lemma radius_nonneg {δ : ℝ} (hδ : 0 ≤ δ) (n : ℕ) : 0 ≤ radius δ n := by
  induction n with
  | zero => exact le_rfl
  | succ n ih =>
    rw [radius]
    positivity

/-- Finite additive obstruction.  M and R bound the local counts in E at
radii ρ and twice the accumulated error.  k bounds doubling, K the
Ruzsa ratio of each approximate return.  The digit grid is produced from
the returns, rather than assumed available. -/
theorem orbit_obstruction {E C : Finset ℝ} {g δ p q ρ : ℝ} {k K M N R : ℕ}
    (hne : E.Nonempty) (hsmall : #(E+E) ≤ k * #E)
    (hC : ∀ d ∈ C, |d| ≤ 2) (hg : 0 < g) (hg' : g ≤ 1/2)
    (hs : Spaced C (10*g)) (he : g=p-q)
    (hδ : 0 ≤ δ) (hp : Hit E K δ p) (hq : Hit E K δ q)
    (hd : ∀ d ∈ C, Hit E K δ d) (n : ℕ)
    (hρ : 0 < ρ) (hM : Crowding E ρ M)
    (hR : Crowding E (2*radius δ n) R)
    (hN : 2*(2*radius δ n/ρ) ≤ ((N:ℝ)-1)*g^n) :
    (#C)^n * (#E)^4 ≤
      copies K n * (k^(width n+1+width n) * #E) *
        ((#E)^2 * (M*((#C)^n*R) + #E*(#E*N))) := by
  let D := grid C g n
  obtain ⟨hc,hs'⟩ := grid_count hC hg hg' hs n
  have hε := radius_nonneg hδ n
  have hN' : Crowding D (2*radius δ n/ρ) N :=
    crowding_spaced (pow_pos hg n) (by positivity) hs' hN
  let W := copies K n * (k^(width n+1+width n) * #E)
  have hh : ∀ z ∈ D, (#E)^4 ≤ W * mass E (radius δ n) z := by
    intro z hz
    obtain ⟨F,hF,h⟩ := projection_cover hne hsmall hC (by rwa [abs_of_pos hg])
      he hδ hp hq hd n z hz
    exact (moment_lower h).trans (Nat.mul_le_mul_right _ hF)
  have ht := sum_le_sum hh
  rw [sum_const,smul_eq_mul,← mul_sum] at ht
  rw [← hc]
  exact ht.trans (Nat.mul_le_mul_left W (moment_upper hρ hε hM hR hN'))

#print axioms OrbitSum.orbit_obstruction

end OrbitSum
