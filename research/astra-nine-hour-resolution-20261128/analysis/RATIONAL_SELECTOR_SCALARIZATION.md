# Scalarizing the two recurrent residue selectors

Let \(T(2n)=n,\ T(2n+1)=3n+2\). Call a function on positive integers
\(\mathbb N\)-rational if a finite weighted automaton on its canonical
binary numeral gives its value, using natural entries, ordinary addition
and ordinary multiplication. Constants, sums and pointwise products have
such representations, by a one-state automaton, direct sum and tensor
product, respectively. An additive reader with nonnegative transition costs
is representable by adding an accumulator coordinate. Fixed congruence
guards can be imposed by a finite product with their deterministic
automata. Reversal exchanges initial and final weights and transposes the
digit matrices. Including or omitting the fixed leading one does not
affect this class.

**Written consequence of an external impossibility theorem.** There is no
\(\mathbb N\)-rational function \(V\) which is nonincreasing on every
nonterminal step and drops by at least one on every even input congruent to
two modulo three. The same exclusion holds with strict decrease on every
odd input congruent to two modulo three. These conclusions apply to the
corresponding one-hot matrix selectors, irrespective of their intermediate
dimension. They do not prove that a positive orbit is nonconvergent.

The outside input is Nashida's Corollary 10.13, which excludes a
nonnegative natural weighted binary automaton dropping by at least one on
*every* step from \(n\ge2\). The exact statement
\(\texttt{noRankAuto}\), its MSB and LSB conventions and its quantification
over all finite state sets were inspected at the pinned source. Its Lean
build was not replayed in this lane.
[Pinned external statement and proof](https://github.com/harappa/collatz-arctic-interpretation-barriers/blob/de961be6671b2084ae0189a3572b674c60788456/CollatzProof/Arctic/Nat/RankAuto.lean#L71)

## An even input congruent to two

Assume such a \(V\) exists. Mark each even input congruent to two modulo
three. Let \(K(n)\) count the number of unmarked steps before the next
marked input, using the ordinary map even at one for this definition.
Its value is explicit:
\[
 K(n)=
 \begin{cases}
 0,&n\text{ even},\ n\equiv2\pmod3,\\
 v_2(n+1),& n\text{ odd},\ 3\nmid n,\\
 1+v_2(n/2+1),&n\text{ even},\ n\equiv1\pmod3,\\
 v_2(n)+v_2(n/2^{v_2(n)}+1),&3\mid n .
 \end{cases}                                                        \tag{1}
\]
An odd input has exactly \(v_2(n+1)\) consecutive odd steps before its
next even state, from \(T^j(n)+1=(3/2)^j(n+1)\) during these steps.
Immediately after an odd step the state has residue two, and all
subsequent odd steps retain it. An unmarked even unit has residue one
and its next state has residue two. A multiple of three first takes
\(v_2(n)\) even steps before its first odd departure. These facts prove
(1). In particular every infinite positive orbit has infinitely many
marks. The function \(K\) is \(\mathbb N\)-rational. The expressions in
(1) count the trailing zero run, the trailing one run, or the initial zero
run and next one run in least-significant-first reading. The third case
ignores one zero first. Each such run count has a deterministic
nonnegative additive reader.

Weak descent of \(V\), strict on the marks, would ensure termination.
Otherwise infinitely many marks make \(V\) negative. Consider now any
unit \(n\) and its resulting finite path to one, ending before the
departure at one. All visited states are units. Let \(E_i,O_i\) be the
counts of even and odd departures in residue \(i\bmod3\). The only
moves from two to one modulo three are the \(E_2\) departures, and the
moves from one to two are exactly \(E_1+O_1\). Hence
\(E_2-E_1-O_1\ge-1\). If \(E=E_1+E_2\), then \(2E_2\ge E-1\).
All odd steps increase the positive real height and all even steps halve
it, so \(1\ge n2^{-E}\). Summing the guaranteed \(V\)-gaps gives
\[
                    2V(n)\ \ge\ 2E_2\ \ge\ \log_2 n-1.              \tag{2}
\]
This inference uses the hypothetical selector's own termination implication.
It adds no independent assumption that all orbits converge.

On every unmarked step \(K(n)-K(Tn)=1\). On a marked step \(n\to n/2\),
formula (1) gives
\[
       K(Tn)\le\log_2 n+2\le 2V(n)+3 .                              \tag{3}
\]
In fact the first inequality is deliberately loose: for an odd \(n/2\)
use \(v_2(n/2+1)\), and for an even \(n/2\) use
\(1+v_2(n/4+1)\). Define the natural automaton value
\[
                         Z(n)=(V(n)+4)^2+K(n).
\]
It drops by at least one on unmarked steps. On a marked step its square
term drops by at least \((V(n)+4)^2-(V(n)+3)^2=2V(n)+7\); equation
(3) bounds the possible increase in \(K\). The conclusion contradicts
Nashida's theorem. The quadratic term makes an explicit finite-state
scalar rank out of the lexicographic pair.

## An odd input congruent to two

Assume instead that \(V\) drops on odd inputs in residue two. Choose a
small positive rational \(\lambda\) with
\(\lambda\log_2(5/3)<1\), and a rational \(a\) with
\(\log_2(5/3)<a<1\). Add to \(V(n)\) the nonnegative function
\(\lambda\log_2 n+p_{n\bmod3}\) where \(p_2=0\) and
\(p_0=p_1=\lambda a\). An unmarked even step drops this extra function
by at least \(\lambda(1-a)>0\). On an unmarked odd step from
\(n\ge3\), the residue passes from zero or one to two, while
\(Tn/n\le5/3\). Its drop is at least
\(\lambda(a-\log_2(5/3))>0\). On a marked odd step the \(V\)-drop
pays the log increase, leaving at least \(1-\lambda\log_2(5/3)>0\).
Thus the total function has a uniform strictly positive step gap.

Approximate \(\log_2 n\) uniformly by the binary payload length plus a
nonnegative rational lookup on a fixed number of leading mantissa digits.
This is possible by uniform continuity on \([1,2]\). Use small enough
error to preserve a uniform positive gap, and scale all coefficients
to nonnegative integers. The added terms are then \(\mathbb N\)-rational.
The resulting fully strict natural automaton contradicts the same theorem.

## The append certification of logarithmic growth

For the specific sufficient matrix test in the [signed-step
note](SIGNED_BINARY_DESCENT.md), the coordinator observed another
nonnegative realization. Suppose the two binary append difference columns
\(M_sD-D\) have core entries at least \(L\) and all other entries
nonnegative. Write \(u\) for the indicator column of the core. Choose
positive integers \(K,A\) such that \(A/K<L\) and
\((A/K)\log_2(3/2)>R\). The columns
\(b_s=K(M_sD-D)-Au\) are nonnegative. Digit matrices
\[
                  \begin{pmatrix}M_s&b_s\\0&1\end{pmatrix}
\]
with initial row \((C,KV(1))\) and final last-coordinate column
realize \(KV(n)-A\lfloor\log_2 n\rfloor\). Indeed the one-hot core has
total one at each prefix, so each new letter adds the corresponding
difference in \(KV\), less \(A\). A nonnegative lookup on finitely many
leading digits, after adding a constant, approximates the negative
mantissa term \(-A\log_2(n/2^{\lfloor\log_2n\rfloor})\).
Taking a common scaling of \(K,A\) permits integral rounding with error
smaller than the strict gaps. The resulting natural weighted rank is
uniformly strict on every nonterminal positive step. Nashida therefore
also excludes this append-certified realization when \(L,R\) are
rational with the stated margin. The abstract inequality (1) of the
signed-step note permits other kinds of functions and growth proofs.
