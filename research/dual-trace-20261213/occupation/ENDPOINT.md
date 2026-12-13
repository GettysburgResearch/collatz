# A sharp Fourier model for counted trajectories with an arbitrary terminal precision

**Proposed theorem.** The count and endpoint of a single trajectory
can be replaced, in a whole class of correlations, by a random
count and a deterministic multiplication followed by rounding down.
There is no bound on the number of endpoint bits. We also identify
the sharp transition for predicting an input character from the
count and endpoint. The proof uses finite parity coding, a moment
estimate and elementary binomial bounds. It does not use the
stationary density theorem, DYADIC, WINDOW or any prime estimates.

Write $T(2a)=a$, $T(2a+1)=3a+2$ on the integers, $Q_n$ for the
number of odd departures through n steps and $p_n$ for the fair
binomial distribution. Let $n\ge1$, $k\ge0$ be integers,
$N=2^{n+k}$, $G=\mathbb Z/N$. For $X$ uniform on G, define
$$
 \mathcal O(X)=(Q_n(X),T^n X\bmod 2^k),\qquad
 \mathcal L(X)=(J,\lfloor 3^J X/2^n\rfloor\bmod 2^k),
                         \quad J\sim p_n
$$
where J is independent of X. Both outputs make sense on G and
both have product law $p_n$ times uniform probability on
$\mathbb Z/2^k$. For the first this follows by parity lifting,
and for the second by multiplication by an odd number.

For every $\epsilon>0$ we claim
$$
 \boxed{\displaystyle
 \sup_{u\in G}\ \sup_{|g|\le1}
 \left|\mathbb E\,e(uX/N)
       \big(g(\mathcal O(X))-g(\mathcal L(X))\big)\right|
                     \ll_\epsilon n^{-1/4+\epsilon}.}                \tag{1}
$$
Here $e(v)=\exp(2\pi i v)$, g can be any complex test on the
joint output, and all constants are independent of k. The same
estimate holds on the full binary integers with Haar probability,
using arbitrary measurable bounded g and any continuous character.
Rounding down there means deleting n low bits.

For example take X and Y independent and uniform and let
$Z=z-aX-bY$ with odd a,b and arbitrary z. In
$$
                \mathbb E\,f(X)h(Y)g(\mathcal O(Z))                \tag{2}
$$
one can substitute $\mathcal L(Z)$ at cost
$O_\epsilon(n^{-1/4+\epsilon})$ uniformly over functions
bounded by one. By repetition one can substitute at all three
inputs, using separate independent counts. Thus the resulting
test only requires random independent counts and ordinary
integer arithmetic, even if the original test reads many
further steps via the endpoints. This is for products of tests.
An arbitrary joint test of all the endpoints is a different question.

Let $\gamma=\log_2 3$ and $\Phi$ be the standard normal distribution
function. Uniformly in k, there is a sharp formula
$$
 \boxed{\displaystyle
    \sup_{u\ne0,\ |g|\le1}
         |\mathbb E\, e(uX/N)g(\mathcal O(X))|
    = 2\Phi\left(\frac{k}{\gamma\sqrt n}\right)-1
                                      +O_\epsilon(n^{-1/4+\epsilon}).} \tag{3}
$$
Consequently in (2) for $k=o(\sqrt n)$ the counted trajectory
of Z can be replaced by an independent output with its marginal
law. At $k\asymp\sqrt n$ and above there are character tests with
a nonvanishing correlation. Formula (3) is also the supremum
of the absolute discrepancy in (2) from the independent marginal,
over the three tests. Indeed use Fourier inversion in Z and
Cauchy–Schwarz on the two remaining transforms, whose arguments
are permuted by a,b. This proves the upper bound and the same
argument gives (2) from (1). For equality in the discrepancy
choose f and h to be the individual characters giving the
maximizing nonzero frequency, absorbing any fixed phase.

## 1. A statement at every frequency

For a parity word of length n write s for its count and C for
its integer numerator, so
$$
               2^n T^n X=3^s X+C.
$$
In chronological order the input intercept is
$Y_n=-3^{-s}C$, interpreted in binary residues. Thus
$X=Y_n+2^n3^{-s}U$ in G with $U=T^nX\bmod2^k$. All $2^n$
parity words are equiprobable and U is uniform and independent
of the entire word, since adding $2^n v$ to the input translates
the terminal state by $3^s v$. Write
$$
 A_{n,k}(u)_s=\mathbb E\,\mathbf1_{Q_n=s} e(uY_n/N),\qquad
 I_s(u)=\mathbf1_{\{3^s\mid u_*,\quad |u_*|\le 3^s2^k\}},
