# Summable Fourier powers for the fair strict trit law

**PROPOSED written theorem with source dependencies.** We combine
the last-minimum decomposition of [Ternary trace][T] with a
variable-length version of the [powered-mask criterion][M].
The [pressure argument](PRESSURE.md) and its [gap estimates](GAPS.md)
are given separately, specifying the further inputs used there.

## 1. The law and the conclusion

Let $a=\log2$, $b=\log3$ and $1/2<\beta<a/b$ be fixed. Take iid
fair bits $\epsilon_i$ in outermost-first order, $q_k=\sum_{i\le k}
\epsilon_i$, and $D_k=\beta k-q_k$. In the ring of trit integers put
$$
            Z=\sum_{i\ge1} \epsilon_i\,3^{q_{i-1}}2^{-i}.
$$
Let $\mathcal S$ be the event that $D_k>0$ at every $k\ge1$.
This has positive probability. Indeed start with sufficiently
many zeros, then sum the exponential binomial bounds on a
return to nonpositive score. Write $m_3$ for additive Haar
probability, $\lambda$ for the measure $\Pr(Z\in\cdot,\mathcal S)$,
and $\Lambda_j(y)=3^j\lambda(y+3^j\mathbb Z_3)$.

For **some $1<p<2$** depending on $\beta$ the measure has
a density $\Lambda$ and, for every $A>0$,
$$
 \boxed{\displaystyle
    \|\widehat\Lambda\|_{\ell^p}<\infty,\qquad
    \|\widehat{\Lambda_j}-\widehat\Lambda\|_{\ell^p}
                                  \ll_{A,\beta}(1+j)^{-A}.}       \tag{1}
$$
Fourier coefficients are indexed by
$\mathbb Z[1/3]/\mathbb Z$, with counting measure.
For $\beta=22/35$ one can take the continuous version
$\Lambda$ of [Ternary trace §1][T]. Indeed the unnormalized
trit laws of the words strict through their $t$-th bit, with
independent Haar input at their inner end, converge to $\lambda$
by testing trit cylinders. Their densities are just the sums over
grades of the strict kernel there. The result (1) is about
Fourier summability, stronger here than the second-moment tail
bound obtained from the uniform estimate on ordinary values.

The unrestricted law at the fair probability is outside the
range of the sufficient inequality in [Masks (1)][M], even
at its second moment endpoint. The condition of remaining
strict at **all prefixes** gives a different inequality.
It will be crucial that our grouping into blocks does not
lower the probability of any long strict word by an extra
exponential conditioning penalty.

## 2. A decomposition into iid blocks

For a finite word $w$ of length $k$ and grade $q=q_k$ put
$$
       M_w=2^k,\quad Q_w=3^q,\quad
       B_w=\sum_{i=1}^k \epsilon_i\,3^{q_{i-1}}2^{k-i}.
$$
Its affine map is $z\mapsto(B_w+Q_w z)/M_w$.
Fix a large positive integer $m$. Call $w$ a block if
$$
  k\ge m,\qquad D_i>0\quad(1\le i\le k),\qquad
                     D_k\le D_i\quad(m\le i\le k).               \tag{2}
$$
On $\mathcal S$ the last minimum of $D_i$ for $i\ge m$
is at a finite $k$ almost surely, by the strong law. The exact
event that a specific block ends there is that it begins the
word and the rest of the word is strict in its own coordinates.
These events are disjoint over all blocks. It follows that
$$
            \sum_{w\ {\rm block}}2^{-|w|}=1 .
$$
Conditional on $\mathcal S$, the initial block has probabilities
$2^{-|w|}$, with an independent tail of the original conditional
law. Repetition gives iid blocks. A block of length $k$ has
$0<D_k\le\beta m$, so the lengths have an exponential tail by
the binomial bound on grade $q\ge\beta(k-m)$. Every block has
$$
                 \log(M_w/Q_w)\ge\gamma k,
                         \qquad\gamma=a-\beta b>0.                \tag{3}
$$

