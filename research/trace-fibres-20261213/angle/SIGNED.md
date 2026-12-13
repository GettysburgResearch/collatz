# A rapid comparison on odd ternary grids with the total time retained

**PROPOSED written theorem, conditional on (P) below.** Use
$T(x)=(3^e x+e)/2$ with e the parity modulo two, and on the
odd grid $X_k=\{a/3^k:a>0\text{ odd}\}$ use the next-odd step
$$
  G=v_2(a+3^{k-1}),\qquad
  S(a/3^k)=\frac{a+3^{k-1}}{2^G3^{k-1}}\in X_{k-1}.
$$
Each grid uses its indicated denominator, even when it cancels.
For $s\le k$ let $L_s$ be the sum of the first s positive gaps G.
Then $S^s x=T^{L_s(x)}x$. The parity at the terminal date is one.

Let $C,A>0$ be fixed, $s\to\infty$, and $d\ge0$ arbitrary.
For a real or complex function h, zero off $(0,s^C]$, assume
$$
       \int h=0,\qquad \|h\|_\infty+\operatorname{Var}(h)\le s^C .
$$
Use pointwise total variation on the line. Uniformly in h and d,
$$
 \boxed{\displaystyle
 \frac{2}{3^{d+s}}\sum_{(t,y)\in\mathbb N\times X_d}
  \left|\sum_{\substack{x\in X_{d+s}\\L_s(x)=t,\ S^s x=y}}
                       h(x)\right|\ll_{A,C} s^{-A}.}                 \tag{1}
$$
Thus two positive physical intervals in $(0,s^C]$, of lengths
bounded below by an inverse polynomial, give the same law to
this accuracy. Apply (1) to the difference of their normalized
indicators and absorb the exponentially small lattice normalization
errors. Any test of both the **exact** endpoint and elapsed time
is allowed. A prescribed finite list of fixed initial gap words
can also be marked by applying (1) after each such word to the
resulting signed density, which still has zero integral. A nonzero mean cannot be discarded.

Compare [PR 233, REAL_TRACE (3)][R], an unmarked qualitative limit
at fixed d, and [PR 234, CROSSING §2][C], an interval comparison
by synchronization. We use the two independent masks and the
rounded-path estimate (P) of [REAL_TRACE §3][R], proposed in
[PR 232, REAL_PRESSURE (2)][P] with its stated inputs. The comparison
retains the clock because we use estimates conditional on block
counts. To get a rate on the grid we pass from real densities to
exact sums **well before reaching the final grid**. No assertion
about sampling a rare exceptional clock on a coarse grid is needed.

## 1. A signed estimate on the line

In this section use independent geometric gaps with
$\Pr(G=g)=2^{-g}$, $g=1,2,\ldots$. Compose the maps
$F_g(v)=(3v+1)/2^g$ in outermost-first order. Let $P_{l,t}h$ be
the density of the image of $h(v)\,dv$ with l gaps and total t,
including the probability of that total. For h as in (1) and
$l\asymp s$ we first prove
$$
                     \sum_t\|P_{l,t}h\|_1\ll_{A,C} s^{-A}.          \tag{2}
$$
The constants can also depend on the comparison of l and s.

