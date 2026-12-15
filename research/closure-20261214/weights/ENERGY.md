# The full leading term of the high dyadic moments

**PROPOSED written theorem.** Use the shortcut
$T(x)=(3^e x+e)/2,\ e=x\bmod2$ on $\mathbb Z_2$. Fix
$$
                 0<p<\log_3 2,\qquad p\ne 1/2 .
$$
Use the Bernoulli-$p$ parity measure $\eta_p$ of
[DYADIC](DYADIC.md) and the Fourier convention there. Put
$$
 F_n(v)=\widehat\eta_p(v/2^n),\qquad
 U_n(d)=\sum_{v\bmod2^n,\ v\ {\rm odd}} |F_n(v)|^d,\qquad
 \phi(x)=\frac{e^{-x^2/(2p(1-p))}}{\sqrt{2\pi p(1-p)}} .
$$
Write $\mathcal D=\mathbb Z[1/2]/\mathbb Z$ and
$\mathcal M=\{m\in\mathbb Z:\gcd(m,6)=1\}$, allowing both signs.
Use $C_p(m)$ from [PACKETS (10)](PACKETS.md).

For **all sufficiently large real $d$** we obtain
$$
 \boxed{\displaystyle
 \lim_{n\to\infty} n^{(d-1)/2} U_n(d)=
      \left(\int_{\mathbb R}\phi(x)^d\,dx\right)
      \sum_{\xi\in\mathcal D}|\widehat\eta_p(\xi)|^d
      \sum_{m\in\mathcal M}|C_p(m)|^d .}                         \tag{1}
$$
All three factors are finite and strictly positive. Also
$$
 \boxed{\displaystyle
   \lim_{n\to\infty}\sqrt n\max_{v\ {\rm odd}}|F_n(v)|
       =\phi(0)\max_{m\in\mathcal M}|C_p(m)| .}                  \tag{2}
$$
The dyadic shifts in the first sum are essential. For example,
shifting $v/2^n$ by $1/2$ multiplies its limiting profile at
$3^r m/2^n$ by $1-2p$.

This extends the line of [Wren and Weaver, Paper 95 v2][95]
and [PR 237, TERMINAL][terminal], [SEPARATION][sep] on the
**fair terminal parity sign**. We use their grade localization
method and obtain a power saving in a uniform inverse theorem
with a biased input. In detail, for odd $v$,
$$
 F_n(v)=(1-2p)\ \overline{\mathbb E
          [(-1)^{T^{n-1}X}e(-vX/2^n)]},
 \qquad e(t)=e^{2\pi i t},
$$
where the first $n-1$ shortcut parities of $X$ are iid of bias
$p$ and the last is independent fair. Indeed for each fixed
prefix, changing the final parity adds $2^{n-1}$ modulo $2^n$.
Thus the sign in this identity has a biased prefix. At $p=1/2$
the primitive $F_n$ vanish. The constants of the fair sign
problem are not the $C_p(m)$ used here.

The input proofs are DYADIC §§1–3, PACKETS §§2–5 and the
rational Subspace Theorem as stated in PACKETS §3. We reproduce
the adaptation of SEPARATION and TERMINAL §1. The onset of our
bounds is ineffective. The result leaves open the sixth moment
at $p=1/3$ in [ADDITIVE](../global/ADDITIVE.md). It makes no
pointwise assertion about a trit address or an ordinary orbit.

[95]: https://rstation.ai/problems/collatz/papers/95/v2
[terminal]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/TERMINAL.md
[sep]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/SEPARATION.md

## 1. Uniform statement

Here and below constants may depend on $p$. Define $Z_n(v)$
on odd residues to be zero except at
$$
 \begin{gathered}
 v\equiv 2^n \xi+3^r m\pmod {2^n},\\
 \xi\in\mathcal D,\quad \log_2\operatorname{ord}(\xi)\le n^{1/16},
 \qquad m\in\mathcal M,\quad |m|\le2^{n^{1/16}},\\
 r\in\mathbb Z_{\ge0},\qquad |r-pn|\le 2\sqrt n\log n .
 \end{gathered}                                                   \tag{3}
