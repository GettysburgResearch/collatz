# Ternary Fourier paths beyond the last available digit

**Explore · PROPOSED, source-qualified.** This is the main analytic
ingredient of [Placement](Placement.md). It uses the fixed-total
dictionary results of [Blocks](../../exceptions/Blocks.md), including
[Errors](../../exceptions/Errors.md) and
[Packing](../../exceptions/Packing.md), at [the preceding PR 265
head][pin]. Their Subspace Theorem input and review obligations
are inherited. The new question here is how to use $n$ digits
when the required modulus exceeds their natural ternary modulus
by a large factor.

[pin]: https://github.com/GettysburgResearch/collatz/tree/f3f878838fae3b5bbf9928ff585bfa2539af2503/research/relaxed-bridge/exceptions

## 1. Fixed-start input

Use a dictionary as in [Blocks §1](../../exceptions/Blocks.md).
Thus pairwise distinct words of $b$ positive gaps of the same
total $u$, more than $P=3^b$ in number, give integer digits
$$
                    \sum_{i=1}^b 3^{i-1}2^{u-g_1-\cdots-g_i}.
$$
Use the normalized alphabet $\mathcal D$ obtained by subtracting
its minimum and dividing by the gcd of the differences. Put
$Q=2^u>P$, $\beta=Q/P$ and
$$
 f(z)=|\mathcal D|^{-1}\sum_{a\in\mathcal D}\exp(2\pi i a z).
$$
Read paths on the circle through centered lifts in $[-1/2,1/2)$
satisfying
$$
               P z_{j+1}-Qz_j=e_j\in\mathbb Z\quad(0\le j<n).
$$
Write $k$ for the number of nonzero $e_j$. Each path has weight
$w=\prod_{j=1}^n |f(z_j)|^2$.

We use the following consequence of
[Blocks §§2,6](../../exceptions/Blocks.md). For constants
$c,C>0$, uniformly in $z_0$ and $n$,
$$
             \sum_{\text{paths from }z_0} w\,e^{ck}\le C.         \tag{1}
$$
Indeed [Packing (1)](../../exceptions/Packing.md) bounds the sum
of the majorizing products $\prod G(z_j)$ with given $k$ by
$C_t e^{tk}$ for arbitrary $t>0$, uniformly in the initial point.
By Blocks (4), passing back to $|f|^2$ saves
$\exp(-c_0\sum_{j=1}^n|z_j|^2)$. Each nonzero error except possibly
the first forces one of its two arguments to have absolute value
at least $1/(P+Q)$. Thus the exponent saves a fixed multiple of
$(k-1)$, sufficient after choosing $t,c$ small and summing.

## 2. Summing over an unknown starting point

**Theorem.** There is a fixed finite $A>1$ depending on the
dictionary such that, as $n\to\infty$, uniformly over positive odd
integers $D$ with $B=\max(1,\lceil\log_P D\rceil)$ and
$n\ge(2B)^A$, one has
$$
     \sum_{z_0\in D^{-1}\mathbb Z/\mathbb Z,\ z_0\ne0}
                  \ \sum_{\text{paths from }z_0} w=o(1).        \tag{2}
$$
The same conclusion holds with weight $w e^{ck/4}$.
The constants need not be effective.

The cost of admitting $D$ initial points in (1) might appear to
be a factor $D$. We show that the entropy of that choice must
be paid repeatedly. The real expansion $\beta>1$ and rational
grid of the states are both essential.

Consider any probability on these paths, with $z_0\ne0$. Use
natural logarithms for entropy and put $h=H(z_0)$. At date $j$,
$z_j$ belongs to the grid of denominator $DP^j$ and determines
$z_0$ because
$$
                  P^j z_j=Q^j z_0\bmod1,\qquad (D,Q)=1.
$$
In particular $z_j\ne0$. Choose a positive integer $K$ so large
that $\beta^K>P$. Whenever the following window lies in the path,
the consecutive $L=K(B+j)$ errors beginning at $j$ determine
$z_j$ and hence $z_0$. In fact by solving the real recurrence
backward, the possible $z_j$ lie in an interval of length
$\beta^{-L}<1/(DP^j)$. There must be at least one nonzero error
in this window since otherwise $|z_{j+L}|=\beta^L|z_j|>1$.

Let $r$ be the expected number of nonzero errors in that
window. With at most $J=2(P+Q)$ possible nonzero error
values, subadditivity and concavity of binary entropy give
$$
             h\le H(\text{window})\le r\log(eJL/r)
                         \le r\log(eJL).
