import Std

/-!
The simultaneous cut used in FIRST_PASSAGE.md.
Words are physical (chronological), true for an odd departure.
A first hit read in reverse means that all proper physical suffixes
have smaller U than the complete word. No assertion here uses
a convergence assumption on the integer orbit.
-/

namespace IntegralOrbits.Passage

abbrev Word := List Bool

def score : Word → Int
  | [] => 0
  | b :: w => (if b then -13 else 22) + score w

def level : Word → Int
  | [] => 0
  | b :: w => (if b then 1 else -1) + level w

@[simp] theorem score_cat (u v : Word) : score (u ++ v) = score u + score v := by
  induction u with
  | nil => simp [score]
  | cons b u ih => simp [score, ih, Int.add_assoc]

@[simp] theorem level_cat (u v : Word) : level (u ++ v) = level u + level v := by
  induction u with
  | nil => simp [level]
  | cons b u ih => simp [level, ih, Int.add_assoc]

theorem bridge (w : Word) : 2*score w + 35*level w = 9*(w.length : Int) := by
  induction w with
  | nil => decide
  | cons b w ih => cases b <;> simp [level, score] <;> omega

def Strict (w : Word) : Prop := ∀ a b : Word, a ++ b = w → b ≠ [] → 0 < score b
def Quiet (w : Word) : Prop := ∀ a b : Word, a ++ b = w → score a ≤ 0
def Hit (k : Int) (w : Word) : Prop :=
  level w = k ∧ ∀ a b : Word, a ++ b = w → a ≠ [] → level b < k
def Positive (w : Word) : Prop :=
  ∀ a b : Word, a ++ b = w → a ≠ [] → 0 < level a

theorem before (p : Word) (h : Strict p) {u v : Word} (e : u ++ v = p) :
    score u ≤ score p := by
  by_cases hv : v = []
  · simp [hv] at e
    rw [e]
    omega
  have := h u v e hv
  rw [← e, score_cat]
  omega

theorem prepend (p : Word) (b : Bool) (hp : Strict p) (h : score (b::p) > 0) :
    Strict (b::p) := by
  rintro (_|⟨a,u⟩) v e hv
  · simp only [List.nil_append] at e
    rw [e]
    exact h
  · simp only [List.cons_append,List.cons.injEq] at e
    exact hp u v e.2 hv

theorem stayQuiet (p a : Word) (b : Bool) (hp : Strict p) (ha : Quiet a)
    (h : score (b::p) ≤ 0) : Quiet (b :: (p++a)) := by
  rintro (_|⟨c,u⟩) v e
  · simp [score]
  simp only [List.cons_append,List.cons.injEq] at e
  rcases e with ⟨rfl,e⟩
  simp only [score] at h ⊢
  rcases List.append_eq_append_iff.mp e with ⟨z,hz,_⟩|⟨z,hz,hv⟩
  · have := before p hp hz.symm
    omega
  · have := ha _ _ hv.symm
    rw [hz,score_cat]
    omega

theorem existence (w : Word) : ∃ p a : Word, p ++ a = w ∧ Strict p ∧ Quiet a := by
  induction w with
  | nil =>
    refine ⟨[],[],rfl,?_,?_⟩
    · intro a b he hb
      exact False.elim (hb (List.append_eq_nil_iff.mp he).2)
    · intro a b he
      simp [(List.append_eq_nil_iff.mp he).1,score]
  | cons b w ih =>
    rcases ih with ⟨p,a,rfl,hp,ha⟩
    by_cases h : score (b::p) > 0
    · exact ⟨b::p,a,rfl,prepend p b hp h,ha⟩
    refine ⟨[],b :: (p++a),rfl,?_,stayQuiet p a b hp ha (by omega)⟩
    intro u v he hv
    exact False.elim (hv (List.append_eq_nil_iff.mp he).2)