$$
For large $n$ these triples give distinct odd residues. Reduce
first modulo $2^{n-\lfloor n^{1/16}\rfloor}$ and use
$|3^r m|\le 2^{(p\log_2 3+o(1))n}$ to recover $3^r m$
as an integer, then use $3\nmid m$. At these residues set
$$
 Z_n(v)=\frac1{\sqrt n}\,\widehat\eta_p(\xi) C_p(m)
                     \phi\!\left(\frac{r-pn}{\sqrt n}\right).
$$
We prove
$$
                 \sup_{v\ {\rm odd}}|F_n(v)-Z_n(v)|
                          \ll n^{-1/2-1/100}.                    \tag{4}
$$
The small fixed exponents provide room for truncations.

## 2. Large contributions at one grade

For a chronological parity word $w$ of length $n$ let $Q_n$
be its number of ones and $D_w$ the integer satisfying
$2^nT^n X=3^{Q_n}X+D_w$. For $z\in\mathbb Z[1/6]$ write
$e_2(z)=e(z-\{z\}_3)$ with the trit fractional part of
PACKETS §2, so division by three is in the dyadic character
group. For iid Bernoulli-$p$ words put
$$
 P_{n,q}(v)=\mathbb E[1_{Q_n=q} e_2(-v3^{-q} D_w/2^n)],\qquad
 A_n(v)=\sum_q|P_{n,q}(v)|.
$$
The ungraded sum is $F_n(v)$ by the affine identity. We can
also take $v\in\mathbb Z[1/3]$ by reduction modulo $2^n$.
Use zero for missing grades.

Fix $\delta=1/32$. For each fixed $A>0$, suppose $v$ is odd
and $|P_{n,q}(v)|\ge n^{-A}$. Put $N=\lceil n/2\rceil$.
There is a path of $N$ pairs of bits, appending a dummy final
bit if $n$ is odd, whose first $n$ bits have grade $q$, with
the following properties. Write $r_i$ for the number of ones
in pair $i$, $R_i=\sum_{j<i}r_j$. Use centered representatives
in $(-1/2,1/2]$ and integer labels as in DYADIC,
$$
 x_i=4^i3^{-R_i}v/2^n\bmod1 \ \text{(dyadic pairing)},\qquad
     3^{r_i}x_{i+1}=4x_i+a_i,\qquad x_N=0 .
$$

* On each interval of $l$ bits the count differs from $pl$
  by at most $\sqrt l\log n$.
* There are $O_A(\log n)$ jumps $a_i\ne0$ and $O_A(1)$
  maximal zero runs of length at least $n^\delta$.

