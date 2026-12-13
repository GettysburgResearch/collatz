import Std

/-! Two adjacent inputs with the same outgoing carry.
The statements use a general odd block modulus 9 L with 3 dividing L.
DIGITAL.md uses L a positive power of three. -/
namespace TritBlock

private theorem halve (a : Nat) (P : Int) (hp : P % 2 = 1) (t : Int) :
    ∃ x k : Int, 2^a * x = t + P * k := by
  induction a generalizing t with
  | zero => exact ⟨t, 0, by simp⟩
  | succ a ih =>
    by_cases ht : t % 2 = 0
    · obtain ⟨x,k,h⟩ := ih (t/2)
      refine ⟨x, 2*k, ?_⟩
      rw [Int.pow_succ, Int.mul_comm ((2:Int)^a) 2, Int.mul_assoc, h,
          ← Int.mul_assoc P 2, Int.mul_comm P 2, Int.mul_assoc]
      omega
    · obtain ⟨x,k,h⟩ := ih ((t+P)/2)
      refine ⟨x, 1+2*k, ?_⟩
      rw [Int.pow_succ, Int.mul_comm ((2:Int)^a) 2, Int.mul_assoc, h,
          Int.mul_add P 1, Int.mul_one, ← Int.mul_assoc P 2, Int.mul_comm P 2,
          Int.mul_assoc]
      omega

private theorem solve (a : Nat) (P c t : Int) (hp : P % 2 = 1) (hP : 0 < P) :
    ∃ x k : Int, 0 ≤ x ∧ x < P ∧ 2^a*x+c=t+P*k := by
  obtain ⟨u,k,e⟩ := halve a P hp (t-c)
  refine ⟨u%P, k-2^a*(u/P), Int.emod_nonneg _ (by omega),
    Int.emod_lt_of_pos _ hP, ?_⟩
  have hh := congrArg (fun z : Int => 2^a * z) (Int.emod_add_mul_ediv u P)
  simp only [Int.mul_add, ← Int.mul_assoc] at hh
  rw [Int.mul_sub, ← Int.mul_assoc P, Int.mul_comm P ((2:Int)^a)]
  omega

def Pair (m L c z t : Int) : Prop :=
  ∃ x k : Int, 0 ≤ x ∧ x+1 < 9*L ∧ x%3 ≠ 2 ∧
    m*x+c = 9*L*k + (t-z) ∧ m*(x+1)+c = 9*L*k + (t+(m-z)) ∧
    0 ≤ t-z ∧ t+(m-z) < 9*L

private theorem witness (a : Nat) (L c z t : Int) (ho : L%2 = 1) (hl : L%3 = 0)
    (ht : t%3 = 0) (h1 : 2 ≤ (2:Int)^a) (h2 : (2:Int)^a < L)
    (hz : 1 ≤ z ∧ z ≤ 2) (hn : (2^a*2+c+z)%3 ≠ 0)
    (hr : L ≤ t ∧ t ≤ 3*L) : Pair (2^a) L c z t := by
  obtain ⟨x,k,l,r,e⟩ := solve a (9*L) c (t-z) (by omega) (by omega)
  have he : 9*L*k = 9*(L*k) := Int.mul_assoc _ _ _
  have hx : x%3 ≠ 2 := by
    intro bad
    have h : (2^a*x)%3 = (2^a*2:Int)%3 := by
      rw [Int.mul_emod, bad, Int.mul_emod ((2:Int)^a) 2 3]
      rfl
    omega
  refine ⟨x,k,l, by omega, hx, by omega, ?_, by omega, by omega⟩
  rw [Int.mul_add, Int.mul_one]
  omega

theorem two_pairs (a : Nat) (L c : Int) (ho : L%2 = 1) (hl : L%3 = 0)
    (h1 : 2 ≤ (2:Int)^a) (h2 : (2:Int)^a < L) :
    ∃ z : Int, (z = 1 ∨ z = 2) ∧
      Pair (2^a) L c z L ∧ Pair (2^a) L c z (3*L) := by
  obtain ⟨z, h, hn⟩ : ∃ z : Int, (z = 1 ∨ z = 2) ∧ (2^a*2+c+z)%3 ≠ 0 := by
    by_cases e : (2^a*2+c+1)%3 = 0
    · exact ⟨2, Or.inr rfl, by omega⟩
    · exact ⟨1, Or.inl rfl, e⟩
  refine ⟨z,h,?_,?_⟩ <;>
    exact witness a L c z _ ho hl (by omega) h1 h2 (by omega) hn (by omega)

end TritBlock
