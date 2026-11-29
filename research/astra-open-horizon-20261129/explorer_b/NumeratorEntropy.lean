import Std

namespace CollatzHorizon.NumeratorEntropy

def ones : List Bool → Nat
  | [] => 0
  | false :: w => ones w
  | true :: w => ones w + 1

def zeros : List Bool → Nat
  | [] => 0
  | false :: w => zeros w + 1
  | true :: w => zeros w

def beta : List Bool → Nat
  | [] => 0
  | false :: w => 2*beta w
  | true :: w => 3^ones w + 2*beta w

theorem threeOdd (n : Nat) : (3^n)%2 = 1 := by
  induction n with
  | zero => decide
  | succ n ih => rw [Nat.pow_succ, Nat.mul_mod, ih]

theorem fixedGradeInjective :
    ∀ u v, u.length = v.length → ones u = ones v → beta u = beta v → u = v := by
  intro u
  induction u with
  | nil => intro v hl _ _; cases v <;> simp_all
  | cons b u ih =>
    intro v hlen hg hb
    cases v with
    | nil => simp at hlen
    | cons c v =>
      have hl : u.length=v.length := by simpa using hlen
      cases b <;> cases c
      · simp only [ones, beta] at hg hb
        rw [ih v hl hg (by omega)]
      · simp only [ones, beta] at hg hb
        have hh := threeOdd (ones v)
        omega
      · simp only [ones, beta] at hg hb
        have hh := threeOdd (ones u)
        omega
      · simp only [ones, beta] at hg hb
        have he : ones u=ones v := by omega
        rw [he] at hb
        rw [ih v hl he (by omega)]

theorem support (w : List Bool) : beta w + 2^w.length ≤ 2^zeros w * 3^ones w := by
  induction w with
  | nil => decide
  | cons b w ih =>
    cases b <;> simp only [beta, zeros, ones, List.length_cons, Nat.pow_succ]
    · grind
    · have h : 3^ones w ≤ 2^zeros w * 3^ones w := by
        have h' : 1 ≤ 2^zeros w := Nat.pow_pos (by decide)
        simpa using Nat.mul_le_mul_right (3^ones w) h'
      grind

#print axioms fixedGradeInjective
#print axioms support

end CollatzHorizon.NumeratorEntropy
