import IsoSteer
import IsoPair

/-!
A shared low binary word isolates any designated least-grade arm and
coalesces the others. Only the other arms' positive-grade intercepts
are required to be units modulo three. No density hypothesis is used.
-/

namespace Iso

private lemma select_pair (S : Finset Arm) (hs : 1<S.card)
    (f : Arm → ℕ) (a L M K : ℕ) (hk : K=6*(L+10*M+1))
    (hb : ∀ X ∈ S, K+2*a ≤ 2*f X+3*M ∧ f X ≤ K+M) :
    ∃ B ∈ S, ∃ C ∈ S, B ≠ C ∧ f B ≤ f C ∧
      ∀ X ∈ S, X≠B → X≠C → a+L+2*(f C-f B) < f X := by
  obtain ⟨B,hB,hmin⟩ := S.exists_min_image f (Finset.card_pos.mp (by omega))
  have hcard := Finset.card_erase_add_one hB
  obtain ⟨C,hC',hmin'⟩ := (S.erase B).exists_min_image f (Finset.card_pos.mp (by omega))
  obtain ⟨hCB,hC⟩ := Finset.mem_erase.mp hC'
  have h₁ := hmin C hC
  by_cases h : ∀ X ∈ S, X≠B → X≠C → a+L+2*(f C-f B) < f X
  · exact ⟨B,hB,C,hC,hCB.symm,h₁,h⟩
  push Not at h
  obtain ⟨D,hD,hDB,hDC,hd⟩ := h
  have h₂ := hmin' D (Finset.mem_erase.mpr ⟨hDB,hD⟩)
  refine ⟨C,hC,D,hD,hDC.symm,h₂,?_⟩
  intro X hX _ _
  have h3 := hb B hB
  have h4 := hb D hD
  have h5 := hb X hX
  omega

private lemma safe_tie (A : Arm) (S : Finset Arm) (hs : 1<S.card) (hn : A∉S)
    (hg : ∀ X ∈ S, ok X ∧ A.g ≤ X.g) (L : ℕ) :
    ∃ u : Word, ∃ B ∈ S, ∃ C ∈ S, B ≠ C ∧ (run B u).g = (run C u).g ∧
      ∀ X ∈ S, (run A u).g+L < (run X u).g := by
  let M := A.g + S.sup (fun X => X.g+(off A X).natAbs)
  let K := 6*(L+10*M+1)
  let v := freeze A K
  let f := fun X => (run X v).g
  have hv : f A=A.g := (frozen A K).1
  have hband : ∀ X ∈ S, K+2*(f A) ≤ 2*f X+3*M ∧ f X ≤ K+M := by
    intro X hX
    have h0 : X.g+(off A X).natAbs ≤ S.sup (fun Y => Y.g+(off A Y).natAbs) :=
      Finset.le_sup (f:=fun Y => Y.g+(off A Y).natAbs) hX
    obtain ⟨h1,h2⟩ := hg X hX
    have h3 := freeze_band A X K h1 h2 (by rintro rfl; contradiction)
    change K+2*X.g ≤ 2*f X+(off A X).natAbs ∧ f X ≤ X.g+K at h3
    unfold M
    omega
  obtain ⟨B,hB,C,hC,hne,hle,hsep⟩ := select_pair S hs f (f A) L M K rfl hband
  have hm := hband B hB
  have hk : K=6*(L+10*M+1) := rfl
  have hlt : f A+L < f B := by omega
  obtain ⟨w,h1,h2,h3⟩ := protected_tie (run A v) (run B v) (run C v)
    (show f A < f B by omega) hle
  refine ⟨v++w,B,hB,C,hC,hne,by simp only [run_append,h3],?_⟩
  intro X hX
  simp only [run_append]
  change (run (run A v) w).g ≤ f A + 2*(f C-f B) at h1
  change (run (run B v) w).g + f A ≥ f B + (run (run A v) w).g at h2
  by_cases hb : X=B
  · rw [hb]; omega
  by_cases hc : X=C
  · rw [hc]; omega
  have h4 := hsep X hX hb hc
  have h5 : f X ≤ (run (run X v) w).g := (run_grade (run X v) w).1
  omega

