# Joint terminal words and exact fusion before contraction

**PROPOSED written theorem, source-qualified.** For two adjacent
ordinary integers in a binary octave the inverse square-root
survival probability on a common binary tape continues **past**
the length of the tape up to every strictly precritical ratio.
Even after conditioning on survival at the specified date, the
two forthcoming words are jointly fair to logarithmic depth.

We use [FLOW][F], [AFFINE §§1–2][A],
[COALESCENCE §1][O], [the coalescing grade limit][G],
[MIXED (1)][B], [CUTS (2),(4),(6)–(8)][C],
[REFLECTION (1)][R] and their dependencies. The last result is
for a **common Haar source**, with killing at a first grade tie.
[FUSION (1)–(2)][U] treats actual counted fusion on that source.
Here we pass to the ordinary integers after the available binary
prefix has run out. The exact meeting plateau at later dates is
in [MEETING](MEETING.md).

## 1. Statement

Put $\gamma=\log_2 3,\ \mu=1-\gamma/2$. Take a uniform integer
a in $[2^n,2^{n+1})$. Denote the shortcut by T, the odd count
in the first L steps by $Q_L$, and the word of b parity bits
beginning at date L by $W_{L,b}$. Set
$$
 \begin{aligned}
       A_L&=\{(Q_L(a),T^L a)\ne(Q_L(a+1),T^L(a+1))\},\\
       B_L&=\{T^L a\ne T^L(a+1)\}.
 \end{aligned}
$$
All probabilities here use the original n-bit octave, including
when $L\ne n$. The events are decreasing in L. Let h be the
potential for $a,a+1$ in [ENTRANCE](ENTRANCE.md), which is
positive since the first grade gap is one. If $L/n\to c$
with $0<c<1/\mu$, then
$$
 \boxed{\displaystyle
         \sqrt n\,\Pr(A_L),\quad\sqrt n\,\Pr(B_L)
                        \longrightarrow \frac{2h}{\sqrt{\pi c}}.} \tag{1}
$$
For some absolute $\kappa>0$ and $b\le\kappa\log_2 n$,
conditionally on $A_L$ or on $B_L$, the joint law of
$W_{L,b}(a), W_{L,b}(a+1)$ differs from the uniform law on
pairs by $o(1)$ in total variation. In particular for $L\ge n$
in this range,
$$
                     R_{n,L}\longrightarrow 1/(2\sqrt c)          \tag{2}
$$
in [ONE](ONE.md), since a parity disagreement implies $A_L$
and $A_L\subseteq A_n$.

## 2. Start with an unjoined prefix

Take a small fixed $\eta>0$ and $m=\lfloor\eta n\rfloor$,
with $\eta<\min(1/4,\mu c/4)$. Use only prefixes in $A_m$.
As in [ENTRANCE (6)](ENTRANCE.md),
$$
 \Pr(A_m)\ll 1/\sqrt m,\qquad
  \mathbb E |Q_m(a)-Q_m(a+1)|^2\ll\sqrt m .
                                                                    \tag{3}
$$
We may restrict to grades $g_i$ at m within $C\sqrt n$
of $m/2$ and to residuals bounded by $n^{12}$ about the
common center. The discarded probability multiplied by
$\sqrt n$ has upper limit $O_\eta(C^{-2})$. Order the
grades $g_1\le g_2$, let $d=g_2-g_1$ and write the states
at m as
$$
        X=3^{g_1}w+b_1,\qquad Y=3^d X+e,\qquad |e|\le2n^{12}3^d .
$$
Here w is a fresh uniform integer on $[2^{n-m},2^{n+1-m})$.
For the future path from the first state start the relative
grade at zero and from the second at d. Their common added
baseline $g_1$ is immaterial. We will prove on any retained
sequence with $d/\sqrt n\to D$ that
$$
 \begin{split}
   \Pr(A_L\mid\text{prefix}) &\longrightarrow
                                 \operatorname{erf}(D/\sqrt{c-\eta}),\\
   \Pr(A_L\setminus B_L\mid\text{prefix})&\longrightarrow0 .
 \end{split}                                                       \tag{4}
$$
The joint word measure restricted to $A_L$ on this prefix,
without normalization, differs by $o(1)$ in sum norm from
the first limiting mass times the uniform pair law. The
limit at zero here is zero. All these assertions then hold
uniformly on the retained prefixes with D replaced by
$d/\sqrt n$, by taking subsequences.