$$
where $u_*$ is the signed representative in $[-N/2,N/2)$.
In particular $I_s(0)=1$. We will show the stronger formula
$$
 \boxed{\displaystyle
       \sum_s|A_{n,k}(u)_s-p_n(s)I_s(u)|
                      \ll_\epsilon n^{-1/4+\epsilon}.}             \tag{4}
$$

For fixed u the supremum over g of the absolute correlation in
(3) equals $\sum_s |A_{n,k}(u)_s|$. Indeed after conditioning on
the word the U test is paired with the character at
$3^{-s}u\bmod 2^k$, and for each s one can take its conjugate
times an arbitrary unit scalar. If $u\ne0$ the counts with
$I_s(u)=1$ form an interval of integers of diameter at most
$k/\gamma$. An interval of $\lfloor k/\gamma\rfloor+1$ integers
centered as closely as possible at $n/2$ is attained on
$0\le s\le n$ by $u_*=3^j$ where j is the upper endpoint,
provided $3^j<N/2$. This holds for all sufficiently large n
uniformly in k since $j\le n/2+k/(2\gamma)+1$.
If the interval is longer than the whole count range the same
choice covers every count. Unimodality and the ordinary binomial
normal approximation with uniform $O(n^{-1/2})$ error give (3).

For the rounded model, at each s the corresponding coefficient
in place of $A_{n,k}(u)_s$ is
$$
          p_n(s)2^{-n}\sum_{0\le i<2^n}e(3^{-s}u i/N).
$$
This follows by writing $3^s X=i+2^n U$. Let $v_s$ be the
signed lift of $3^{-s}u\bmod N$. For $|v_s|\le2^k n^{-2}$ the
average differs from one by $O(n^{-2})$, and for
$|v_s|>2^k n^2$ it is $O(n^{-2})$ by a geometric sum.
On the central counts
$$
                    W=\{s:|s-n/2|\le\sqrt n\log n\},
$$
$|v_s|\le2^k n^2$ implies $3^s v_s=u_*$ as ordinary integers,
since $3^s2^k n^2<N/2$. The intermediate band therefore contains
only $O(\log n)$ such counts if $u\ne0$. Conversely $I_s(u)=1$
forces $v_s=u_*/3^s$ for central counts. Thus the rounded
coefficients obey (4) as well, by the maximum binomial atom
and the tail bound. On taking the difference, (4) implies (1).
For the Haar version first use a sufficiently large common
finite grid, then approximate g by its conditional expectations
on finite grids. The common marginal gives the required first
norm approximation simultaneously for the two maps.

## 2. A short interval containing all potentially large contributions

It suffices to prove (4) for odd u. To see this, a nonzero
frequency divisible by $2^v$ with $v\le k$ and odd quotient
reduces to the case $k-v$, and the indicator is unchanged.
For $v>k$ let $d=n+k-v<n$. The vector is the convolution in s
of $A_{d,0}(u/2^v)$ with $p_{n-d}$, using just the first d
parities. If $d\ge n/2$, (4) at $k=0$ for the odd character
then gives the sum-norm bound, since at most one count has
indicator one. If $d<n/2$, represent the vector by
$$
        \mathbb E_{X\bmod2^d} p_{n-d,s-Q_d(X)}
                           e((u/2^v)X/2^d).
$$
Pair X with $X+2^{d-1}$. The characters are opposite and the
counts differ by one, so the sum norm is $O((n-d)^{-1/2})$
by binomial variation. In both cases $I_s(u)=0$ on W since
$|u_*|\ge2^v$ and $u_*/3^s$ would be divisible by $2^v$.
For zero frequency the result is exact.

Now fix odd u. Put $t=\lfloor n/2\rfloor$, $m=n-t$.
Write the first m chronological bits as the initial block, the
last t as the final block. Their counts are $l,q$ with $s=l+q$.
For the integer numerator $C_t$ of the final block put
$$
       D_q(s)=\mathbb E\,\mathbf1_{Q_t=q}
                      e(-3^{-s}u C_t/2^{t+k}).
$$
The binary intercept splits as
$Y_n=Y_m-2^m3^{-s} C_t$. Independence and the triangle inequality
give
$$
                 |A_{n,k}(u)_s|\le
                          \sum_q p_{m,s-q}|D_q(s)|.               \tag{5}
