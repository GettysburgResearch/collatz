# A minimum rank with a terminal reset and swap

**Status.** A finite system of sufficient coefficient inequalities would imply that every positive ordinary orbit reaches 1. Its entire nonnegative affine subclass is impossible, using the source-qualified weak-rank bound from WEAK_RATIONAL_UNIT_BOUND.md. The nonlinear inequalities below remain a sufficient condition. No global witness was obtained.

## A two-score sufficient condition

Write the shortcut map as T(2m)=m, T(2m+1)=3m+2. Start a mixed-radix word at c=1 followed by unary append symbols a,b,e,f,g representing 2x, 2x+1, 3x, 3x+1, 3x+2 respectively. The terminal d reads one of two scores. Each append carries the ordinary residue r modulo 3 and changes a vector of two natural scores by a coordinatewise monotone polynomial map P[s,r] with nonnegative integer coefficients. At c use a fixed natural vector. Write Q_i(w) for coordinate i after the prefix w has been read.

Require the six ordinary carry comparisons ae≥ea, af≥eb, ag≥fa, be≥fb, bf≥ga, bg≥gb in both coordinates, for each prefix residue and all input vectors. Require the three head comparisons ce≥cb, cf≥caa, cg≥cab in both coordinates at the fixed initial vector. The words on each side have the same end residue, so every suffix of monotone maps preserves all nine comparisons. These rules normalize a word made from a canonical binary prefix followed by a ternary digit by propagating the digit left to the head. Coefficientwise domination suffices for the six comparisons of polynomial maps.

At the right boundary use the following two inequalities, for both i=0,1 and every residue r, with u the prefix score vector.

- Even reset: P[a,r]_i(u) ≥ u_0 + 1_{r=1}.
- Odd swap: P[b,r]_i(u) ≥ P[g,r]_{1−i}(u).

For an ordinary positive n let can(n) be c followed by its binary digits after the initial one, interpreted as a or b. The rank min_i Q_i(can(n)) weakly decreases at each step from n≥2. For an even input the right side after the reset is the actual coordinate 0 of the new word. For odd n≥3, the odd boundary compares to a permutation of both coordinates of the new mixed word. Normalization can only decrease them. At an even n≡2 modulo 3 both coordinates exceed the new minimum by at least one. Every infinite positive orbit avoiding 1 has infinitely many such steps. Odd runs are finite because each odd step reduces v₂(n+1) by one. A tail of only even steps is also impossible. Every run of at least one odd step ends at an even input congruent to 2 modulo 3. Thus any witness is a complete ordinary Collatz certificate.

## An induced weak scalar excludes affine witnesses

Assume a candidate as above. Let r=v₂(n+1), write n=2^r(2h+1)−1, and define the natural score

    B(n) = Q_0(can(h) f^r)  if h≥1,
    B(n) = Q_0(c f^(r−1))  if h=0.

The second case consists of the positive Mersenne inputs 2^r−1, r≥1. The mixed words represent the actual value after r consecutive odd steps and one even step, namely (3^r(2h+1)−1)/2. For h=0 this equals f^(r−1)(1).

**Claim.** B(n)≥B(Tn) for every n≥2.

For odd n with h≥1 one has Tn=2^(r−1)(2f(h)+1)−1. Normalize the initial can(h) f in the definition of B(n) before applying the remaining f symbols. The resulting coordinate bounds B(Tn) from above. For a Mersenne n with r≥2, the new h is 1 and B(Tn) is literally the same score Q_0(c f^(r−1)).

For an even input n=2m the left side is Q_0(can(m)). Write m=2^s(2h+1)−1. For h≥1 the word can(m) is can(h) a b^s. When s>0 apply the odd terminal rule at the final b, commute g left through the preceding b's by bg→gb and then through a by ag→fa. The new word is can(h) f a b^(s−1). Iterate until reaching can(h) f^s a. The current coordinate, whatever its parity of swaps, resets at the terminal a to coordinate 0 of can(h) f^s. This is B(m). The same last even rule works directly when s=0. If m=2^s−1 with s≥2, the initial word c b^(s−1) first takes one terminal odd rule. Move g to the head and use cg→cab, obtaining c a b^(s−1). The preceding macro with prefix c now ends at c f^(s−1) and resets to coordinate 0, as required. For m=1 both sides are Q_0(c). This proves the claim for every ordinary edge in scope.