theorem reduce (A : Arm) (S : Finset Arm) (hs : 1<S.card) (hn : A∉S)
    (hg : ∀ X ∈ S, ok X ∧ A.g ≤ X.g) :
    ∃ w : Word, (∀ X ∈ S, (run A w).g < (run X w).g) ∧
      (S.image (fun X => run X w)).card < S.card := by
  let I := insert A S
  let P := Fintype.card (↥I → Bool)
  obtain ⟨N,hN⟩ := uniform_merge P
  obtain ⟨u,B,hB,C,hC,hne,ht,hguard⟩ := safe_tie A S hs hn hg (P+N)
  let F := fun i : ↥I => run i.1 u
  let a : ↥I := ⟨A,Finset.mem_insert_self _ _⟩
  let b : ↥I := ⟨B,Finset.mem_insert_of_mem hB⟩
  let c : ↥I := ⟨C,Finset.mem_insert_of_mem hC⟩
  obtain ⟨v,hv,hd⟩ := balance F P le_rfl b c ht
  obtain ⟨w,hw,he⟩ := hN _ _ hv
  refine ⟨(u++v)++w,?_,?_⟩
  · intro X hX
    let x : ↥I := ⟨X,Finset.mem_insert_of_mem hX⟩
    have h1 := hd a x
    have h2 : (F a).g+(P+N) < (F x).g := hguard X hX
    have h3 := (run_grade (run (F a) v) w).2
    have h4 := (run_grade (run (F x) v) w).1
    simp only [run_append]
    change (run (run (F a) v) w).g < (run (run (F x) v) w).g
    omega
  · apply lt_of_le_of_ne Finset.card_image_le
    intro heq
    have hinj := Finset.card_image_iff.mp heq
    apply hne
    apply hinj hB hC
    simp only [run_append]
    exact he

/-- The entire isolation statement on finite families of actual affine arms. -/
theorem isolate (A : Arm) (S : Finset Arm) (hn : A∉S)
    (hg : ∀ X ∈ S, ok X ∧ A.g ≤ X.g) :
    ∃ w : Word, (∀ X ∈ S, (run A w).g < (run X w).g) ∧
      (∀ X ∈ S, ∀ Y ∈ S, run X w = run Y w) := by
  generalize hk : S.card = k
  induction k using Nat.strong_induction_on generalizing S A with
  | ind k ih =>
    by_cases hs : 1<S.card
    · obtain ⟨u,h1,h2⟩ := reduce A S hs hn hg
      let R := S.image (fun X => run X u)
      have hn' : run A u ∉ R := by
        intro ha
        obtain ⟨X,hX,he⟩ := Finset.mem_image.mp ha
        have := h1 X hX
        rw [he] at this
        omega
      have hg' : ∀ Z ∈ R, ok Z ∧ (run A u).g ≤ Z.g := by
        intro Z hZ
        obtain ⟨X,hX,rfl⟩ := Finset.mem_image.mp hZ
        exact ⟨run_ok (hg X hX).1 u,(h1 X hX).le⟩
      obtain ⟨w,h3,h4⟩ := ih R.card (by rw [← hk]; exact h2) (run A u) R hn' hg' rfl
      refine ⟨u++w,?_,?_⟩
      · intro X hX
        simp only [run_append]
        exact h3 _ (Finset.mem_image_of_mem (fun X => run X u) hX)
      · intro X hX Y hY
        simp only [run_append]
        exact h4 _ (Finset.mem_image_of_mem (fun X => run X u) hX)
          _ (Finset.mem_image_of_mem (fun X => run X u) hY)
    · let K := S.sup (fun X => (off A X).natAbs) + 1
      refine ⟨freeze A K,?_,?_⟩
      · intro X hX
        obtain ⟨h1,h2⟩ := hg X hX
        have h3 := freeze_band A X K h1 h2 (by rintro rfl; contradiction)
        have h4 : (off A X).natAbs ≤ S.sup (fun Y => (off A Y).natAbs) :=
          Finset.le_sup (f:=fun Y => (off A Y).natAbs) hX
        have h5 : (off A X).natAbs < K := Nat.lt_succ_of_le h4
        rw [(frozen A K).1]
        dsimp only at h3
        omega
      · intro X hX Y hY
        rw [Finset.card_le_one.mp (le_of_not_gt hs) X hX Y hY]

/-- In the original end-to-end coordinates, the compared values are obtained
by one and the same low-digit prefix on every positive completion. -/
theorem isolate_values (A : Arm) (S : Finset Arm) (hn : A∉S)
    (hg : ∀ X ∈ S, ok X ∧ A.g ≤ X.g) :
    ∃ (t : ℕ) (r : ℤ) (F : Arm → Arm), 0 ≤ r ∧ r < 2^t ∧
      (∀ X z, shortcut^[t] (value X (2^t*z+r)) = value (F X) z) ∧
      (∀ X ∈ S, (F A).g < (F X).g) ∧ (∀ X ∈ S, ∀ Y ∈ S, F X = F Y) := by
  obtain ⟨w,h₁,h₂⟩ := isolate A S hn hg
  exact ⟨w.length,bits w,fun X => run X w,(bits_bound w).1,(bits_bound w).2,
    fun X z => (run_value X w z).symm,h₁,h₂⟩

#print axioms reduce
#print axioms isolate
#print axioms isolate_values

end Iso