$$
The frequency in $D_q(s)$ depends on s, **not** on the separate
value of q.

Here is the spacing argument. Set $S=\max W$, $B=2^{t+k}$
and let V be any representative of $3^{-S}u$ modulo B.
Choose a large fixed moment order H and a fixed g with $3^g>4H$.
Use the classes of s in W modulo g. Consider all expressions
$$
       P=\sum_s a_s3^{S-s}\ne0,\qquad
       VP\equiv z\pmod B,\qquad |z|\le2^k,                         \tag{6}
$$
in one class at a time, where the integer coefficients have
total positive and total negative mass each at most H. The two
masses need not be equal. Any nonzero coefficient list gives
a nonzero P by the largest term, and
$|P|\le 2H3^{2\sqrt n\log n+2}=\exp(o(t))$.
Hence $z\ne0$, since V is odd. For all such expressions,
**even in different classes**, the rational $z/P$ must be
the same. Indeed $zP'-z'P$ is divisible by B and has smaller
absolute value. Moreover $v_2(P)=v_2(z)$ since $v_2(P)<t+k$.

Remove from W the largest supported index of every expression
(6), calling the removed set E. If there are no such expressions,
E is empty. On $W\setminus E$, all frequencies
$3^{-s}u/B$ in one class have distinct multiset sums of H terms
at circular spacing greater than $2^{-t}$. Here inverses are
taken modulo B. This follows by subtracting any two different
sums. Therefore, for any fixed $\epsilon>0$, taking H large
enough,
$$
         \sum_q\left(\sum_{s\in W\setminus E}|D_q(s)|^2\right)^{1/2}
                                            \ll_\epsilon n^\epsilon .
                                                                    \tag{7}
$$
We include the details of this transfer. In each class, on any
interval of $2^t$ consecutive integers, the normalized $2H$-th
moment of a sum of these characters with coefficient square sum
one is $O_H(1+t)$. Expand its H-th power, grouping multisets.
The grouped square sum is at most $H!$. By the geometric sum
bound and spacing, the matrix of pairings of these grouped
frequencies has absolute row sums $O(1+t)$. For fixed q, the
unnormalized law of $C_t$ at count q has mass at most $2^{-t}$
at each integer by the parity bijection. Restricting to
$0\le C_t\le n^{20}2^t$ and applying Hölder gives a dual bound
$O_H(p_t(q)^{1-1/(2H)}(n^{20}(1+t))^{1/(2H)})$ for this q.
The tail costs $O(\sqrt n\,n^{-10})$ summed over q, since
$\mathbb E\sqrt{C_t/2^t}\ll1$ by subadditivity and
$(1+\sqrt3)/(2\sqrt2)<1$. Summing over q and over the fixed
number of classes proves (7).

Using (5), (7) and $\|p_m\|_2\ll n^{-1/4}$ gives
$$
              \sum_{s\in W\setminus E}|A_{n,k}(u)_s|
                               \ll_\epsilon n^{-1/4+\epsilon}.      \tag{8}
$$
Every central s with $I_s(u)=1$ belongs to E by taking the
single term $P=3^{S-s}$ in (6).

## 3. What survives inside E

Suppose E is nonempty. Write the common reduced rational of (6)
as
$$
               z/P=3^{j-S}c/d,\qquad
     (cd,6)=1,\quad(c,d)=1,\quad c\ne0,\quad d>0.                  \tag{9}
$$
Such a representation exists by equality of the binary valuations.
For each $s\in E$ use one expression having largest supported
index s. The valuation $v_3(P)$ lies between $S-s$ and
$S-s+C_H$, since the last coefficient has magnitude at most H
and the other powers of three differ in exponent by at least g.
Consequently
$$
       j-s\ge-C_H,\qquad |c|3^{j-s}\le 2^k .                       \tag{10}
$$
Indeed $v_3(z)=j-S+v_3(P)$ is nonnegative. After removing the
powers of three, the numerator of $z/P$ in lowest terms has
absolute value at most $|z|3^{-v_3(z)}$. This gives the second
inequality. In particular $j\ge0$ for large n, and d is bounded
by $|P|=\exp(O_H(\sqrt n\log n))$ for any witness.

Use one witness to set $w=v_2(P)=O_H(\sqrt n\log n)$.
Dividing the congruence in (6) by $2^w$ and using (9) yields
$$
                  du\equiv 3^j c\pmod{2^{t+k-w}}.                   \tag{11}
