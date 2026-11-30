# A full local Lean proof of the universal square criterion

**Kernel-checked conditional equivalence.** For the positive shortcut map let \(R(n)\) mean that a finite iterate is 1. The theorem proved in [FullSquareCriterion.lean](FullSquareCriterion.lean) is
\[
 \bigl(\forall n>0,\ R(n)\bigr)\quad\longleftrightarrow\quad
 \bigl(\forall n>0,\ R(n)\leftrightarrow R(n^2)\bigr).
\]
The right-hand side is open. The new file imports [SquareCompatibility.lean](SquareCompatibility.lean) and uses no outside analytic result or verifier. The earlier [three-family criterion](SQUARE_COMPATIBILITY_RIGIDITY.md) has a narrower hypothesis and a different downstream proof. The proof here formalizes the universal conditional equivalence directly. Its square premise remains open.

Suppose \(f\) is constant on true shortcut edges and \(f(n)=f(n^2)\) for all \(n\). The polynomial collision at \(67+2^{20}h\) and the \(1+4h\) shortcut identity already prove \(f(n)=f(3n)\) for odd \(n\) divisible by \(3^7\) in the imported module. Write \(P(n)\) for this tripling equality. If \(n\) is any odd multiple of three, then \(n^8\) is divisible by \(3^7\). Triple eight times, starting at \(n^8\), and apply square compatibility at three successive powers each of \(n\) and \(3n\). This gives \(P(n)\).

For an odd ternary unit \(x\) let \(y=x^{128}\). The elementary residue checks give \(y\equiv1\bmod512\) and \(y\bmod9\in\{1,4,7\}\). Choose \(e=108,364,236\), respectively, so that
\[
      2^e y\equiv1\pmod9,\qquad 3^e y\equiv369\pmod{512}.
\]
Then \(w=(2^e y-1)/3\) is odd and divisible by three. Its ordinary path reaches \(y\), and \(P(w)\) makes \(f(y)=f(2^e y-1)\). Since \(T(2h-1)=3h-1\) for \(h>0\), we obtain \(f(2^e y-1)=f(3^e y-1)\). At adjacent bases \(368,369\) both nine-step endpoints are 20 with grade three, so the last quantity is \(f(3^e y)\) by the exact affine lift. Repeated use of tripling on odd multiples of three makes this \(f(3y)\). Consequently \(P(y)\); the same nonunit tripling then gives \(f(y)=f(3^{128}y)\). By the seven square identities from \(x\) and \(3x\) this is \(P(x)\). Removing factors of two gives \(P\) on every positive integer.

The final descent verifies the original [PR146 three-ray proof](https://github.com/GettysburgResearch/collatz/blob/6863d298187af8b2619efbf78cc4b0aa8e627393/research/upper-bit-mergers/THREE_RAY.md). For \(G(v)=f(v-1)\), one has \(G(2h)=G(3h)\). Further, \(T(3(8h-1))=4(9h-1)\), giving \(G(8h)=G(9h)=G(4h)\). If \(h\) is odd, some \(j\in\{2,3,4,5\}\) gives \(3^j h\equiv5\bmod8\) or \(3^j h\equiv3\bmod16\). Each class has an explicit adjacent merger. Thus \(G(4h)=G(3^j h)=f(3^j h)=f(h)\). At even \(h\) the same equality follows by halving, using \(G(8u)=G(4u)\). Strong induction now gives \(f(n)=f(1)\) for every \(n>0\). Evens halve, inputs \(4h+1>1\) reach \(3h+1\) in two steps, and \(f(4h-1)=f(h)\).

The formal statement defines \(R(n)\) as the actual existence of a natural iteration count and proves true-edge invariance, including the return from the successor of 1. Taking \(f\) to be this proposition completes the nontrivial implication. The opposite implication uses positivity of a square.

**Verification.** Both modules were compiled locally using Lean 4.36.0. For an empty temporary module directory, compile SquareCompatibility.lean into it as SquareCompatibility.olean, place that directory in LEAN_PATH, and invoke Lean on FullSquareCriterion.lean. The three axiom reports for square_implies_tripling, tripling_implies_constant and positive_collatz_iff_square_compatibility list only propext, Classical.choice and Quot.sound. The finite moduli in the new unit transfer are 512 and 9, and its three exponents are displayed above. The statements quantify over all positive inputs.