If the digit maps are affine over the naturals, Q_0 is a natural-weight rational series on mixed words, by homogenization and a finite product with the residue core. B is likewise N-rational on ordinary binary words. For h≥1, an unambiguous finite-state transducer copies the binary prefix representing h, discards its following zero, and translates all trailing ones into f. It guesses that final zero and accepts only if no later zero is seen. The disjoint all-ones branch translates all digits after the leading one into f. Product with the mixed-word weighted matrices gives a nonnegative integer linear representation. This is an exact reading of B even on Mersenne inputs.

On powers of two, B(2^k)=Q_0(can(2^(k−1))) for k≥1. Every binary zero appended to 2^j with j even forces a unit increase in coordinate 0 by the even boundary comparison, and the other appended zeros preserve weak increase. Consequently B is unbounded on the ternary units. The source-qualified weak N-rational unit bound in WEAK_RATIONAL_UNIT_BOUND.md contradicts this. In particular taking a minimum of two natural-weight rational series can escape direct closure under rational operations, yet these specific mixed-word reset inequalities still imply an impossible weak rational score.

The same scalarization uses only a common target coordinate at every even reset and a prescribed comparison to some next coordinate at each odd rule. Swapping is one concrete such policy. Polynomial compositions also give B weakly decreasing, but B need not then be an N-rational binary score. A degree bound on each digit map gives no degree bound on arbitrarily long compositions.

## Evidence dependencies

The weak N-rational unit bound rests on the pinned outside Nashida Lean sources and Wren's precursor theorem, with the exact source premises and attributable scope in WEAK_RATIONAL_UNIT_BOUND.md. Neither that dependency nor the present deduction asserts an unconditional Collatz solution.

## One bounded nonlinear test

The full two-coordinate, three-residue model was tested once, with initial vector (0,0), six monomials (1,x,y,x²,xy,y²), each coefficient at most 2 and each represented intermediate coefficient at most 16. At least one binary map must use a quadratic monomial. The solver reported bounded UNSAT (exit 20) on 157,968 variables and 2,187,302 clauses. CNF SHA-256 is 0978809101b31361ea610e21b57cfefab4b129bd3c7b37ebfabfb48873d4743e. This is a solver report without an independently replayed UNSAT proof. It says nothing about larger bounds or unrestricted nonlinear certificates.

The adjacent reset_swap.patch applies the terminal policy to both the encoder and the independent Python-integer algebraic verifier from nonlinear/ at commit 9bb578e2e099688eb3a45401ebff920e21a3ea78. To replay, copy search_vector_polynomial.py and check_vector_polynomial.py from that directory into a temporary directory, apply the patch there with patch -p1, then run check_reset_swap_control.py on that directory. The checker accepts the proper subsystem omitting the odd boundary with both score outputs equal to x+1 on binary digits and x+2 on ternary digits. Restoring the odd boundary rejects this control. Forty fixed-seed polynomial compositions were independently identified by evaluations on a 5 by 5 grid, which determines their quartic coefficients.

The full command uses PYTHONHASHSEED=0 and the patched search_vector_polynomial.py with --coefficient-bound 2 --arithmetic-bound 16 --seconds 1200, default seed 811, and separate --output and --cnf-root temporary paths. It uses the upstream rewriting-collatz NaturalEncoder commit 8a4dfda60f97a6d33ff0a24fdfa7a172d4bec340 and stable CaDiCaL binary SHA-256 fc50b94cbef7550ba5b8e4b3b21724ad10a34834da51f65195225d6f946b92da. The solver itself does not participate in the mathematical exclusions.