$$
Start disjoint windows at $j_l=B((K+1)^l-1)$ for $0\le l<t$,
where $t=\lfloor\log(1+n/B)/\log(K+1)\rfloor$. Thus
$$
      \mathbb E k\ge t,\qquad
      \mathbb E k\ge h
          \sum_{l<t}\frac1{\log(eJKB)+l\log(K+1)} .              \tag{3}
$$
The sum is at least
$\log(1+t\log(K+1)/\log(eJKB))/\log(K+1)$ by integration.
For $n\ge(2B)^A$ we can make it at least $2/c$ uniformly by
choosing $A$ sufficiently large. Indeed
$t\log(K+1)\ge A\log(2B)-\log B-\log(K+1)$.
Also $t\to\infty$ uniformly with $n$.

If the sum with weight $w e^{ck/4}$ is positive, normalize
these weights to obtain the path probability. By relative
entropy against the weights in (1) conditional on $z_0$,
$$
 H(\text{path}\mid z_0)+\mathbb E\log w+c\mathbb E k\le\log C.
$$
Consequently the logarithm of the sum equals
$$
 h+H(\text{path}\mid z_0)+\mathbb E\log w+
        (c/4)\mathbb E k\le\log C-(c/4)t
$$
by (3), proving (2).

## 3. Two independent parts of each digit

Take now $P=27$, $Q=2^{66}$. At each digit, choose independent
uniform $E_1\in[33,64]$, $E_2\in[1,32]$ on integers, independently
between digits. The digit is
$$
       a=2^{E_1}+3\cdot2^{E_2}+9,
       \qquad (g_1,g_2,g_3)=(66-E_1,E_1-E_2,E_2).
$$
Fixing either exponent and varying the other gives $32>P$
distinct words. Both one-variable dictionaries in §1 normalize
to the same alphabet $\{2^j-1:0\le j\le31\}$. The scales
restoring their variable parts are $d_1=2^{33}$ and $d_2=6$.
Thus the digit is a constant plus independent normalized digits
with these two multipliers.

With independent copies $a_i$ define
$$
            X_n=\sum_{i=1}^n P^{i-1}Q^{-i}a_i .
$$
For any odd $D$ and $n$ in (2) consider this sum modulo
$N=DP^n$, interpreting powers of $Q$ as units. Write
$\widehat\mu_n(l)=\mathbb E\exp(2\pi i l X_n/N)$
for its discrete Fourier transform. We claim
$$
                 \sum_{l\bmod N,\ D\nmid l}
                             |\widehat\mu_n(l)|=o(1).           \tag{4}
$$
Indeed the product from part $r=1,2$ has absolute value
$\prod_{j=1}^n |f(z_j)|$ on the path given by
$$
       z_{n+1-i}=\frac{l d_r Q^{-i} P^{i-1}}N\bmod1
                            \quad(1\le i\le n+1)
$$
with inverses modulo $N$. In particular
$z_0=l d_r Q^{-n-1}/D\bmod1$ and $Pz_{j+1}=Qz_j\bmod1$.

For $r=1$ the terminal $z_n$ determines $l$, since $d_1$ is
a unit. Also $D\nmid l$ forces $z_0\ne0$, so the sum of squares
of these products is $o(1)$ by (2). For $r=2$ the multiplicity
is at most three and we allow even $z_0=0$. The square sum is
bounded by (1)–(2). Independence and Cauchy–Schwarz give (4).

## 4. A fixed ball of admissible residues

The ternary limit $X_\infty$ of the same series has a **continuous**
density $p$ for additive Haar probability on $\mathbb Z_3$.
Indeed each normalized part has an $L^2$ density by Blocks (2),
or by (1) at $z_0=0$ and Parseval for cylinder densities.
Multiplication by $d_1$ or $d_2$ preserves existence of an $L^2$
density since their images have finite index. Convolution of two
$L^2$ densities is continuous by Cauchy–Schwarz and continuity
of translation in $L^2$ (approximate by locally constant functions).
Translation by the deterministic part preserves continuity.

All values are units since the first digit is prime to three.
Choose a fixed ball $a_0\bmod 3^r$ of units on which $p\ge2c_*>0$
for some $r\ge1$. For every $t\bmod N$, Fourier inversion and (4)
give uniformly
$$
 N\Pr(X_n=t\bmod N)
     =P^n\Pr(X_n=t\bmod P^n)+o(1)
     =p(t)+o(1).                                               \tag{5}
$$
The characters divisible by $D$ give exactly the middle main term.
It is the average of $p$ on $t\bmod P^n$ by equality of $X_n$
and $X_\infty$ modulo $P^n$, so the last estimate follows by uniform
continuity. In particular each residue with $t\equiv a_0\bmod3^r$
occurs with probability at least $c_*/N$ for all sufficiently large
$n$ in the uniform range. The proof gives no practical threshold.
