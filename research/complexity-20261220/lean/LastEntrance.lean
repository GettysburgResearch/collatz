import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.Find
import Mathlib.Tactic.Linarith

/-!
A finite bound for witnesses with unlimited incoming time.
The map need not have terminating trajectories.
-/

namespace LastEntrance

variable {F : ℕ → ℕ}

def run (F : ℕ → ℕ) (x : ℕ) : ℕ → ℕ
  | 0 => x
  | n+1 => F (run F x n)

lemma add_run (x i j : ℕ) : run F x (i+j) = run F (run F x i) j := by
  induction j with
  | zero => rfl
  | succ j ih => rw [← Nat.add_assoc, run, run, ih]

def Safe (F : ℕ → ℕ) (x t B : ℕ) : Prop :=
  ∀ m, 0 < m → m < x → ∀ i, i ≤ t → ∀ j, j ≤ B → run F m j ≠ run F x i

def Reached (F : ℕ → ℕ) (x t : ℕ) : Prop :=
  ∃ m, 0 < m ∧ m < x ∧ ∃ j, run F m j = run F x t

def Long (F : ℕ → ℕ) (x B : ℕ) : Prop :=
  ∀ j, j ≤ B → x ≤ run F x j

def Falls (F : ℕ → ℕ) (x K : ℕ) : Prop :=
  ∃ k, k ≤ K ∧ 2 * run F x k < x

lemma cut {x m j : ℕ} (pos : ∀ w, 0 < w → 0 < F w)
    (hm : 0 < m) (h : m < x) (he : x ≤ run F m j) :
    ∃ w r, 0 < w ∧ w < x ∧ 0 < r ∧ run F w r = run F m j ∧
        ∀ i, 0 < i → i ≤ r → x ≤ run F w i := by
  induction j generalizing m with
  | zero => exact False.elim (Nat.not_le_of_lt h he)
  | succ j ih =>
    by_cases hl : run F m j < x
    · have hp : ∀ l, 0 < run F m l := by
        intro l
        induction l with
        | zero => exact hm
        | succ l il => exact pos _ il
      refine ⟨run F m j, 1, hp j, hl, by omega, rfl, ?_⟩
      intro i hi hil
      rw [show i = 1 by omega]
      exact he
    · obtain ⟨w,r,hw,hx,hr,eq,high⟩ := ih hm h (by omega)
      have en : run F w (r+1) = run F m (j+1) := by rw [run,run,eq]
      refine ⟨w,r+1,hw,hx,by omega,en,?_⟩
      intro i hi hil
      by_cases hi' : i ≤ r
      · exact high i hi hi'
      · rw [show i = r+1 by omega,en]
        exact he


/-- A merger anywhere through t is equivalent to reaching the terminal date.
The incoming orbit is allowed unlimited time. -/
theorem extend {x m i t j : ℕ} (hm : 0 < m) (h : m < x) (hi : i ≤ t)
    (eq : run F m j = run F x i) : Reached F x t := by
  refine ⟨m,hm,h,j+(t-i),?_⟩
  rw [add_run,eq,← add_run,show i+(t-i) = t by omega]

/-- The certificate gives the last state w below x, a date r and a distance d
back from the first descent of w. Only w,d are needed to recover x. -/
def Cert (F : ℕ → ℕ) (x t B K w d : ℕ) : Prop :=
    0 < w ∧ w < x ∧ x ≤ 2*w ∧ Long F w B ∧ d < K ∧
    ∃ r, B < r ∧ run F w r = run F x t ∧
         run F w (r+d+1) < w ∧ ∀ i, i ≤ r+d → w ≤ run F w i

theorem certificate {x t B K : ℕ} (pos : ∀ w, 0 < w → 0 < F w)
    (bounded : ∀ w, F w ≤ 2*w)
    (growth : ∀ i, i ≤ t → x ≤ run F x i)
    (safe : Safe F x t B) (reach : Reached F x t)
    (fallen : Falls F x K) : ∃ w d, Cert F x t B K w d := by
  obtain ⟨m,hm,hx,j,eq⟩ := reach
  have high := growth t le_rfl
  rw [← eq] at high
  obtain ⟨w,r,hw,hsmall,hr,e,hall⟩ := cut pos hm hx high
  rw [eq] at e
  have hb : B < r := by
    by_contra! hu
    exact safe w hw hsmall t le_rfl r hu e
  have h2 := hall 1 (by decide) hr
  change x ≤ F w at h2
  have bound := le_trans h2 (bounded w)
  have h0 : ∀ i, i ≤ r → w ≤ run F w i := by
    intro i hi
    by_cases hz : i = 0
    · subst i
      exact le_rfl
    · exact le_trans (le_of_lt hsmall) (hall i (by omega) hi)
  obtain ⟨k,hk,hfall⟩ := fallen
  have htk : t < k := by
    by_contra! htk
    have := growth k htk
    omega
  have last : run F w (r+(k-t)) < w := by
    rw [add_run,e,← add_run,show t+(k-t) = k by omega]
    omega
  have ex : ∃ i, run F w i < w := ⟨_,last⟩
  have hd := Nat.find_spec ex
  have hmax := Nat.find_min' ex last
  have hr' : r < Nat.find ex := by
    by_contra! hle
    exact Nat.not_lt_of_ge (h0 _ hle) hd
  refine ⟨w,Nat.find ex-r-1,hw,hsmall,bound,fun i hi => h0 i (by omega),
     by omega,r,hb,e,?_,?_⟩
  · rw [show r+(Nat.find ex-r-1)+1 = Nat.find ex by omega]
    exact hd
  · intro i hi
    exact Nat.le_of_not_lt (Nat.find_min ex (m:=i) (by omega))

