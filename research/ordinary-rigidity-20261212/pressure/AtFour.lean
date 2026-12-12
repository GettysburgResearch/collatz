import HighSources
import Visits
import Fate

/-!
# A fixed target, no sign in the incoming weights

The reciprocal mass at the one target 4 must catch up with the total
of the seed. At date n compare against its sum through n. In the
written argument this latter quantity tends to log(2) - log(3)/2.
-/

noncomputable section
namespace AtFour
open OrdinaryWindow OrdinaryCharge OrdinaryHardy Finset
open OneDate (avoid avoid_inv)
open scoped Classical

def incoming (n : ℕ) : ℝ := packet a (2^n*4) n 4

def Test : Prop := ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ n ≥ N, total b n ≤ incoming n + ε

lemma diff (n y : ℕ) (hy : 0 < y) :
    push^[n] b y = push^[n+1] a y - push^[n] a y := by
  induction n generalizing y with
  | zero => exact (seed y hy).symm
  | succ n ih =>
    rw [Function.iterate_succ_apply' push n a, Function.iterate_succ_apply' push (n+1) a,
        Function.iterate_succ_apply' push n b]
    change (∑ x ∈ parents y, push^[n] b x) =
        (∑ x ∈ parents y, push^[n+1] a x) - ∑ x ∈ parents y, push^[n] a x
    rw [← sum_sub_distrib]
    apply sum_congr rfl
    intro x hx
    rw [mem_parents] at hx
    apply ih
    unfold step at hx
    split at hx <;> omega

theorem identity (n : ℕ) (hn : 1 ≤ n) :
    incoming n = mass (8^n) n {1,2} := by
  have h₁ : 1 ≤ 4^n := Nat.one_le_pow _ _ (by decide)
  have h₂ : 2 ≤ 4^n := le_trans (by decide : 2 ≤ 4^1)
    (Nat.pow_le_pow_right (by decide : 1 ≤ 4) hn)
  unfold incoming
  rw [packet_true a n 4 _ (by decide) le_rfl, ← sum_coeff,
      sum_insert (by decide : (1:ℕ) ∉ ({2}:Finset ℕ)),sum_singleton,
      coeff_true n 1 (by decide) h₁, coeff_true n 2 (by decide) h₂,
      diff n 1 (by decide), diff n 2 (by decide), Function.iterate_succ_apply']
  have e₁ (f : ℕ → ℝ) : push f 1 = f 2 := by
    change (∑ x ∈ ({2}:Finset ℕ), f x) = f 2
    rw [sum_singleton]
  have e₂ (f : ℕ → ℝ) : push f 2 = f 4 + f 1 := by
    change (∑ x ∈ ({4,1}:Finset ℕ), f x) = f 4 + f 1
    rw [sum_insert (by decide), sum_singleton]
  rw [e₁,e₂]
  ring

lemma low (x : ℕ) : ∃ k : ℕ, ∀ n ≥ k, (run n x ∈ ({1,2} : Finset ℕ) ↔ x ∉ avoid) := by
  by_cases h : x ∈ avoid
  · refine ⟨0,fun n _ => ⟨?_,fun hn => False.elim (hn h)⟩⟩
    intro hm
    have ha := OneDate.forward n x h
    simp only [mem_insert,mem_singleton] at hm
    rcases hm with he | he
    · rw [he] at ha
      exact False.elim (ha 0 rfl)
    · rw [he] at ha
      exact False.elim (ha 1 rfl)
  · have e := h
    simp only [avoid, Set.mem_ofPred_eq, not_forall, not_not] at e
    obtain ⟨k,hk⟩ := e
    refine ⟨k, fun n hn => ⟨fun _ => h, fun _ => ?_⟩⟩
    induction n, hn using Nat.le_induction with
    | base => simp [hk]
    | succ n _ ih =>
      rw [run_next]
      simp only [mem_insert,mem_singleton] at ih ⊢
      rcases ih with he | he <;> rw [he] <;> decide

lemma cutoff (X : ℕ) : ∃ k : ℕ, ∀ n ≥ k,
    total b X - mass X n {1,2} = B avoid X := by
  have g (Y : ℕ) : ∃ k : ℕ, ∀ n ≥ k, ∀ x ≤ Y,
      (run n x ∈ ({1,2} : Finset ℕ) ↔ x ∉ avoid) := by
    induction Y with
    | zero =>
      obtain ⟨k,hk⟩ := low 0
      refine ⟨k,fun n hn x hx => ?_⟩
      rw [show x = 0 by omega]
      exact hk n hn
    | succ Y ih =>
      obtain ⟨j,hj⟩ := ih
      obtain ⟨k,hk⟩ := low (Y+1)
      refine ⟨j+k,fun n hn x hx => ?_⟩
      by_cases h : x ≤ Y
      · exact hj n (by omega) x h
      · rw [show x = Y+1 by omega]
        exact hk n (by omega)
  obtain ⟨k,hk⟩ := g X
  refine ⟨k,fun n hn => ?_⟩
  unfold B mass total sig
  rw [← sum_sub_distrib]
  apply sum_congr rfl
  intro x hx
  have hg := hk n hn x (mem_Icc.mp hx).2
  by_cases he : x ∈ avoid
  · rw [ite_eq_right (fun h => (hg.mp h) he),ite_eq_left he,sub_zero]
  · rw [ite_eq_left (hg.mpr he),ite_eq_right he,sub_self]

lemma full (X n : ℕ) (h : X ≤ 8^n) :
    mass X n ((Icc 1 (8^n)).image (run n)) = total b X := by
  apply sum_congr rfl
  intro i hi
  have hi' := mem_Icc.mp hi
  exact ite_eq_left (mem_image.mpr ⟨i,mem_Icc.mpr ⟨hi'.1,hi'.2.trans h⟩,rfl⟩)

/-- Uniformly in the starting cutoff, allowing its date of validity to depend on it. -/
theorem approx (ta : Tail) (ε : ℝ) (he : 0 < ε) :
    ∃ K : ℕ, ∀ X ≥ K, ∃ N : ℕ, ∀ n ≥ N,
    |total b n - incoming n - B avoid X| ≤ 3*ε := by
  obtain ⟨K,hK⟩ := ta ε he
  refine ⟨K,fun X hX => ?_⟩
  obtain ⟨t,ht⟩ := cutoff X
  refine ⟨t+X+1, fun n hn => ?_⟩
  let S := (Icc 1 (8^n)).image (run n)
  have hy := (powbound n n le_rfl).1
  have hx := (powbound X n (by omega)).1
  have g := hK X n hX hx S
  have f := hK n n (by omega) hy S
  have k := hK X n hX hx {1,2}
  unfold S at g f
  rw [full _ _ le_rfl,full _ _ hx] at g
  rw [full _ _ le_rfl,full _ _ hy] at f
  rw [identity n (by omega)]
  apply abs_le.mpr
  constructor <;> linarith only [abs_le.mp g,abs_le.mp f,abs_le.mp k,ht n (by omega)]

theorem iff_at_four (ta : Tail) (ch : Charge) : Converges ↔ Test := by
  constructor
  · intro hc ε he M
    obtain ⟨K,hK⟩ := approx ta (ε/3) (by positivity)
    obtain ⟨N,hN⟩ := hK K le_rfl
    have hz : B avoid K = 0 := by
      apply sum_eq_zero
      intro x hx
      obtain ⟨n,hn⟩ := hc x (mem_Icc.mp hx).1
      exact ite_eq_right (fun h => h n hn)
    refine ⟨M+N,by omega,?_⟩
    have ht := (abs_le.mp (hN (M+N) (by omega))).2
    linarith only [ht,hz]
  · intro h
    by_contra hb
    unfold Converges at hb
    push Not at hb
    obtain ⟨x,hx,hb⟩ := hb
    obtain ⟨d,hd,L,hL⟩ := ch avoid ⟨x,hb,hx⟩ avoid_inv
    obtain ⟨K,hK⟩ := approx ta (d/8) (by positivity)
    obtain ⟨N,hN⟩ := hK (K+L) (by omega)
    obtain ⟨n,hn,he⟩ := h (d/8) (by positivity) N
    have hs : d ≤ B avoid (K+L) := hL _ (by omega)
    linarith only [hs,(abs_le.mp (hN n hn)).1,he,hd]

theorem reduction (p : HighSources.Progression) (d : Visits.FloorInput) :
    Converges ↔ Test :=
  iff_at_four (HighSources.tail p) (charge (HighSources.tail p) (Visits.density d))

end AtFour

#print axioms AtFour.identity
#print axioms AtFour.approx
#print axioms AtFour.reduction
