# A transition in one fixed output bit when a zero block is lengthened

**PROPOSED.** Use the positive shortcut $T(2a)=a,\ T(2a+1)=3a+2$. We test an input bit and an output bit. No first-arrival predicate, component test, search for a small state or orbit-dependent stopping time is needed to define the experiment.

Take n free bits in $x\in[2^n,2^{n+1})$. Choose $h=\lfloor n^{3/2}\rfloor$, and sample $U$ uniformly from $0,\ldots,2^{h+1}-1$. For $k\ge n+1$ put
$$
        B_k(x,U) = T^{k+h}(x+2^k U)\bmod2 .
$$
Thus the zeros between the two input words have length $k-n-1$. One can set a further common leading 1 above U without changing any observed parity. All launches would then have exactly $k+h+2$ bits. The comparison **uses the same U** in both arms. Let X be uniform on the indicated source interval and let $X^i$ flip bit i chosen uniformly from the positions in $[n/3,2n/3)$. Define
$$
  D_k(U)=\Pr_{X,i}\{B_k(X,U)\ne B_k(X^i,U)\},\quad
  V_k(U)=\operatorname{Var}_X B_k(X,U).
$$
The comparison is in the free **source** bits, not positions scaled by the entire enlarged input length. Let $p$ be the limiting density of integers that reach 1 and put
$$
 \mu=1-\tfrac12\log_2 3,\quad t_*=\lfloor n/\mu\rfloor,\qquad
 \kappa=0.9275116040809\ldots
$$
with $\kappa$ as in [Single (1)–(2)](../flip_audit/SINGLE.md).

### Prediction

For $n+1\le k=O(n)$, under the inputs of §1,

* If $k\le t_*+o(\sqrt h)$ then $\mathbb E D_k,\mathbb E V_k\to0$, even allowing counterexamples.
* For $k\ge t_*$,
$$
                 \mathbb E_U|D_k(U)-\kappa V_k(U)|\to0.            \tag{1}
$$
If every positive start reaches one, both expectations tend to zero. If there is even one failure, $0<p<1$ and for $(k-t_*)/\sqrt h\to\lambda\in[0,\infty]$,
$$
              \liminf\mathbb E V_k
                 \ \ge\ \tfrac12 p(1-p)\operatorname{erf}(\lambda/14).
                                                                         \tag{2}
$$
Use $\operatorname{erf}(\infty)=1$. Thus for **any fixed positive** $\lambda$, a zero lower limit of the plain single-bit disagreement rate at $t_*+\lfloor\lambda n^{3/4}\rfloor$ would imply convergence. The same holds at $k=5n$. In particular at the latter date the proposed lower bound for disagreement under failure is $0.4637558\ldots\,p(1-p)$.

