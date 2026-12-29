# Fourier decay and three trit sums at the closing denominator

**Explore · PROPOSED, source-qualified.** Use $g_j,k,A_j,n,L_j,D$
and the fixed strip hypothesis (1) of [TritMass](TritMass.md).
Write $G=\mathbb Z/D$ and let $\mu$ be the probability law on $G$ of
$$
                   \sum_{j<k} b_j L_j
$$
for independent uniform trits $b_j$. Thus $\mu(a)=N_a/3^k$.
Write $e(x)=\exp(2\pi i x)$, $\widehat\mu(\xi)=\sum_a\mu(a)e(a\xi/D)$.
We prove
$$
         \boxed{\displaystyle
          \max_{\xi\in G\setminus\{0\}}|\widehat\mu(\xi)|
                     = o_F\big(k^{-1/2}(\log k)^{-1}\big).}       \tag{1}
$$
The maximum over an empty set means zero. All little-oh estimates
are uniform over calendars satisfying the stated hypotheses.

The $o_F(k^{-1/2})$ estimate in §1 is elementary. The extra
logarithm uses the height-sensitive parameter in Matveev's theorem,
in the form of [Ziegler, Lemma 2][m]. Section 3 also uses the
second and exponential moments of TritMass, including the
two-logarithm input there.

For example, for **every** prescribed $a\in G$,
$$
  \#\{(b,b',b''):\ \sum_{j<k}(b_j+b'_j+b''_j)L_j=a\bmod D\}
       =\frac{3^{3k}}D\left(1+o_F\big(k^{-1/2}(\log k)^{-1}\big)\right).
                                                                    \tag{2}
$$
The three words have length $k$ with the trit alphabet. One can
even restrict each of the last two words to arbitrary sets of
density at least $k^{-1/2}$ and retain relative error $o_F(1)$
against the corresponding uniform prediction. The exponent $-1/2$
here is included, with any fixed positive constant multiplier
in the density threshold.

## 1. Centered phases and homogeneous runs

Fix a nonzero character $\xi$, and let $\theta_j\in(-1/2,1/2)$
represent $\xi L_j/D$ modulo one, indexed cyclically. None
is zero since the $L_j$ are units modulo the odd $D$. Then
$$
  3\theta_{j+1}=2^{g_j}\theta_j+e_j,\qquad e_j\in\mathbb Z,\qquad
   |\widehat\mu(\xi)|=\prod_{j<k}
              \left|\frac{1+2\cos(2\pi\theta_j)}3\right|.         \tag{3}
$$
The final edge uses $2^n=3^k\bmod D$. Call an edge with nonzero
$e_j$ a carry. Their number $r$ is positive, since a full lap
without them would multiply the nonzero starting phase by
$\lambda=2^n/3^k>1$.

Partition the cyclic vertices into runs, each beginning just
after a carry and ending at the input to the next carry. The
interior edges of each run are homogeneous. Every product
of $2^{g_j}/3$ on a cyclic interval of length at most $k$ is
between $F^{-2}$ and $F^2$. Thus the absolute phases on a run
are comparable with constants depending only on $F$.
Write $h_1\ge\cdots\ge h_r\ge1$ for the run lengths in sorted
order, and put missing lengths equal to one.

Let $S=\sum_j\theta_j^2$. We have $r\ll_F S$, since one of
the endpoints of every carry has magnitude bounded below.
Each factor in (3) is at most $\exp(-c\theta_j^2)$ for
an absolute $c>0$. Also the factor at the output of a carry
$j$ is $O_F(|\theta_j|)$. Indeed for sufficiently small
$|\theta_j|$, (3) forces $e_j=\pm1$, and the factor vanishes
at the corresponding point $\pm1/3$ and is Lipschitz. For
larger input this follows by increasing the constant.
Take the latter bound at exits from up to three longest runs
and the exponential estimate at all remaining factors. Each
selected input is $O_F(\sqrt{S/h_i})$. Absorbing bounded factors
and polynomial powers of $S$ into the exponential, we obtain
$$
     |\widehat\mu(\xi)|\ll_F
             e^{-c_F S}(h_1 h_2 h_3)^{-1/2} .                    \tag{4}
$$

In fact $S\to\infty$ uniformly. Otherwise pass to a sequence
with bounded $S$, hence boundedly many carries. Pass to a
subsequence with the same positive number of runs in cyclic
order, each of constant length or of length tending to
infinity. At least one run is long in the latter sense.
The phases on all such runs tend uniformly to zero.
Between the end of a long run and the beginning of the next
long run, possibly the same run cyclically, there is a bounded
positive number of edges including a carry. The integers
$g_j,e_j$ on them can be fixed on a subsequence, since
$2^{g_j}\le3F$. In the limit we obtain a finite phase path
from zero to zero with a carry. This is impossible. Reading
forward the denominators divide powers of three, and reading
backward they divide powers of two. Hence every phase is an
integer in $[-1/2,1/2]$ and all are zero. This proves the claim.
Since $h_1\ge k/r$, (4) already gives $o_F(k^{-1/2})$.

## 2. Cost of returning through the two next longest runs

We can assume $S\le C_F\log k$ for a sufficiently large fixed
constant, since otherwise the original exponential bound suffices
for (1). Let $u,v$ be respectively the last and first vertices
of a longest run. Both phases are $O_F(\sqrt{Sr/k})$, hence
$\le k^{-1/3}$ in absolute value for large $k$. Follow the path
from $u$ to $v$ through the complementary edges, including the
carry out of $u$. For any segment we can write the phase map as
$$
                        x\longmapsto (2^a x+w)/3^l,              \tag{5}
