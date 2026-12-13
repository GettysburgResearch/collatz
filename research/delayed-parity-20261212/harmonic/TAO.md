# One extra trit and a positive inverse family

**PROPOSED written proof.** This is a dependency note for [the signed slice](CURRENT.md).
The point is to keep the input to a single published argument. We derive the two
comparisons used there from [Tao, arXiv:1909.03562v7](https://arxiv.org/pdf/1909.03562v7),
**Proposition 7.3, (7.10)**, and elementary estimates. The external proposition
is assumed as stated. No Lean verification is claimed.

These are special cases or variants of prior work. The proof follows Tao §§6–7,
the transfer in [PR225, Local progression laws](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
and the record construction in [PR231, Record cones](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md).
See also [PR230, formal guide](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/pressure/FORMAL.md).
We need one extra trit with the raw time retained, and only **logarithmic**
density. We do not require joint comparison at a growing number of extra
trits, a local Gaussian law or a natural density theorem.

Use the positive shortcut map \(T(2v)=v,\ T(2v+1)=3v+2\).
Write \(q_t(x)\) for the number of odd inputs in steps \(0,\ldots,t-1\),
\(d(x)=3\mathbf1_{x\equiv2\pmod3}-1\). All logarithms are natural unless marked.

## 1. Comparisons used below

For every \(A>0\), any interval I of H consecutive positive integers and
every \(t\ge\lfloor(\log_2 H)/4\rfloor\), we have

\[
 \sup_{|g|\le1}\left|\sum_{x\in I}d(x)g(q_t(x),T^tx)\right|
            \ll_A H(1+\log H)^{-A}.                               \tag{1}
\]

For every \(y\ge3\) prime to three, uniformly in the choice of target,

\[
 \liminf_{X\to\infty}\frac1{\log X}
          \sum_{x\le X:\,T^t x=y\text{ for some }t\ge0}\frac1x
                   \gg 1/y.                                      \tag{2}
\]

The limit is taken for each fixed y. The statement does not impose a
uniform convergence date.

## 2. The extra trit with the clock fixed

Take independent gaps \(G_i\) with \(\Pr(G_i=g)=2^{-g}\) for positive
integers g. Write \(S_i=\sum_{j\le i}G_j\) and
\(Z_n=\sum_{i\le n}3^{i-1}2^{-S_i}\), reading the outermost gap first.
For a dyadic rational z use the residue obtained by inverting two.
For \(h=n+1\), \(Q=3^h\), let

\[
 p_s(a)=\Pr(S_n=s,\ Z_n\equiv a\bmod Q),\qquad
 p_s^*(a)=\tfrac13\sum_{a'\equiv a\ (3^n)}p_s(a') .
\]
The second sum ranges over residues modulo Q. We claim

\[
                 \sum_s\sum_{a\bmod Q}|p_s(a)-p_s^*(a)|\ll_A n^{-A}.       \tag{3}
\]

**Primitive characters.** First, for any \(3\nmid\xi\) and \(|v|\le1\),

\[
 \left|\mathbb E\,v(S_n)\exp(2\pi i\xi [Z_n]_Q/Q)\right|\ll_A n^{-A}.
                                                                    \tag{4}
\]

To see exactly what is needed from Tao, append an unused gap \(G_h\).
Pair consecutive gaps from 1 through h, leaving the last gap single if h is
odd. Given the pair totals \(B_j=G_{2j-1}+G_{2j}\), the choices within
the pairs are independent and uniform over positive splits. Reveal any
unpaired gap and the split of a pair containing the unused gap. The total
\(S_n\) is now known. For each remaining pair with \(B_j=3\), the
two possible contributions to \(Z_n\) differ by
\(3^{2j-2}2^{1-\sum_{i\le j}B_i}\). Thus the absolute factor from
averaging that split is \(|\cos(\pi\theta)|\), where
\(\theta\) is the centered residue fraction of this difference times
\(\xi\) modulo Q. All other factors are at most one. These are exactly
the white-point tests in (7.8)–(7.9) of Tao at depth h, with a harmless
sign change of the character. If W counts the pairs with \(B_j=3\)
and \(|\theta|>\epsilon\) among **all** the pairs, at most one such
test has been lost by revealing the last split. For the sufficiently
small constant \(\epsilon>0\) used there we obtain the bound
\(e^{\epsilon^3}\mathbb E e^{-\epsilon^3 W}\).
Proposition 7.3 of that version of Tao gives (4), including an arbitrary
bounded mark of \(S_n\). This argument uses the positive majorant in
that proposition. A bare unmarked Fourier estimate would not by itself
justify fixing the clock or removing a gap.

**From characters to sum norm.** The following stopping argument is a
short version of Tao §6. For a large constant C, outside probability
\(O_A(n^{-A-4})\) all gaps through n are \(\le C\log n\), all
\(S_i\ge1.9i-C\log n\), and
\(S_{\lfloor0.9n\rfloor}>h\log_2 3\).
Indeed a geometric gap has mean 2 and an exponential moment, so for some
\(u>0\), \(\mathbb E e^{u(1.9-G)}<1\). Markov's inequality and a
geometric sum give the second assertion, which implies the third for
large n. In particular \(Z_i\le n^{C'}\) throughout for some fixed
\(C'\), by \(3/2^{1.9}<1\).

Fix \(L>C+2C'+5\). Stop at the first index k with
\(S_k\ge h\log_2 3-L\log n\). Keep
\(k\le0.9n\), \(l=S_k\le h\log_2 3-(L-C)\log n\) and
\(Z_k\le n^{C'}\). These restrictions are measurable on the prefix,
and discarding the other outcomes costs \(O_A(n^{-A-4})\).
One can also discard \(S_n>4n\) at exponentially small cost.

At fixed k,l each retained prefix has mass \(2^{-l}\) and a distinct
value of \(Z_k\bmod Q\). Indeed \(2^l Z_k\) is an integer less than Q.
In its expansion as the sum of \(3^{i-1}2^{l-S_i}\), the odd coefficient
of the lowest remaining power of two is known, starting with \(3^{k-1}\).
Successive valuations and subtractions recover the whole word.

Write P for this subprobability measure of prefix residues, without
conditioning on the final total. At fixed \(s\le4n\) the full residue
measure for this k,l is the convolution of P with the law of
\(3^k2^{-l}Z_{n-k}'\) restricted to \(S_{n-k}'=s-l\) for independent
new gaps. On any primitive character its second Fourier factor is
\(O_B(n^{-B})\) by (4) at depth \(n-k+1\), since \(n-k\ge n/10\).
Subtracting the last-trit average keeps only primitive characters.
For the unnormalized Fourier transform of measures, Cauchy–Schwarz
and Plancherel bound the sum norm of this difference by

\[
 O_B(n^{-B})\left(Q\sum_a |P(a)|^2\right)^{1/2}
       \le O_B(n^{-B})(Q 2^{-l})^{1/2}.
\]
The last factor is polynomial in n by the stopping rule. Sum over the
polynomially many k,l,s and take B sufficiently large. This proves (3).

## 3. Passing to actual starts

First use the odd-to-odd map on odd inputs in a positive interval of
length D. Take m odd steps. Give each source weight \(d(x)/D\) and
record its last odd state y and the total number s of shortcut steps.
We claim the sum norm of this signed output is
\[
 \ll_A (1+2^{4m}/D)m^{-A}+e^{-cm}+2^{4m}/D.                       \tag{5}
\]
The event \(s>4m\) is determined by the first \(4m+1\) parity bits.
On a complete binary period, conditioned on an odd start, the waiting
times have the geometric law through that cutoff. This follows from
the parity bijection, since adding \(2^t\) preserves the first t
bits and flips the next bit. Thus the discarded cost is
\(O(e^{-cm}+2^{4m}/D)\).

Write \(M=3^m\). For an odd positive y and an outer-first gap word,
the inverse source is
\[
                 x=2^s(y-Z_m)/M.
\]
It is an odd positive integer precisely when \(y\equiv Z_m\bmod M\).
The congruence forces an integral inverse at each step by reduction
modulo three followed by division, and \((2^g u-1)/3\) is positive
odd whenever integral for a positive odd u. For a given x the word
and y are unique. Temporarily replace the condition on x by
\(2^s y/M\) lying in the original interval. The two real numbers
differ by \(2^s Z_m/M<2^s\). At \(s\le4m\) all changed inputs
therefore lie near the two boundaries at total cost \(O(2^{4m}/D)\),
including newly admitted inputs.

For a fixed source class \(x\equiv r\bmod3\) the residue condition
is \(Z_m\equiv y-M2^{-s}r\bmod 3M\). Write \(p_s,p_s^*\) for the
laws in §2 with \(n=m\). The signed contribution at \((s,y)\)
for r=2 with the two other classes subtracted in the proportions in d
is exactly
\[
        (3\cdot 2^s/D)\,(p_s-p_s^*)(y-M2^{-s}r).
\]
The ideal y interval has length \(MD/2^s\). Each residue modulo
\(3M\) occurs at most \(1+D/(3\cdot2^s)\) times in it. Summing
absolute values and applying (3) proves (5). Equally one may use
\(3\mathbf1_{x\equiv r\ (3)}-1\) for any r.

For the original interval I, take \(m=\lfloor\log_2 H/32\rfloor\)
and separate initial halvings \(x=2^a u\) with u odd. Terms with
\(a>m\) have relative cost \(O(2^{-m}+1/H)\). For each remaining a
use (5) with \(D=H/2^a\) and the corresponding class of u modulo
three. The relative weight is \(2^{-a}\). Since \(a+s\le5m\le t\)
on the retained inputs, the rest of the forward path is a deterministic
function of \((a,s,y)\) and the odd count so far is m. This proves (1)
after increasing constants for bounded H.

## 4. A short logarithmic-density argument

Use a stricter record than in PR231 so a cycle cannot return at a
record. Let \(D_t=11t-20q_t\). At a fixed target y keep the paths of
length t with \(T^t x=y\) and \(D_t>D_i\) for every \(i<t\),
including the empty path. Equivalently every nonempty suffix has
odd fraction less than \(11/20\). Weight a path of grade j by
\(R^{-1}=3^j2^{-t}\) and call the row sum \(A_t(y)\).
All positive y are allowed for this row calculation.

For fixed t,j each input lies in \([R(y-C_0),Ry]\) for an absolute
constant \(C_0\). In fact the final affine correction of an odd step
is one half times the multiplier of the suffix after it, at most
\((3^{11/20}/2)^l/2\) for a suffix of length l. The geometric sum
is bounded, and \(R\ge(2/3^{11/20})^t\) grows exponentially.

We verify uniform convergence of \(A_t\) directly. For a retained input
with score \(m=D_t\), prefixing an even predecessor contributes half
its old weight, prefixing the odd predecessor contributes three halves
if \(x\equiv2\bmod3\) and \(m>9\). Thus the change in the total
row is half the weighted d-sum apart from a deletion at low scores.

Take \(r=\lfloor t/100\rfloor\). At \(0<m\le t/1000\) and
large t the record condition gives
\(q_r>(11r-m)/20>0.53r\). The number of such inputs in the enclosing
interval is \(O(R e^{-c r}+2^r)\) by complete periods and the binomial
tail. In particular their total weight is exponentially small after
summing over j. Here \(2^r/R\) is exponentially small, and this range
includes the deletion above for large t.

For \(m>t/1000\) take \(r'=\lfloor t/22000\rfloor\).
All earlier scores through \(r'\) are automatically less than m,
so membership at fixed t,j,y is a test of \((q_{r'},T^{r'}x)\).
Split the enclosing interval of length \(C_0R\), restricted to positive
integers, into intervals of length \(\lfloor2^{r'}\rfloor\) and at
most one remainder. Equation (1) on the full intervals and the trivial
bound on the remainder give signed cost \(O_A(t^{-A})\) per grade
after weighting by \(R^{-1}\). Increasing A absorbs the grade sum.
Consequently \(\sup_y|A_{t+1}(y)-A_t(y)|\ll_A(1+t)^{-A}\)
for every A.

At fixed t a word of grade j is legal on a single class of y modulo
\(3^j\). Each odd backward step requires a specified trit and then
divides by three, and each doubling is invertible modulo every power
of three. All legal steps preserve positivity. Hence the mean row
sum over \(y\bmod 3^t\) is the fair-walk probability that **all**
nonempty prefixes in reversed order have positive score. Its increments
are \(11,-9\), equally likely. This probability is bounded below by
a positive constant independently of t. Take a fixed long run of
initial positive steps, then use the union bound and the exponential
moment \(\tfrac12(e^{-11u}+e^{9u})<1\) for small \(u>0\).

The limiting row \(A(y)\) therefore exceeds some positive constant
on a whole fixed residue class of units modulo \(3^K\), by uniform
convergence and local constancy of finite rows. Multiples of three
have limit zero since only the all-even path reaches them. For any
unit y, some bounded \(e\ge2\) gives
\(r=(2^e y-1)/3\) in that fixed class, because 2 generates the units
modulo \(3^{K+1}\). This follows from \(v_3(4^{3^i}-1)=i+1\) by
cubing. From r to y use an odd step then \(e-1\) halvings. This
word and all its nonempty suffixes have positive score. Concatenation
shows \(A_{t+e}(y)\ge3\cdot2^{-e}A_t(r)\), so \(A(y)\gg1\)
uniformly over all units.

Finally for \(y\ge3\) one start cannot be retained at two distinct
times. A return from y to itself would stay outside \(\{1,2\}\).
Every odd step there has multiplier at most \((10/3)/2\), forcing
odd fraction at least \(\log2/\log(10/3)>11/20\) on a return.
Since \(1/x\ge1/(Ry)\) and \(x\le2^t y\), summing the disjoint
rows through \(t\le\log_2(X/y)\) proves (2).