A clock $t$ specifies $(k,q)$, grouping all its blocks, with
one refinement used below. Its probability is the list size
times $2^{-k}$, and conditional on it we choose a uniform list
entry $B_w$. For fixed $k,q$ the entries are distinct modulo
$2^k$. In fact each such entry specifies the initial integer
residue $x\equiv-B_w/Q_w\bmod 2^k$ of the corresponding
forward shortcut parity word, read in reverse order. The
parity dictionary follows by induction using the two affine
lifts. Alternatively the last unequal summand of two lists
has uniquely lowest binary valuation after matching the common
suffix and the total grade. Also $0\le B_w\le 3^q2^k$ by
the geometric sum after dropping the trit powers.

In class $k=m,q=1$ put the two words with their only one in
position $m-1$ or $m$ into one special clock of probability
$2^{1-m}$. Both are legal blocks for large $m$. Its random
entry is uniform on $\{1,2\}$, which we represent as the list
$\{1\}$ plus an independent uniform bit. Use a separate clock
for the remaining words of this class if nonempty. Write
$\pi_t$ for the probabilities so obtained, $d_t$ for the
list sizes before the extra bit, and
$$
  f_t(x)=\left|d_t^{-1}\sum_{B\ {\rm in\ list}}e(Bx)\right|^2,
       \qquad e(u)=e^{2\pi i u}.
$$
Put $s_t=1$ except on the special clock, where
$s_t(x)=\cos^2(\pi x)$. The squared conditional Fourier
magnitudes are $f_t s_t$.

## 3. Verifying the two clock bounds

Take $\alpha<1$ sufficiently close to one. The first bound
for [Pressure](PRESSURE.md) is
$$
                 \sum_t\pi_t Q_t/d_t^\alpha <1 .                 \tag{4}
$$
Indeed its left side is at most
$$
           4\sum_{k\ge m}(1+k)
                      \exp\big((-\gamma+(1-\alpha)a)k\big)
$$
using (3) and $d_t\le2^k$. First choose $(1-\alpha)a<\gamma/2$,
then $m$ sufficiently large. We can still increase $\alpha$
towards one.

For the second bound write $c_t=-\log\pi_t$. Then for some
$\delta>0$, uniformly in the real phase $x$,
$$
         \log\sum_{3^q y=x\bmod1}
                      (f_t(y)s_t(y))^\alpha
                      \le (1-\delta)c_t+O(1).                    \tag{5}
$$
Here $c_t\le ka$ and $c_t\gg k$ for all sufficiently large $k$,
by the exponential length tail. We verify (5) for large $k$,
so the extra bit is irrelevant.

We use an elementary count
$$
 \max_{r\bmod 3^q}
 \#\{w\text{ in the clock}: B_w\equiv r\bmod3^q\}
                \ \ll\ 2^k3^{-q}\exp(-c k)                       \tag{6}
$$
with $c>0$. Indeed choose a positive integer target $z$ with
$2^k z\equiv r\bmod3^q$. Every counted block has an integer
source $v=(2^k z-B_w)/3^q$ from which the shortcut map
reaches $z$ with that parity word. This is obtained either
by the parity dictionary or by peeling legal inverse steps.
The source must be positive, since nonpositive inputs stay
nonpositive. Distinct words have distinct sources.