$$
We can drop the $O_H(1)$ counts $s\in E$ above j and also
$O(\log n)$ counts where $2^k n^{-4}<|c|3^{j-s}\le2^k$.
This costs $O_H(n^{-1/2}\log n)$ in (4) by the maximum atom.
For any remaining $s\in E$ write
$$
        d\, [3^{-s}u]_N=3^{j-s}c+2^{t+k-w}h_s,\qquad b=m+w.
$$
By (11) this defines an integer $h_s$. In the character of $Y_n$
we can discard the real phase $-3^{j-s}cC/(dN)$ at cost
$O(n^{-2})$ in total over the remaining counts. Use the uniform
half moment of $C/2^n$ and $|3^{j-s}c|\le2^k n^{-4}$. The residual
character is
$$
                            e(-h_s C/(d2^b)).                      \tag{12}
$$

**If $d>1$**, we have $(h_s,d)=1$. Uniformly in such $h_s$ the
count-s amplitude of (12) is smaller than any inverse power of n.
Here is a direct proof. Pair the bits of the numerator starting
with its outermost letters. If $S_i$ counts the ones in the
preceding i pairs, a mixed pair changes its phase up to sign by
$$
                    3^{S_i}2^{n-2i-2-b}h_s/d .
$$
For $0\le i\le\lfloor n/10\rfloor$ the power of two is
nonnegative and the reduced denominator is exactly d. Let $r_i$
be the centered residue of this phase, so $|r_i|\ge1/d$.
Call a site hot if $|r_i|\ge1/32$. For consecutive cold sites,
$4r_{i+1}=3^{l_i}r_i$ exactly where $l_i$ is the next pair count,
because the two sides agree modulo one and $13/32<1$.
On all intervals of $\lceil n^{.7}\rceil$ successive edges in
this range the sum of the pair counts is at most 1.1 times the
length except on an event of probability $O(n e^{-c'n^{.7}})$
by binomial tails. On such an interval containing only cold sites
the phase would shrink by a factor at least
$(4/3^{1.1})^{\lceil n^{.7}\rceil}>d$, impossible. Thus there are
$\gg n^{.3}$ hot sites. Conditional on all pair counts, ordering
the mixed pairs independently gives an absolute bound by the
product of $|\cos(\pi r_i)|$ on the mixed pairs. Dropping the
count constraint after this bound is allowed for each fixed
$h_s$. At each hot site the conditional mean of the next factor
is at most $(1+\cos(\pi/32))/2$. Multiplying each hot factor by
the reciprocal of this number still leaves the expected product
at most one by iteration. This proves the stated saving even
after summing over s.

There is no main term in this case. If any central $I_s(u)$
were one, the singleton witness used after (8) would give
$z/P=u_*/3^S$, forcing $d=1$.

**If $d=1$**, put $a=(u-3^j c)/2^{t+k-w}$.
Then $3^s h_s\equiv a\bmod2^b$. As $C\equiv-3^s X\bmod 2^n$,
(12) is exactly $e(aX/2^b)$ within this count. If $2^b\nmid a$,
its total absolute count amplitude is $O(n^{-1/2})$ by the
top-bit pairing of §2, since $n-b=t-w\gg n$. Again there is
no central main term. A singleton witness with $I_s(u)=1$
would imply $3^j c=u_*$.

In the remaining case $u\equiv3^j c\bmod N$ and the residual
phase is identically one. For every retained $s\in E$, (10)
gives $|3^j c|\le3^s2^k<N/2$, so in fact $u_*=3^j c$ and
$I_s(u)=1$. The resulting main term is exactly $p_n(s)$.

Together with (8) and the negligible binomial tail off W, this
proves (4), hence (1)–(3).

## 4. Limits of the comparison

The estimate concerns the largest Fourier coefficient of the
error, with the test chosen separately at every frequency.
For an arbitrary fixed integer input the Fourier inversion
has $2^{n+k}$ such terms. No absolute sum estimate is proved
here. In particular the random binomial variable in the model
cannot be substituted on a prescribed individual orbit.

The count resolution and the short block in
[THREE_STARTS](THREE_STARTS.md) motivated (5). The method of
isolating the largest index in an exceptional moment uses the
common rational in (6). For a related spacing argument with the
opposite orientation of the word see [ALL_COUNTS](ALL_COUNTS.md).
The top-bit count identity is checked in [AffineSplit.lean](AffineSplit.lean).
All asymptotic estimates here are written proofs.