## 3. Open a fresh tape just before the requested date

Choose $\delta>0$ small with
$$
    \mu(c-\delta)>\eta,\qquad 1-\mu(c-\delta)>2\delta ,
$$
and put $r=\lfloor\delta n\rfloor$, $j=L-m-r$.
At date j from $X,Y$ the centered relative grades divided
by $\sqrt n$ converge to two coalescing Brownian positions
of variance rate $1/4$ starting at $0,D$, at time
$c-\eta-\delta$. The hypotheses of [AFFINE §1][A] hold.
The cofactor has log size $n-m$, the spacing has log
$\gamma g_1=\gamma m/2+O_C(\sqrt n)$ and
$\mu j$ is strictly below their sum by a linear margin.
At positive cuts the relative offset of Y is absorbed in
the prospective maps as there. The coalescing identification
uses [COALESCENCE §1][O]. On each short map the common
uniform integer and fractional records give a common binary
tape with slopes powers of three and intercepts of log size
$O(\sqrt n)$, so [G][G] gives the coalescing transition.
The independence and composition of those maps in [FLOW][F]
give the asserted two-position law. This description works
also in full cells below before their own critical time.

For precision about the fresh tape, truncate the two
normalized grades to a fixed bounded range and partition
it into rectangles of mesh $\epsilon>0$, with a common
one-dimensional grid on both sides. Let $k_i$ be the
smallest integer relative grade in the respective bins,
$k=\max(k_1,k_2)$. Use
$$
          W=\lfloor3^k2^{-j}X\rfloor,\qquad
             W_i=\lfloor W/3^{k-k_i}\rfloor .
$$
On the rectangle R, any bounded test of W has expectation
including the rectangle indicator equal to
$$
                  p_R\,\mathbb E_{\rm full} H(W)+o(1)
                         \quad(|H|\le1),                           \tag{5}
$$
where $p_R$ is the limiting rectangle mass and full means
uniform over the integer cells on the projected interval.
More explicitly the left side is
$\mathbb E[\mathbf1_R H(W)\mid\text{prefix}]$.
Here and below the averaging over X is conditional on the
chosen m-prefix.

This is [AFFINE (2)][A] with the cut chosen at j. To check
the two margins there, each full cell has physical log
length $\mu j+O(\sqrt n)$, exceeding the log spacing
$\gamma g_1$ by $(\mu(c-\delta)-\eta)n+o(n)$. Thus its
cofactor is exponentially long. The number of cells has
logarithm
$$
                  (1-\mu(c-\delta))n+o(n)>2\delta n .
$$
The full cell counts in the original progression agree
to relative $o(1)$ and the two end cells cost $o(1)$.
At the backed-off date $j-\lfloor\sigma n\rfloor$ for
small fixed $\sigma>0$ the grade law in every full cell
agrees in the limit with the whole population by the first
paragraph here, since $\mu(j-\lfloor\sigma n\rfloor)$
lies strictly below the log cell length. The argument
is uniform by taking sequences of cells, with arbitrary
translations allowed in FLOW. The same W test can be
retained. On the full population the centered changes
between the dates, divided by $\sqrt n$, have Gaussian
limits of variance $\sigma/4$ on each arm by FLOW.
Letting $\sigma\downarrow0$ restores the bin tests with
vanishing error by continuity of each marginal. This
proves (5) even for tests depending on n.

Except on a set of probability $o(1)$, the true states
at this cut in R are members of the families
$$
         3^u W_i+c',\quad
           0\le u\le\epsilon\sqrt n+1,\quad
           |c'|\le 3^{\epsilon\sqrt n+1}+n^{K},                  \tag{6}
$$
with effective relative grades $k_i+u$, for some fixed K.
This is the polynomial affine residual estimate of
[AFFINE §§1–2][A], including the exponentially attenuated
offset e. For each i the family includes its representative
$W_i$ with grade $k_i$.