theorem uniqueness {p a q b : Word} (hp : Strict p) (ha : Quiet a)
    (hq : Strict q) (hb : Quiet b) (he : p++a=q++b) : p=q ∧ a=b := by
  rcases List.append_eq_append_iff.mp he with ⟨z,hz,hz'⟩|⟨z,hz,hz'⟩
  · by_cases h : z = []
    · simp [h] at hz hz'
      exact ⟨hz.symm,hz'⟩
    have := hq p z hz.symm h
    have := ha z b hz'.symm
    omega
  · by_cases h : z = []
    · simp [h] at hz hz'
      exact ⟨hz,hz'.symm⟩
    have := hp q z hz.symm h
    have := hb z a hz'.symm
    omega

theorem quiet_bill {a : Word} (h : Quiet a) : 9*(a.length : Int) ≤ 35*level a := by
  have := h a [] (List.append_nil a)
  have := bridge a
  omega

theorem quiet_positive {a : Word} (h : Quiet a) : Positive a := by
  intro b c e hb
  have := h b c e
  have := bridge b
  have hlen : b.length ≠ 0 := by simpa using hb
  omega

theorem positive_cat {p a : Word} (h : Quiet a) :
    Positive (p++a) ↔ Positive p := by
  constructor
  · intro hfull b c e hb
    apply hfull b (c++a) _ hb
    rw [← List.append_assoc,e]
  · intro hp b c e hb
    rcases List.append_eq_append_iff.mp e with ⟨z,hz,_⟩|⟨z,hz,hz'⟩
    · exact hp b z hz.symm hb
    by_cases h' : z = []
    · simp [h'] at hz
      subst b
      exact hp p [] (List.append_nil p) hb
    have h₁ := quiet_positive h _ _ hz'.symm h'
    have h₂ : 0 ≤ level p := by
      by_cases h₃ : p = []
      · simp [h₃, level]
      exact Int.le_of_lt (hp p [] (List.append_nil p) h₃)
    rw [hz,level_cat]
    omega

theorem hit_iff (k : Int) (w : Word) : Hit k w ↔ level w = k ∧ Positive w := by
  constructor
  · rintro ⟨hw,h⟩
    refine ⟨hw,?_⟩
    intro a b e ha
    specialize h a b e ha
    rw [← e,level_cat] at hw
    omega
  · rintro ⟨hw,h⟩
    refine ⟨hw,?_⟩
    intro a b e ha
    specialize h a b e ha
    rw [← e,level_cat] at hw
    omega

theorem hit_cut {p a : Word} (ha : Quiet a) (k : Int) :
    Hit k (p++a) ↔ Hit (k-level a) p := by
  rw [hit_iff,hit_iff,positive_cat ha,level_cat]
  constructor <;> rintro ⟨h,hp⟩ <;> exact ⟨by omega,hp⟩

theorem boundary {p : Word} (hp : Hit 0 p) : p = [] := by
  by_cases h : p = []
  · exact h
  have := hp.2 p [] (List.append_nil p) h
  simp [level] at this

theorem simultaneous {w : Word} {k : Int} (hw : Hit k w) :
    ∃ p a : Word, p++a=w ∧ Strict p ∧ Quiet a ∧
       Hit (k-level a) p ∧ 9*(a.length : Int) ≤ 35*level a ∧
       level a ≤ k ∧ (level a = k → p = []) ∧
       ∀ q b : Word, q++b=w → Strict q → Quiet b → p=q ∧ a=b := by
  obtain ⟨p,a,rfl,hp,ha⟩ := existence w
  have hh := (hit_cut ha k).mp hw
  refine ⟨p,a,rfl,hp,ha,hh,quiet_bill ha,?_,?_,?_⟩
  · have ht := hh.1
    by_cases h : p = []
    · simp [h,level] at ht
      omega
    have h₁ := (hit_iff _ _).mp hh |>.2 p [] (List.append_nil p) h
    omega
  · intro e
    rw [e, Int.sub_self] at hh
    exact boundary hh
  · intro q b he hq hb
    exact uniqueness hp ha hq hb he.symm

#print axioms simultaneous
#print axioms hit_cut
#print axioms bridge

end IntegralOrbits.Passage