Fix a desired error power. Convolve h with a mass-one
Schwartz kernel at scale $K^{-1}$ with Fourier support after
rescaling in $[-K,K]$, taking K a sufficiently large fixed
power of s. This costs $O(\operatorname{Var}(h)/K)$ in (2)
by the translation bound for functions of bounded variation and
the sum-norm contraction of the push. Write H for the smoothed
input. It still has integral zero. Its absolute moments through
order one and its supremum norm are polynomially bounded in s
independently of K. Thus
$$
                 |\widehat H(\xi)|\ll s^{C'}\min(1,|\xi|).
$$

Group the fair bits generating the gaps into blocks of eight. Put
$M=256$. A clock gives the number r of ones and an independent
fair label in $\{1,2\}$. Put $Q=3^r$. A block acts as
$(D+Qv)/M$, where D is the uniform digit for this count, as in
[R, §3][R]. In mask a retain D if the label is a, and use zero
otherwise. Write $m_i^a$ for the characteristic function of that
digit, using phase $2\pi$ and indexing blocks from zero. Write
$A_i=\prod_{j<i}(Q_j/M)$ and $B_i=-\log A_i$.

Here is the precise use of (P). With either mask, take n clocks and
$1\le u_0\le M$, $u_{i+1}=M u_i/Q_i$, $u_i\ge1$ through n.
For every feasible record of the initial nearest integer and all
rounded increments $M\,\mathrm{round}(u_i)-Q_i\,\mathrm{round}(u_{i+1})$
use the supremum of
$\prod_{i<n}|m_i^a(u_i/Q_i)|^2$. Let $Z_n$ sum these suprema.
Assume
$$
    \tag{P}
    \mathbb E Z_n^\alpha\ll_D(1+n)^{-D}
        \quad\text{for some }0<\alpha\le1\text{ and every }D>0.
$$
A record fixes the last rounded integer, covering at most unit
length in the **final** variable. For $1\le u_0\le M^{J+1}$
one may prepend $i\le J$ zero-count clocks as in [R, (8)][R].
The resulting sum over the enlarged range has $\alpha$-moment
$O_D((J+1)p_0^{-J}(1+n)^{-D})$, where $p_0>0$ is the
probability of one fixed such clock. In particular this still
beats every inverse power for $J=O(\log s)$ and $n\asymp s$.

Condition on all clocks, and also the bits in the block containing
the l-th one. This fixes t. Let n count the full preceding blocks.
The conditional image has Fourier transform bounded in modulus by
$$
  |\widehat H(A_n a_*\xi)|\prod_{i<n}
      |m_i^1(A_i\xi/M)m_i^2(A_i\xi/M)|,                              \tag{3}
$$
where $1/M\le a_*\le M$ is the slope of the partial final block.
The complete preceding blocks still have their independent
conditional digit laws. Generate the fair bits outermost first,
so this partial block is applied **first** to the seed.

Fix a small $c>0$. Except with probability smaller than any
prescribed inverse power of s, we have $n\asymp s$, $B_n\ge4cs$
and $B_n-B_i>0$ whenever $i\le n-D_0$ for
$D_0=\lceil C_0\log s\rceil$ with $C_0$ sufficiently large.
Indeed the mean per block of B is positive, and the increments
are bounded. Use exponential deviation bounds and a union over
all deterministic candidate endpoints in a fixed linear range.
The bound on n follows from the fair count.

On $|\xi|\le e^{cs}$ the integral of (3) is exponentially
small by the mean-zero factor. For
$e^{cs}\le\xi\le KM/A_n$, let $h_0=n-D_0$. If some
$B_i>\log\xi$ for $i\le h_0$, take p one less than the first
such i. Otherwise take $p=h_0$. In both cases $p\asymp s$,
$A_i\xi\ge1$ for $i\le p$ and
$$
        1\le A_p\xi\le \max(M,K M^{D_0+1}).
$$
The upper bound in the crossing case follows from the single
step bound on B. Reverse the first p clocks and start at
$u_0=A_p\xi$. The final variable is $\xi$. The mask factors
through the p complete blocks are exactly the ones in (P)
in reversed order. Drop the other factors. For each mask,
the integral of this squared prefix product, summing over
all possible p in the linear range, is smaller than every
desired inverse power outside a set of probability smaller
than every desired inverse power. Indeed apply (P) with
the enlargement above, sum the fractional moments over all
**deterministic** p and use Markov's inequality. The bounds
apply separately at negative frequencies by symmetry.

Cauchy–Schwarz between the masks and Fourier inversion thus give
a conditional supremum norm as small as any prescribed inverse
power outside the exceptional set. Larger frequencies contribute
zero. The exception contributes at most its probability times
$\|H\|_1$ to the expected conditional sum norm. To integrate the
supremum bound, first restrict the real output to $[-s^D,s^D]$.
The expected absolute tail is bounded by $O(s^{C''-D/2})$.
Indeed the affine image of $|H(v)|\,dv$ has polynomially bounded
square-root moment uniformly in l, by the geometric gap contraction
$\mathbb E\sqrt{3/2^G}=\sqrt3/(2^{3/2}-1)<1$. Choose D large,
then the desired powers in the preceding bounds. Taking expectations
after absolute values is legitimate because t was fixed under
the conditioning. This proves (2).


## 2. Sampling on the fine intermediate lattice

Return to the original h and take $l=\lfloor s/10\rfloor$,
$D=d+s-l$. For $y\in X_D$ we have exactly
$$
      (P_{l,t}h)(y)=
      3^{-l}\sum_{\substack{x\in X_{d+s}\\L_l(x)=t,\ S^l x=y}}
                       h(x).                                       \tag{4}
$$
For any word of l positive gaps reverse it at y. At depth j
the inverse numerator is $2^g a-3^j$, odd whenever a is an
integer. If the final preimage is positive its entire forward
gapped word has positive states and exact valuations, so it is
a genuine start. Every genuine start gives its unique reversed
word. The word probability $2^{-t}$ times the density Jacobian
$2^t/3^l$ gives the coefficient in (4).

For $t\le4l$ the total variation of $P_{l,t}h$ is at most
$\Pr(L_l=t)2^t3^{-l}\operatorname{Var}(h)$, with probability
here under independent gaps. This follows by taking variations
before summing the affine images. Therefore the difference
between
$$
       \frac2{3^D}\sum_{t\le4l}\sum_{y\in X_D}|P_{l,t}h(y)|
          \qquad\text{and}\qquad
                         \sum_{t\le4l}\|P_{l,t}h\|_1
$$
is at most $2\cdot 2^{4l}3^{-(d+s)}\operatorname{Var}(h)$
by midpoint sums. This is exponentially small. The remaining
**discrete** cost is exponentially small as well. Among odd
numerators running over one complete odd period modulo
$2^{4l+1}$, the shortcut parities at dates $1,\ldots,4l$ are
exactly fair bits by the binary parity bijection with date zero
odd. A total $L_l>4l$ requires fewer than l ones there.
Use the binomial tail for full periods in the supporting
interval, and bound the possible incomplete period by its
length. The polynomial factors in the assumptions on h do
not affect the exponential saving.

By (2) and (4) this proves (1) already with the output
$(L_l,S^l)$ at the intermediate cut. Mapping that pair to
$(L_s,S^s)$ is deterministic and cannot increase its signed
sum norm. The same proof permits **any** test of the pair at
the cut and of all subsequent states. It does not replace
the later steps with independent bits.

## 3. The exact trit seen by a fixed terminal clock

One application will be to shifts of trit residues. Fix
$0\le r\le d$. For $x=a/3^{d+s}$ with
$S^s x=b/3^d$ we have
$$
                      a\equiv 2^{L_s(x)} b\pmod{3^r}.              \tag{5}
$$
This follows by multiplying each inverse numerator equation
by its earlier power of two. Hence (1) remains valid with
an arbitrary extra mark of $a\bmod 3^r$. In particular it
bounds the **sum of absolute discrepancies over all** such
classes at once in the original normalization.

For example, write $p_g=2^{-g}$ and
$U_r=(\mathbb Z/3^r\mathbb Z)^\times$ for $r\ge1$. Assign a
fixed mark $F_0$ of modulus at most one on positive odd integers,
and put $F_k=F_0\circ S^k$ on $X_k$. For a physical density
$\varphi$ on the line let
$$
 B_{k,r}^{\varphi}(u)=\frac{2}{3^{k-r}}
    \sum_{\substack{a>0\text{ odd}\\ a\equiv u\bmod3^r}}
                  \varphi(a/3^k) F_k(a/3^k).
$$
Use $\varphi=1_{(0,1]}$ by default and denote this case by
$B_{k,r}$. On functions of u let $R H(u)=H(2^{-1}u)$ and
$K=\sum_{g\ge1}p_g R^g$. Equip $U_r$ with uniform probability.
For $k>r$,
$$
              \|B_{k,r}-K B_{k-1,r}\|_2
                            \ll_A(1+k-r)^{-A}.                     \tag{6}
$$
Indeed at $k-r$ bounded this follows from the uniform bound on B.
More generally reversing one odd step gives
$$
 B_{k,r}=\sum_{g\ge1} R^g B_{k-1,r}^{\varphi_g},
 \qquad \varphi_g(v)=\tfrac13\varphi((2^g v-1)/3).
$$
Each $\varphi_g-p_g\varphi$ has zero mass, bounded variation
and bounded support. Apply (1) at depth $k-1$ with $s=k-1-r$
and $d=r$. By (5), retaining the initial residue and the mark
$F_{k-1}$ costs nothing. This gives every inverse power in
$L^1(U_r)$, since $3^r/|U_r|=3/2$. Sum up to
$g\le\lceil C_A\log(2+k-r)\rceil$. The discarded terms have
$L^1$ cost bounded by a constant times the geometric tail
plus $O(3^{-k})$, by counting odd initial numerators with
$a+3^{k-1}$ divisible by the corresponding power of two.
Finally both sides compared in (6) are bounded pointwise by
an absolute constant, so the arbitrary-power estimate transfers
to the squared norm and to the norm.

By iteration, for $k\ge r+h$, $h\ge1$, we have
$$
       \| B_{k,r}-K^{k-r-h}B_{r+h,r}\|_2\ll_A h^{-A}.              \tag{7}
$$
All translations in K preserve uniform measure. In the discrete
logarithm to the base two, K is ordinary convolution on a cycle
of length $2\cdot3^{r-1}$. The estimates leave open the
low frequencies of the newly introduced trits. In particular,
(1) cannot be applied to two **point** masses at consecutive
ordinary integers.

[R]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/REAL_TRACE.md
[P]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/recovered/REAL_PRESSURE.md
[C]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/translates/CROSSING.md

## Related concurrent argument

On revisiting the newer head of [PR 237, CLOCK](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/kernel/CLOCK.md)
I found the same idea of making the comparison part way through
the trajectory. CLOCK (1) gives a full joint expansion, including
the dependence between the two coordinates, for its two specified
input laws. The role of (1) here is to allow changing signed
densities with polynomial variation and to apply it to trit
characters. No priority claim is intended.