theorem unique {x y t B K w d : ℕ} (ht : t ≤ B)
    (sx : Safe F x t B) (sy : Safe F y t B)
    (cx : Cert F x t B K w d) (cy : Cert F y t B K w d) : x = y := by
  obtain ⟨hw,hx,_,_,_,r,_,er,hr,pr⟩ := cx
  obtain ⟨_,hy,_,_,_,s,_,es,hs,ps⟩ := cy
  have hrs : r = s := by
    by_cases a : r < s
    · have := ps (r+d+1) (by omega)
      omega
    by_cases b : s < r
    · have := pr (s+d+1) (by omega)
      omega
    omega
  subst s
  have e := er.symm.trans es
  rcases lt_trichotomy x y with h|h|h
  · exact False.elim (sy x (by omega) h t le_rfl t ht e)
  · exact h
  · exact False.elim (sx y (by omega) h t le_rfl t ht e.symm)


/-- All targets in X pass through clock t against B, yet admit a
partner with no time limit. They drop by a factor greater than two by K.
W contains all possible long-lived launches in the specified interval. -/
theorem count {t B K N : ℕ} (X W : Finset ℕ) (ht : t ≤ B)
    (pos : ∀ w, 0 < w → 0 < F w) (bounded : ∀ w, F w ≤ 2*w)
    (targets : ∀ x ∈ X, x < N ∧ (∀ i, i ≤ t → x ≤ run F x i) ∧
      Safe F x t B ∧ Reached F x t ∧ Falls F x K)
    (witnesses : ∀ w, 0 < w → w < N → Long F w B → w ∈ W) :
    X.card ≤ W.card * K := by
  classical
  have ex (x : {x // x ∈ X}) : ∃ p : ℕ × ℕ,
      p ∈ W ×ˢ Finset.range K ∧ Cert F x.val t B K p.1 p.2 := by
    obtain ⟨hn,g,s,r,f⟩ := targets x.val x.property
    obtain ⟨w,d,c⟩ := certificate pos bounded g s r f
    refine ⟨(w,d),Finset.mem_product.mpr ⟨?_,Finset.mem_range.mpr ?_⟩,c⟩
    · exact witnesses w c.1 (lt_trans c.2.1 hn) c.2.2.2.1
    · exact c.2.2.2.2.1
  let pick : {x // x ∈ X} → {p // p ∈ W ×ˢ Finset.range K} :=
    fun x => ⟨Classical.choose (ex x),(Classical.choose_spec (ex x)).1⟩
  have inj : Function.Injective pick := by
    intro x y h
    have eq : Classical.choose (ex x) = Classical.choose (ex y) :=
      congrArg Subtype.val h
    have cx := (Classical.choose_spec (ex x)).2
    have cy := (Classical.choose_spec (ex y)).2
    rw [eq] at cx
    apply Subtype.ext
    exact unique ht (targets x.val x.property).2.2.1
      (targets y.val y.property).2.2.1 cx cy
  have res := Finset.card_le_card_of_injective inj
  rw [Finset.card_product, Finset.card_range] at res
  exact res

def shortcut (x : ℕ) : ℕ :=
  if x % 2 = 0 then x / 2 else (3*x+1) / 2

theorem shortcut_count {t B K N : ℕ} (X W : Finset ℕ) (ht : t ≤ B)
    (targets : ∀ x ∈ X, x < N ∧ (∀ i, i ≤ t → x ≤ run shortcut x i) ∧
      Safe shortcut x t B ∧ Reached shortcut x t ∧ Falls shortcut x K)
    (witnesses : ∀ w, 0 < w → w < N → Long shortcut w B → w ∈ W) :
    X.card ≤ W.card * K := by
  apply count X W ht _ _ targets witnesses
  · intro w hw
    unfold shortcut
    split <;> omega
  · intro w
    unfold shortcut
    split <;> omega

#print axioms extend
#print axioms certificate
#print axioms unique
#print axioms shortcut_count

end LastEntrance