$$
where $l$ is its length, $a$ the total exponent and $w$ an
integer, with $|w|\ll_F 3^l$ since the actual endpoint phases
are bounded and $2^a/3^l\le F^2$.

The integer $w$ for the whole complementary path is nonzero.
If it were zero, the whole lap would be homogeneous as an
affine map, contradicting $\lambda>1$ and $\theta_v\ne0$.
Thus its length $1+\sum_{i=2}^r h_i$ is $\gg_F\log k$, by
(5) and the endpoint bounds. In particular $r\ge2$ for large
$k$. Put $H=h_2$. Split this path at the beginning and end
of a run of length $H$ belonging to the second place in the
ordering. Its $H-1$ interior edges are homogeneous with
exponent $a$. Let the segments before and after have lengths
$l_1,l_2$, exponents $a_1,a_2$ and integers $w_1,w_2$
from (5). We have
$$
        J=l_1+l_2=2+\sum_{i=3}^r h_i\le r h_3,\qquad
        H+J\gg_F\log k .
$$
Evaluating the total affine offset gives
$$
  0<\left|\frac{2^{a_2+a}}{3^{l_1+H-1}}w_1+w_2\right|
                          \ll_F 3^{l_2} k^{-1/3}.                 \tag{6}
$$

We claim
$$
                         \log k\ll_F J\log(e+H/J).               \tag{7}
$$
Here $e$ without argument is the base of natural logs.
If $J\ge c\log k$ for a fixed sufficiently small $c>0$ this
is immediate. Otherwise (6) is $\ll_F k^{-1/4}$. Neither
integer can vanish. If $w_2=0$ the coefficient of $w_1$ is
at least $F^{-2}3^{-l_1}$, too large for (6) by the bound
on $J$. If $w_1=0$ use $|w_2|\ge1$. They have opposite signs.
Taking logs of the resulting near-equality gives
$$
  0<|\Lambda|\ll_F k^{-1/4},\qquad
  \Lambda=(a_2+a)\log 2-(l_1+H-1)\log 3+\log|w_1/w_2|.
$$
The rational $|w_1/w_2|$ has logarithmic height $O_F(J)$.
If this rational is outside the group generated by two and
three, apply [Matveev's bound][m] with field $\mathbb Q$,
the first two height parameters fixed and the last one
$C_F J$ for sufficiently large $C_F$. The last coefficient
is one, so $B=\max(1,\max_j |b_j|A_j/A_3)\ll_F 1+H/J$
in the notation of that bound. It gives
$\log|\Lambda|\ge -C'_F J\log(e+H/J)$.
If $|w_1/w_2|$ is a product of powers of two and three,
including one, absorb these exponents of size $O_F(J)$
and apply the ordinary two-logarithm bound with exponent
sizes $O_F(H+J)$, which suffices since
$\log(e+H+J)\ll J\log(e+H/J)$. If one remaining exponent
is zero, the claimed small nonzero linear form is already
impossible. This proves (7).

When $J>H$ we have $J\gg_F\log k$ by (7), so
$Hh_3\ge (J/r)^2\gg_F(\log k)^2/r^2$. When $J\le H$,
use $\log(e+x)\ll\sqrt x$ for $x\ge1$ in (7) to get
$HJ\gg_F(\log k)^2$, giving at least the same bound on
$Hh_3$. Thus (4) is at most a constant times
$$
                e^{-c_FS}\frac{r^{3/2}}{\sqrt k\log k}.
$$
Since $r\ll_F S$ and $S\to\infty$, this proves (1).

## 3. Triple sums with restricted sets of words

By Parseval and [TritMass (2)](TritMass.md),
$$
                     \sum_{\xi\in G}|\widehat\mu(\xi)|^2\ll_F1.
$$
Fourier inversion for the triple convolution and (1) now give
(2) by bounding a single factor off the zero frequency and
summing the squares of the others.

More generally let $\nu_i$ for $i=1,2$ be the trit sum laws
after conditioning on respective sets of words of positive
density $p_i$. For any such law $\nu$ with density $p$ we have
$$
       \sum_\xi|\widehat\nu(\xi)|^2
          =D\sum_a\nu(a)^2\le p^{-1}\mathbb E_\nu[D\mu(a)]
                              \ll_F p^{-1}\log(e/p).
$$
Indeed $\nu\le\mu/p$, and the exponential moment of $D\mu(a)$
under $\mu$ from [TritMass (2a)](TritMass.md) therefore costs
at most an additional factor $1/p$ under $\nu$. Apply Jensen.
Using Cauchy on the last two factors in Fourier inversion yields
$$
   \sup_a |D(\mu*\nu_1*\nu_2)(a)-1|
     \le o_F\big(1/(\sqrt k\log k)\big)
           \prod_{i=1}^2\sqrt{\log(e/p_i)/p_i}.
$$
This gives the stated density threshold. The argument is unchanged
under separate translations or multiplication by units of $G$
in the three summands. One may also use different calendars with
the same $k,n$ satisfying the same bound $F$.

**Boundary.** The proof uses three independent words. Its Fourier
estimate for one word controls a maximum, while the square sum
can still be of constant order. Neither estimate shows that an
individual class has asymptotic size $3^k/D$, or rules out the
constant one word landing in the zero class. Ordinary closure
remains open.

[m]: https://doi.org/10.1007/s40590-022-00450-7