The bound on $\mathbb E V_k$ uses no single-flip comparison. It is half the probability of a different output on **independent** low words with the same high word. For the implications involving $D_k$, (1) requires the additional single-flip argument. See also the [fixed-input version](#5-a-distribution-free-test-on-an-ordinary-edge) which does not use the density or path hypotheses.

### Relation to other work

[PR 230, Separation][sep] varies the gap in two starts with fixed low words and reads an eventual mark. [PR 234, Late Hamming][late] and [PR 237, Joint][joint] compare long output strings against the known orbit of 1. Here the comparison uses one deterministic date and two ordinary inputs differing at **one position**, with no known-success arm in the test. The low words can grow. The consequence for random low words uses a common noisy input to turn whole forward components into classes on which the output agrees, including components that escape. The transition width is set by the square root of the number of high digits.

## 1. Inputs

All estimates concern asymptotic sequences, with no practical onset claimed. For items 2 and 3 below this pass also provides a single alternative route through [Renewal §§3, 3.1, 6, 7](../flip_audit/RENEWAL.md). Its finite-floor and uniform arrival estimates permit the truncation used in §2. A stronger maximal bound including arbitrary translations is in [Uniform](UNIFORM.md).

1. [Kernel (1)](KERNEL.md) for a pair of affine inputs with a common uniform binary variable. Its arithmetic and probability proof uses [Pair](../logspace_audit/PAIR.md) and the Fourier contraction of [PR 233, Wiener][wiener]. This is independent of the next inputs.
2. Use natural density for fixed visits, finite unions of these visits and component labels, as in [PR 230, Independence §5][ind]. Assume the first visit to any fixed y, **on the event of a visit**, has date $t_*+O_{\Pr}(\sqrt n)$ and odd count $t_*/2+O_{\Pr}(\sqrt n)$ on the source octave, in the unconditional exceptional-probability sense of [PR 230, Coalescence §3 (7)][co]. Also use that the fraction of starts with no future visit to $[1,M]$ is $o_{M\to\infty}(1)$ uniformly in the octave in limsup, as in [PR 246, Floor (1)][floor]. This last bound is what permits approximation by finitely many components. It cannot be deduced from pointwise existence of a density for each component. For the case $k<t_*$ bounded away from $t_*$ on the n scale, or approaching from below, one may instead use first-record count control as explained in §3.
3. Only for the statement $0<p<1$ under failure use positive lower logarithmic density of the basin of any fixed target at least 3 coprime to three as in [PR 237, Tao (2)][tao]. Successes include the basin of 5. After stripping twos, an odd departure from any failure gives a failure prime to three. Natural density of the success set implies its logarithmic density is the same.
4. For (1) use [Single](../flip_audit/SINGLE.md) on each **fixed** component coloring. The ingredients of that argument remain research proposals. For the zero limit when the output becomes constant across X with high probability we need only that both $X,X^i$ have the same uniform marginal.

## 2. Representation by a finite list of reference paths

Use components under the relation that the forward trajectories intersect at possibly different times. Truncate by requiring that the trajectory of X visits a site $y\le M$. Denote by $\eta_M$ the limsup probability of omission. For each component F represented among these sites choose a representative $z_F\le M$ in it. Write $p_F$ for its density. The masses sum to one by this truncation. Throughout the argument M is fixed while n tends to infinity.

For $k\ge t_*$ set $l=k-t_*$, $g_*=\lfloor t_*/2\rfloor$. Consider the random label
$$
 L_F(U)=T^h\big(3^{g_*+Q_l(z_F)} U + T^l z_F\big)\bmod 2.
$$
We claim that the output equals $L_F(U)$ with probability $1-o(1)$ on the retained population, in the sense that the probability of a retained input with different output tends to zero. Indeed, for a visit to y at date j, the actual exponent satisfies
$$
                Q_k(X)=g_*+Q_l(z_F)+O_{\Pr}(\sqrt n).              \tag{3}
$$
When $j\le k$, use $Q_j(X)=g_*+O_{\Pr}(\sqrt n)$ and replace $k-j$ by l in the remaining count at cost $|j-t_*|$. For two fixed paths meeting at fixed indices the difference of their odd counts at equal dates is uniformly bounded, by moving both to the common path. If $j>k$, both $j-k$ and l are $O_{\Pr}(\sqrt n)$ on that event. This proves (3).

The exact lift identity is
$$
              T^k(X+2^k U)=3^{Q_k(X)}U+T^k X.
$$
All intercepts have logarithmic size $O(n)$ since a step at most doubles a positive state. As $n=o(h)$, the quantitative small-gap estimate at the end of Kernel gives the claim by truncating the $O_{\Pr}$ bound at a fixed multiple of $\sqrt n$ and then increasing that multiple. This comparison takes place under the joint law of X and U. It does not hold simultaneously at every X.

Color unrepresented components zero. The limit of the probability of such components is at most $\eta_M$, and on the entire population replacing $B_k$ by this random component coloring costs at most $\eta_M+o(1)$ in limsup convention. The finite menu of colorings depends on M but **not** on n. For each deterministic coloring its mean and the one-bit disagreement obey the claimed relation by Single. Therefore the maximum absolute discrepancy over the finite menu tends to zero. Changing a Boolean table on fraction e changes disagreement by at most $2e$ and variance by at most e. Integrating in U and sending M to infinity proves (1). No conditioning on which high word is selected occurs in the proof of Single.

## 3. Before the transition

At $k=t_*$ the label in §2 has common exponent $g_*$ and bounded intercepts, so all finitely many labels agree with probability tending to one. If $|k-t_*|=o(\sqrt h)$, the same argument works around $g_*$ by the unit bound on changes of counts. A common label means that the table is constant **across the low words**, allowing either bit depending on U.

For $k<t_*$ use the following maximal count estimate on the ordinary octave,
$$
           \max_{0\le j\le t_*}|Q_j(X)-j/2|
                              =o_{\Pr}(\sqrt h).                   \tag{4}
$$
See the successive-scale argument in [Renewal §3](../flip_audit/RENEWAL.md). Then compare both low inputs to the same arm with exponent $\lfloor k/2\rfloor$ and intercept 1. None of (1), (2), or the test at a fixed positive $\lambda$ needs (4).

## 4. The response after the transition

For each fixed pair F,G the Kernel gives
$$
 \Pr_U(L_F\ne L_G)
    =\tfrac12\operatorname{erf}
       \left(\frac{|Q_l(z_F)-Q_l(z_G)|}{\sqrt h}\right)+o(1).
$$
Consequently, with an arbitrary fixed representative in each component,
$$
 \boxed{\displaystyle
 \mathbb E V_k=\tfrac14\sum_{F,G}p_Fp_G
        \operatorname{erf}\left(\frac{|Q_l(z_F)-Q_l(z_G)|}{\sqrt h}\right)
                  +o(1).}                                       \tag{5}
$$
The pairs here are ordered. First apply the comparison to a finite list, using independent low words. Then control both omitted tails by $\eta_M$, with the probabilities bounded by one. A different fixed representative in a component changes its count by $O_F(1)$ and does not change the conclusion.

On the component of 1 the count is $l/2+O(1)$. Every nonconverging fixed z avoids 1 and 2 forever. Each odd step has ratio at most $5/3$ and each even ratio $1/2$. Hence $1\le T^l z\le z(10/3)^{Q_l(z)}2^{-l}$ and
$$
                  Q_l(z)\ge4l/7-O_z(1)
$$
by $(10/3)^4<2^7$. Retaining just the mixed pairs gives (2). When $\lambda=\infty$, no assertion about the limiting difference of counts in *two distinct* nonconverging components is necessary. For a finite collection of cycles with known odd frequencies (5) describes the transition using those frequencies. It does not assume that every escaping ray has an asymptotic frequency.

## 5. A distribution-free test on an ordinary edge

There is a simpler equivalence without §1 inputs 2–4. For each fixed integer $a\ge1$, compare $2a$ and $2a+1$. Use the same definition of $B_k$ with $h=k$ instead of $n^{3/2}$. The only difference of inputs is the low bit. Then
$$
 \boxed{\ \text{every positive trajectory reaches 1}
   \quad\Longleftrightarrow\quad
  \forall a\ge1,\ \liminf_{k\to\infty}
        \Pr_U\{B_k(2a,U)\ne B_k(2a+1,U)\}<1/2 .\ }                \tag{6}
$$
If both reach 1 their counts at k differ by $O_a(1)$ and the intercepts are at most two eventually. The probability is $O_a(k^{-1/2})$ by Pair. If a counterexample exists, the least one is odd, say $2a+1$, so its neighbor $2a$ reaches 1. The count gap is at least $k/14-O_a(1)$. Kernel's large-gap case gives $1/2+O_a(k^{-c})$ for an absolute $c>0$ regardless of intercept sizes. Both cases use **exactly** date $2k$. This tests sensitivity of terminal parity on the specified low edge, without imposing a hitting predicate in the test. It is a deterministic-date counterpart of earlier time-averaged comparisons. There is no claim here that all fixed edges meet the required strict upper bound.

The [finite checks](check_kernel.py) use the literal parity map on positive integers. They verify 500 lifts, exhaust the high words for nine small edges, compare the row variances and two-input kernels on three octaves and check the polynomial identities in Kernel §2. At k equal to 8 the edge 6 versus 7 gives disagreement 131/256 despite both inputs converging. No single early value certifies divergence.

The bounds cut both ways. General small influence on the full binary cube is compatible with individual exceptional edges. The next issue is control after fixing the intervening digits to zero, as in [the concentration test](CONCENTRATION.md).

[sep]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SEPARATION.md
[late]: https://github.com/GettysburgResearch/collatz/blob/a2a9f86386104868e86467ff9da79f3a6c3ed86f/research/integer-fibres-20261212/translates/LATE_HAMMING.md
[joint]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/probe/JOINT.md
[ind]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md
[co]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[floor]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/coordinator/FLOOR.md
[tao]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TAO.md