On the uniform cells, the lower representative (smaller
$k_i$) is uniform on a consecutive interval up to
exponentially small endpoint costs. More precisely one
can condition on the residue of W modulo $3^{|k_2-k_1|}$.
The smaller-grade representative then has uniform low
$r+b$ bits up to exponentially small error by the cell
length, while the other has the form
$3^{|k_2-k_1|}$ times the former plus that fixed residue.
For each family (6) the log weight at center zero and grade
spread are $O(1+\epsilon\sqrt n+\log n)$. By [MIXED (1)][B]
the probability that any true state could fail to join its
representative in both grade and state within
$\lfloor r/2\rfloor$ dates is $O_\delta(\epsilon)+o(1)$.
The same applies before conditioning on the residue.
Use (5) to transfer this exceptional event in W, at cost
multiplied by $p_R$ plus $o(1)$. All choices in (6) are
included in this test. It needs no conditional distribution
of the fine grade within a bin.

We can therefore calculate counted fusion and following
words on the representative pair, using (5) for each bounded
test. The exceptional case of equal physical states but
different grades at L also has negligible probability on
the uniform cells. Conditional on that same ternary residue,
each binary prefix of length r for the lower representative
permits at most one input with equality if the slopes after
r steps differ. The number of inputs is exponentially
larger than $2^r$. This gives $o(1)$ for the representatives
and $O_\delta(\epsilon)+o(1)$ on returning to true states
and summing over the bounded grade range.


## 4. Killing at a tie

On each fixed rectangle with $d'=|k_2-k_1|>0$ use
[REFLECTION (1)][R] for the r-step tape. The grade shift
$d'=O(\sqrt n)$ is in the permitted range, offsets are
arbitrary and $b\le\kappa\log_2 n$ fits for large n on
decreasing the absolute constant. The two terminal words
restricted to avoidance of any grade tie have joint law in
sum norm equal, up to $o(1)$, to the product uniform law
times the mass of the independent killed pair. When
$d'/\sqrt n$ tends to $D'$, this mass tends to
$\operatorname{erf}(D'/\sqrt\delta)$ by the binomial limit
in REFLECTION. For equal bins $d'=0$ the representatives
are identical, giving zero survival.

On the same pair, the probability of no counted fusion by
r has exactly that limiting value by [G (1)][G], since
the offsets are below $3^{d'}$. The event of avoiding
a grade tie is contained in the event of no counted fusion.
Thus the replacement of the latter by the former costs
$o(1)$ even on the full word test. This argument applies
uniformly in the conditioning residue by subsequences.

Sum over the finite rectangles with weights $p_R$, using
(5), and let $\epsilon\downarrow0$, then enlarge the grade
range. The errors of order $O_\delta(\epsilon)$ vanish.
The remaining multiplier on the uniform word law is the
expected value of
$$
                         \operatorname{erf}(|Z_1-Z_2|/\sqrt\delta)
$$
at the two coalescing positions of §3. This function is
the survival probability for the next Brownian time
$\delta$ by reflection, hence its expectation is
$\operatorname{erf}(D/\sqrt{c-\eta})$. This proves (4),
including the word assertion. All errors are uniform over
tests bounded by one. There is no sum of separate errors
over the growing alphabet.

To remove the early cut, replace D in (4) by $d/\sqrt n$
and multiply the average on $A_m$ by $\sqrt n$. For fixed
$\eta$ the $o(1)$ errors disappear by (3) after truncating
and then restoring the large grade range. Use
$\operatorname{erf}(x)=2x/\sqrt\pi+O(x^2)$ for $x\ge0$.
The error in the scaled average is $O_c(\sqrt\eta)$ by
(3), and $\mathbb E d\to h$ by [CUTS (2)][C], with zero
gap on the discarded fused prefixes. Thus the limiting
survival coefficient differs from
$2h/\sqrt{\pi(c-\eta)}$ by at most $O_c(\sqrt\eta)$ in
upper and lower limits. Letting $\eta\downarrow0$ proves
(1) and the asserted conditional word law. The difference
between $A_L$ and $B_L$ costs $o(n^{-1/2})$ by (4) in
the same argument. This also yields (2).

[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[A]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/AFFINE.md
[O]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/COALESCENCE.md
[G]: https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md
[B]: https://github.com/GettysburgResearch/collatz/blob/2299d6c35a35a912ea850cee8144ea1b39c43b1d/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md
[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/CUTS.md
[R]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/probe/REFLECTION.md
[U]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/probe/FUSION.md