To prove this, reveal the pair counts under the iid law, also
giving the two bits of the last pair. Averaging each of the
remaining mixed pairs over both orders as in DYADIC §3 gives
$$
 |P_{n,q}(v)|\le \mathbb E[1_{Q_n=q} W'],
$$
where $W'$ omits the last mask of DYADIC. Tilt the iid law
of all bits by the integrand and normalize. Its relative
entropy plus $\mathbb E_{\rm tilt}[-\log W']$ is at most
$A\log n$, so this also holds with the relative entropy of
the pair counts by data processing. DYADIC §3 now gives
$O_A(\log n)$ expected jumps, allowing a constant for the last
pair. The scan in DYADIC §§1–2 gives
$$
      \mathbb E_{\rm tilt}\sum_{\rm scan}\log(2+h)
                    \ll_A\log n,
$$
where $h$ is the run length measured from a scan entrance.
Use $\alpha=\delta/2$ there in place of $1/4$. Case A still
gives a power saving, case B is unchanged and case C still uses
a fixed positive power of the run scale. The number of steps
taken *after* the first jump of any scan interval is at most
$O_p(\log n+n^\alpha)=o(n^\delta)$. Thus every actual maximal
run of length $\ge n^\delta$ has a distinct scan interval
measuring at least half its length. The first bullet fails
under the iid law with probability $O(n^2 e^{-c\log^2 n})$,
and the tilted density is bounded by $n^A$. Apply Markov's
inequality to both scan costs to obtain the asserted path.

We record its consequence for the centered representative of $v$:
$$
 v=-\sum_{i<N}2^{n-2(i+1)}3^{R_i}a_i .
                                                                    \tag{5}
$$
Indeed expand from $x_N=0$. At odd $n$ the last factor
$2^{-1}$ cancels since $x_{N-1}=1/2,\ a_{N-1}=-2$.
Outside the long maximal zero runs we have boundedly many
intervals totaling $O_A(n^\delta\log n)$ pairs. Group the
corresponding terms of (5) by interval and factor out common
powers of two and three, taking the minimum displayed exponents
after the endpoint cancellation. Dropping zero sums gives
$$
  v=\sum_{j=1}^L 2^{b_j}3^{u_j}c_j,\qquad L=O_A(1),\qquad
  u_j=p(n-b_j)+o(n),\qquad 1\le |c_j|\le e^{o(n)},              \tag{6}
$$
where $0\le b_j\le n$ and $u_j,c_j$ are integers, $u_j\ge0$.
Here the grade formula uses the first bullet and the short
total length of the intervals.

## 3. Separation and localization

For odd $v$, fixed $0<\lambda<\Lambda$ and integers
$\lambda n\le D\le\Lambda n$, we claim for every $A>0$
$$
             \min(A_n(v),A_n(3^D v))\ll_{A,\lambda,\Lambda} n^{-A}.
                                                                    \tag{7}
$$
Suppose both are at least $n^{-A}$ along an infinite sequence.
Then each has a grade of size at least $n^{-A-2}$ for large $n$,
so both admit (6). Subtract the second description from $3^D$
times the first, obtaining a sum divisible by $2^n$.

Pass to subsequences fixing the numbers of terms and all limits
$(b_j/n,u_j/n)$, including the additional shift $D/n\to d_*>0$
in the second coordinate for the multiplied terms. Group terms
by equal limiting pairs, discard zero groups and pass again to
a subsequence with fixed survivors. Each group is now an integer
$$
 Y_j=2^{b'_j}3^{u'_j}c'_j,\qquad 1\le|c'_j|\le e^{o(n)},\qquad
 (b'_j/n,u'_j/n)\to(\beta_j,\rho_j),
$$
by removing the minimum powers separately. Distinct groups
have distinct limiting pairs. Groups from opposite descriptions
cannot merge since at equal first limit the second limits
differ by $d_*$. At least one survivor has $\beta_j=0$, since
each of the original numbers is odd.

Here is the precise use of the Subspace Theorem. No nonempty
subset of these $Y_j$ can satisfy a fixed rational relation
with all coefficients nonzero along an infinite subsequence.
Otherwise choose a minimal such subset over all subsequences
and clear denominators. If its $\beta_j$ agree, the least
three-order is unique for large $n$, ruling out the relation.
Otherwise take the subgroup of least $\beta_j$. Its weighted
sum has two-order at least the next $\beta_j$ times $n$
up to $o(n)$, by the relation. Use the coordinates of this
subgroup in the rational Subspace Theorem of PACKETS §3.
Use coordinate forms at infinity, two and three, except
replace one form at two by the weighted sum. The systems are
independent and the product of absolute values is bounded by
$e^{-cn}$ for some $c>0$, since
$$
  |Y_j|_\infty |Y_j|_2 |Y_j|_3\le e^{o(n)},\qquad
                    v_2(Y_j)=\beta_j n+o(n)
$$
and the replacement gains an exponential factor. The coordinates
are at most exponential in $n$. In dimension one this is
impossible by the integer product formula. Otherwise the theorem
forces a fixed rational relation along a subsequence on this
strictly smaller set, a contradiction.

Finally apply the same argument to all groups, replacing at two
a coordinate with $\beta_j=0$ by their sum. Divisibility by
$2^n$ gives the exponential gain and the preceding independence
rules out the resulting relation. This proves (7).

Now split a word into a prefix of length $l$ and a suffix of
length $t=n-l$. Define $P^{[n]}_{l,j}(v)$ as $P_{l,j}(v)$
with $2^l$ in the phase replaced by $2^n$. Then
$$
 P_{n,q}(v)=\sum_j P^{[n]}_{l,j}(v)\,
                         P_{t,q-j}(3^{-j}v) .                     \tag{8}
$$
The prefix intercept is multiplied by $3^{q-j}$ and the
suffix intercept by $2^l$. For $q'-q=D\ge10$, take
$t=\lfloor D/5\rfloor$. Each prefix factor is $O(n^{-1/2})$
by the binomial bound. For each of $q,q'$ choose the index
maximizing the absolute suffix factor. The two chosen arguments
differ by a factor $3^d$ in the dyadic group in one direction,
with $4t\le d\le8t$, since the suffix grades are in $[0,t]$.
Use (7) at length $t$ with power $A+1$. At least one maximum
is $O_A((1+t)^{-A-1})$, and there are at most $t+1$ terms
in each sum. This proves for odd $v$
$$
     \min(|P_{n,q}(v)|,|P_{n,q'}(v)|)
              \ll_A n^{-1/2}(1+|q-q'|)^{-A},                    \tag{9}
$$
including bounded $D$ by the binomial bound. In particular
$A_n(v)\ll n^{-1/2}$ by fixing a maximizing grade $q'$.
For general $v$ this gives
$$
            A_n(v)\ll(1+s)^{-1/2},\qquad
               s=\log_2\operatorname{ord}(v/2^n).              \tag{10}
$$
Indeed the character sees only the first $s$ parities and the
remaining count convolves the grade sequence with a probability.
For $s=0$ use the trivial bound.

## 4. The last long run

Assume $|F_n(v)|\ge n^{-1}$ at an odd residue and let $q$
maximize $|P_{n,q}(v)|$. Take the path of §2 at that grade.
There is a long maximal run since the jump count is
$O(\log n)$. Write $[h,h+H)$ for the **last** such run,
$H\ge n^\delta$. There is a jump at $N-1$, hence $h+H<N$,
and only $O(n^\delta\log n)$ pairs remain after the run.
Set
$$
  i=h+\lfloor H/2\rfloor,\qquad l=2i,\qquad t=n-l .
$$
In particular $H\le t\ll H\log n$. By expansion to the
midpoint,
$$
 \begin{split}
  v&=2^t U+b,\qquad
       U=-\sum_{j<i} 2^{l-2(j+1)}3^{R_j}a_j,\\
  b&=3^{R_i} W,\qquad
  W=2^t x_i=3^{R_{h+H}-R_i}\,2^{n-2(h+H)}x_{h+H}.
 \end{split}                                                     \tag{11}
$$
The number $W$ is an odd integer. For some $c>0$ we have
$$
                |W|2^{-t}\le e^{-cH},\qquad v_3(W)\ge cH .
                                                                    \tag{12}
$$
Indeed on the half run, the count per pair is $2p+o(1)$
and $3^{2p}<4$. The same real estimate holds at $x_h$
by using the whole run. Thus if $h>0$ then $a_{h-1}$ is
a nonzero integer of absolute value at most two, by
$|4x_{h-1}|\le 2$ and $|3^{r_{h-1}}x_h|=o(1)$. The last
nonzero term for $U$ has uniquely smallest two-order. Hence
$$
 s=\log_2\operatorname{ord}(U/2^l)=
 \begin{cases}
 0,& h=0,\\
 2h-v_2(a_{h-1}),& h>0,
 \end{cases}
 \qquad n\le s+2t+1 .                                            \tag{13}
$$

If $s<n^\delta$, (11) is precisely of type (3), with
$\xi=U/2^l\bmod 1$ and $b=3^r m$. Indeed the odd integer
$2^{n-2(h+H)}x_{h+H}$ has magnitude at most
$2^{O(n^\delta\log n)}$, so removing its threes changes the
grade $R_{h+H}$ by $O(n^\delta\log n)$. This grade differs
from $q$ by the same bound and $|q-pn|\le\sqrt n\log n$.

It remains to bound $F_n$ when $s\ge n^\delta$. In (9) fix
the maximizing grade $q$. We may restrict the ungraded sum
to grades $q'$ with $|q'-q|\le n^{\delta/2}$ at cost
$O_A(n^{-A})$ for every fixed $A$. For each of these grades
we claim
$$
    P_{n,q'}(v)=\sum_j P_{l,j}(U)\, P_{t,q'-j}(3^{-j} b)
                         + O_A(n^{-A}).                          \tag{14}
$$
In (8) the suffix factor already equals the one displayed.
For $|j-R_i|>\epsilon H$ with small fixed $\epsilon>0$, the
suffix grade $q'-j$ differs from $pt$ by at least
$\epsilon H/2$ for large $n$. This follows from
$|q-R_i-pt|\le\sqrt t\log n$ and $t\ll H\log n$.
The binomial tail $O(\exp(-c_\epsilon H^2/t))$ suffices for
these terms on both sides.

For the remaining $j$ the extra prefix phase is
$$
       e_2\left(-\frac{3^{-j} b}{2^t}\frac{D_{\rm pre}}{2^l}\right).
$$
By (12), choosing $\epsilon$ small, $3^{-j}b/2^t$ is
trit integral and has real size $\le e^{-c'H}$. The intercept
$D_{\rm pre}/2^l$ is trit integral too, so this phase uses
only the real coordinate. Under unconditioned bits the intercept
has uniformly bounded fractional moment of some order
$0<\theta<1$. In the reversed series of PACKETS §2 this
follows by subadditivity since
$$
                   (1-p+p3^\theta)2^{-\theta}<1
$$
for sufficiently small $\theta$, by $p\log 3<\log 2$.
The mean change in the phase, even with a grade indicator,
is therefore $O(e^{-c'\theta H})$. This proves (14).

Sum (14) absolutely, then extend the nonnegative sum over all
suffix grades. Equations (10), (13) and oddness of $b$ give
$$
 |F_n(v)|\le
  A_l(U)\sup_j A_t(3^{-j} b)+O_A(n^{-A})
       \ll ((1+s)t)^{-1/2}\ll n^{-1/2-\delta/2}.                  \tag{15}
$$
Thus (4) holds outside (3).

## 5. Uniform profile on the shifted frequencies

We first note that for each $m\in\mathcal M$, $\ell\ge1$ an
integer and $a=m/2^\ell$, the following is exact:
$$
          C_p(m)=\sum_{k\in\mathbb Z}
                   f_p(3^k a)\widehat\eta_p(3^k a).               \tag{16}
$$
Here $f_p$ is the two-coordinate transform in PACKETS §2,
and $\widehat\eta_p$ reads the dyadic character. For
$1/2\le |a|<1$ this follows by applying PACKETS (4) to
$3^r m/2^n$ with $\ell$ fixed and $r=\lfloor pn\rfloor$,
then taking the limit as in PACKETS §4. The left profile
is PACKETS (1), and (5) there dominates the $k=r-Q_{n-\ell}$
sum. The same proof works for $|a|\ge1/4$, enlarging constants
at fixed $a$. To see the identity for any smaller $|a|$,
use the first-bit identities
$$
 \begin{split}
 f_p(2z)&=(1-p)f_p(z)+p e_2(-z)f_p(3z),\\
 \widehat\eta_p(z)&=(1-p)\widehat\eta_p(2z)+
                p e_2(-z/3)\widehat\eta_p(2z/3).
 \end{split}
$$
The first follows from the intercept recursion and the second
from the two inverse branches. For $f_p(3^k a)$ with smaller
$|a|$ the negative tail is still rapid by the trit argument
of PACKETS §3, where reducing $|a|$ only decreases the real
perturbation, and the positive tail is rapid by its real
argument for $k$ sufficiently large at fixed $a$. Thus one
can sum the identities over $z=3^k a$ and shift indices to
see that the series in (16) agrees at $a$ and $2a$.

For (3) choose $\ell=1+\lfloor\log_2|m|\rfloor$, so
$1/2\le |a|<1$. Put $t=n-\ell$ and
$s=\log_2\operatorname{ord}(\xi)$. The shift contributes a
mark $Y=e(\xi X)$ determined by the first $s$ chronological
bits, with $s<t$. As in PACKETS (4),
$$
 F_n(v)=\sum_{q=0}^t \Pr(Q_t=q)\,\widehat\eta_p(3^{r-q}a)
       \mathbb E[Y\psi_{3^{r-q}a}(B_t)\mid Q_t=q] ,              \tag{17}
$$
where $B_t=D_{\rm pre}/2^t$ uses the reversed prefix. We
show that the sum with $|k|=|r-q|>n^{1/10}$ contributes
$O_A(n^{-A})$ for all $A$. Restrict first to
$|q-pt|\le4\sqrt n\log n$ by the binomial tail. Now
$|k|\ll\sqrt n\log n$ and $|3^{k+q}a|2^{-t}\le1/2$.
The proof of PACKETS (5) uses mixed-pair swaps only in the
first $O_p(|k|)$ **reversed** bits. These avoid the $s$
bits determining $Y$, so the same bound holds with this
mark. This proves the asserted tail estimate.

For $|k|\le n^{1/10}$ truncate $B_t$ to the first
$L=\lceil n^{1/5}\rceil$ reversed bits. The real tail has
unconditional $\theta$-moment $O(e^{-cL})$ by the bound
in §4. Also, except with probability $O(e^{-cL})$, there
are more than $n^{1/10}$ retained ones, making the trit tail
invisible. Even paying the real frequency factor
$O(3^{\theta n^{1/10}})$ and conditioning on the grade at
cost $\exp(O(\log^2 n))$ by Stirling, the character error
in mean is $O_A(n^{-A})$. The joint law of the first $s$
and last $L$ chronological bits differs in total variation
from iid Bernoulli-$p$ by
$$
 O\left((s+L)\left(\frac{\log n}{\sqrt n}+\frac{s+L}{n}\right)\right)
                        =O(n^{-1/4}).
$$
Indeed they are drawn without replacement from a population
with fraction $q/t$ of ones, and each conditional probability
differs from $p$ by the quantity in parentheses. Going back
to the infinite intercept under iid bits costs the same
unconditional tail bound. Consequently the conditional
expectation in (17) is
$$
              \widehat\eta_p(\xi) f_p(3^k a)+O(n^{-1/4}).
$$
Uniform Stirling on this grade range gives
$$
   \Pr(Q_t=q)=n^{-1/2}
    \left(\phi\!\left(\frac{r-pn}{\sqrt n}\right)+O(n^{-1/4})\right).
$$
Here the shift $k$ and the omitted $\ell$ bits change the
standardized argument by $O(n^{-2/5})$, and the relative
Stirling error is $O_p(n^{-1/2}\log^3 n)$. Summing over
the $O(n^{1/10})$ central $k$ and using (16) with the
uniform rapid $f_p$ tail from PACKETS (5) proves (4)
on the remaining residues.

## 6. Summing the profile

Choose $D>1$ sufficiently large that
$\sum_{\xi\in\mathcal D}|\widehat\eta_p(\xi)|^D<\infty$ by
DYADIC (1). Then also
$$
                  \sum_{m\in\mathcal M}|C_p(m)|^D<\infty .
$$
Indeed, on $2^{\ell-1}\le |m|<2^\ell$ use (16) and the
uniform bound $|f_p(3^k a)|\ll_p(1+|k|)^{-2}$.
Convexity gives
$$
  |C_p(m)|^D\ll_{D,p}
       \sum_k(1+|k|)^{-2}|\widehat\eta_p(3^k m/2^\ell)|^D .
$$
At fixed $k$ the characters have order $2^\ell$ and bounded
multiplicity since three is invertible and the interval has
length less than $2^{\ell+1}$. Thus the shell contributes
$O_{D,p}(U_\ell(D))$. This proves the summability. PACKETS §5
gives a nonzero coefficient, so the supremum over $m$ is a
strictly positive maximum. Equation (2) now follows from
(4), taking $\xi=0$ and $r$ nearest $pn$ for the lower bound.

For each $d\ge D$, the distinct triples (3) give (1) with
$F_n$ replaced by $Z_n$ by a Gaussian Riemann sum and the two
converging series. In particular
$\sum_{v\ {\rm odd}}|F_n(v)-Z_n(v)|^D=O(1)$ with the sum
over residues modulo $2^n$. Interpolate with (4) to obtain
$$
    \sum_{v\ {\rm odd}}|F_n(v)-Z_n(v)|^d
                 \ll_{p,d} n^{-(1/2+1/100)(d-D)} .
$$
This is $o(n^{-(d-1)/2})$ when $d>51D-50$. The triangle
inequality for the $\ell^d$ norm proves (1) for these $d$.

[check_energy.py](check_energy.py) checks finite phase splits,
dyadic shifts, the last-run arithmetic and the relation to
the terminal sign. It does not test the asymptotic bounds.