Put $Y=2^k3^{-q}$. As every nonempty suffix of the **forward**
word has odd fraction below $\beta$, summing the additive
halves gives $v\in[(z-C_\beta)Y,zY]$ with
$C_\beta=1/(2(1-e^{-\gamma}))$. The first $j$ forward
steps have score less than $D_k\le\beta m$ by strictness.
Choose $j=\lfloor\epsilon k\rfloor$ with $\epsilon a<\gamma/2$.
For large $k$ the odd count in these steps is at least
$\beta(j-m)>(1/2+c')j$ for some $c'>0$. Count on complete
periods of length $2^j$ by the binomial tail, and use
$2^j/Y\ll e^{-\gamma k/2}$ on the incomplete period.
This proves (6).

On summing $f_t$ over the translated grid in (5), character
orthogonality and the triangle inequality give at most $3^q$
times the maximum count in (6) divided by $d_t$. Thus
$$
        \sum_{3^q y=x} f_t(y)\ll \exp(c_t-ck).
$$
Hölder gives the bound
$O(\exp(\alpha(c_t-ck)+(1-\alpha)qb))$ for the sum of the
$\alpha$-powers. Choose $\alpha$ close enough to one to leave
a fixed negative multiple of $k$ relative to $c_t$. This proves
(5). The clock hypotheses concerning exponential tails, possible
grades at a common length and the dyadic test also hold directly
by the construction.

## 4. Passing from lifts to the trit density

Write $p=2\alpha$. Compose $n$ blocks with independent conditional
digits and independent Haar trit input after the last block. For a
given clock string let $g_n$ be the resulting trit density, with
$g_0=1$. It is constant on classes modulo $\prod_{i=1}^n Q_i$.
On all characters of the group for the first $n-1$ clocks,
$\widehat g_n$ equals $\widehat g_{n-1}$ since the last block
has no effect there. On the remaining characters use these
same clocks in **reverse order**, as in [Masks (6)][M].

More precisely, in reversed order number clocks from zero,
put $P_i=\prod_{j<i}Q_j$ and $A_i=\prod_{j<i} M_j$. The
lift starting at zero indexed by $v\bmod P_n$ has
$$
      x_{i+1}=v A_{i+1}/P_{i+1},\qquad
      z_i=v A_i/P_{i+1}\pmod1 .
$$
These are distinct by the last coordinate. They satisfy
$Q_i z_i=x_i,\ M_i z_i=x_{i+1}$ and hence
$Q_i x_{i+1}=M_i x_i\bmod1$. Multiplying the character
index by the product of the $M_i$ merely permutes indices,
and the phase of the digit at index $i$ then equals
$z_i$ up to the Fourier sign. The additional characters
are exactly the lifts with $x_1\ne0$. Hence
$$
       \sum_\chi|\widehat g_n(\chi)-\widehat g_{n-1}(\chi)|^p
                = \sum_{x_1\ne0}
                       \prod_{i<n}(f_{t_i}s_{t_i})^\alpha(z_i),
$$
summing on the right over the indicated lift paths.

By [Pressure](PRESSURE.md) the expected right hand side is
$O_A((1+n)^{-A})$ for every $A$, using reversal of the iid
clock law. The expected transforms therefore converge in
$\ell^p$, with rapidly summable norm tails. Since $p<2$ this
also gives $L^2$ convergence of the averaged densities.
Testing fixed cylinders identifies their limit with the
density of $Z$ conditional on $\mathcal S$, since cumulative
grade tends to infinity almost surely.

To see the rate at trit depth $j$ first truncate the block
expansion at $\lfloor\eta j\rfloor$ blocks for sufficiently
small $\eta>0$. By the exponential length moment the total
grade exceeds $j$ there with probability $O(e^{-c_\eta j})$.
Earlier truncations on the other strings are fixed by trit
projection. The expected $\ell^p$ norm lost on exceptional
strings is exponentially small as well. Indeed apply Hölder
on the clock space using the bounded $p$-moment of
$\|\widehat g_n\|_{\ell^p}$, supplied by Minkowski and the
summable $p$-moment bounds for its increments. Projection
keeps a subset of the characters and has norm one. Restore
the block expansion and multiply by $\Pr(\mathcal S)$ to get
(1).

The full character count in (1) is over the **compact trit
group**. On a short ordinary interval, many high-conductor
characters can have almost the same values. No estimate
without a restriction on such concentration is being inferred
for a single ordinary row.

## 5. Finite replay

Run `python3 -B regeneration_check.py` for the combinatorial
identities. The script checks 10,256 finite strict cuts, 7,447
variable-duration Fourier lifts against direct digit sums, and
21,719 microstep refinements. It uses small blocks for arithmetic
only and checks no limiting claims.

[T]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md
[M]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/global/MASKS.md
