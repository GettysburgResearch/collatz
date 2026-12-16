# How many offsets have anomalously small count separation?

**PROPOSED, conditional on the two binary clock estimates in
[Two groups §1](TWOGROUP.md).** The exponents below are for
individual displacements in the binary Haar experiment. They use
the ordinary sizes of the integer offsets. No trit mixing
hypothesis or density of a Collatz component is used.

## 1. Two exact exponents

Use the shortcut map on binary integers. For Haar X let $p_t(X)$
count the odd departures through date t, and let
$$
  \Delta_t=p_t(X+D)-p_t(X),\quad
  K(D)=\lim_{t\to\infty}\mathbb E|\Delta_t|,\quad
  \sigma_D=\inf\{t:\Delta_t=0,\ T^t(X+D)=T^t(X)\}.
$$
Keep [Haar offset](../renewal/HAAROFFSET.md) notation
$$
  \alpha=\log_2 3,\qquad \lambda=1-\alpha/2,\qquad
  N=\frac{\log_2 H}\lambda,\qquad
       A(s)=\frac2\pi\arcsin\sqrt{(1-1/s)_+}\quad(s>0).
$$
Let H increase through the positive integers.
For every fixed $0<a<1$,
$$
 \boxed{\qquad
 \#\{1\le D\le H:K(D)\le a\sqrt{N/\pi}\}
                                  = H^{a^2+o(1)} .
       \qquad}                                                   \tag{1}
$$
For every fixed $s>0$ and $A(s)<v<1$,
$$
 \boxed{\qquad
 \#\{1\le D\le H:\Pr(\sigma_D\le sN)\ge v\}
                          =H^{s\cos^2(\pi v/2)+o(1)} .
       \qquad}                                                   \tag{2}
$$
For example a cap at half the natural separation scale retains
$H^{1/4+o(1)}$ offsets. The lower bounds in (1) and (2) are
already supplied by smaller displacements via
[Sharp (1)](../renewal/SHARP.md). **The upper bounds hold on
every subset, including the top octave.** We do not assert the
matching lower exponent on that octave.

The point is that every long interval of shared parities with
equal entering counts takes away a block of choices for D.
The intervals at different dates need not be independent.
Ordering them by the running maximum of the log contraction
makes their charges disjoint.

## 2. Counting the long intervals

Let $n=\lfloor N\rfloor$, $b=\lceil n^{1/10}\rceil$.
Call a step shared if its two parities are equal, mixed otherwise.
On $[0,n)$ take all maximal intervals of successive shared steps
whose entering gap is zero and whose lengths are at least b.
The count gap stays zero on such an interval. Include shared
steps after a merger. Let $L_n$ be the sum of the lengths.

Fix $0<u<1$. We claim that for all but $H^{u+o(1)}$ of the
integers $1\le D\le H$,
$$
                       \Pr(L_n\ge(1-u)n)=o(1)                  \tag{3}
$$
uniformly on the remaining set. We give a direct covering proof.

For an arm with given parity prefix, write
$T^j x=3^{p_j}2^{-j}x+B_j$. The intrinsic intercept $B_j$
is read in the ordinary real absolute value. Require
$B_j\le n^5$ throughout both arms up to n. The cost of failure
in probability is $O(n^{-3})$ uniformly for each D: on either
Haar input the fresh fair bit gives $\mathbb E B_j=j/4$ by
the affine recursion, so use Markov and a union bound. Here
$B_j$ on the second arm is intrinsic to that arm, with input
$X+D$, not an offset measured from X.

Fix the first arm and put
$$
       l_j=j-\alpha p_j(X),\qquad
       r_j=\left\lfloor\max_{0\le i\le j} l_i\right\rfloor .
$$
Outside a set of probability $o(1)$ we have simultaneously
$$
   |l_k-l_j-\lambda(k-j)|
        \le n^{-1/40}(k-j)\quad(0\le j<k\le n,\ k-j\ge b),
      \qquad |r_j-l_j|\le C\log n .                            \tag{4}
$$
The first follows by binomial tails and a union bound. For the
second, every interval of length at least $C'\log n$ has
positive increment except with vanishing probability, by the
positive drift. Shorter intervals have bounded increments per
step. In particular $r_n=\lambda n+o(n)$.
All errors here can be uniform over the first arms satisfying
these tests.

For a selected interval $[j,j+h)$ the endpoint difference at
entry is an integer, since the slopes on X are equal and the
difference is both dyadic rational and binary integral. The
common h-bit parity word forces divisibility by $2^h$ by the
parity bijection. Thus for some integer k,
$$
                  |2^{-l_j}D-2^h k|\le 2n^5 .                \tag{5}
$$
At scale $2^{r_{j+h}}$ in the ordinary D variable, consider any
dyadic parent interval of that length. The centers in (5) have
spacing $2^{l_j+h}$. Since $r_{j+h}\le r_j+h$ and (4) holds,
at most a polynomial in n of the thickened centers meet the
parent. Each allowed interval of radius $2n^5 2^{l_j}$ meets
only polynomially many dyadic children of length $2^{r_j}$.
In total the parent has at most $n^{C_1}$ possible children,
whereas without (5) it has $2^{r_{j+h}-r_j}$. The conclusion
also holds at zero entry date and when the difference vanishes.

The ranges $[r_j,r_{j+h})$ are disjoint by construction, and
their lengths sum to at least
$$
                 (\lambda-o(1))L_n-O((n/b)\log n)
                         \ge \lambda(1-u)n-o(n)
$$
on the event in (3). Start with a dyadic interval large enough
to cover $[1,H]$ and all the scales through $r_n$. Its log
length is $\lambda n+o(n)$. Descend through the scales in
reverse order of dates, using the child bound on the selected
ranges and ordinary binary subdivision elsewhere. At length
one, at most $2^{\lambda un+o(n)}$ integers remain. There are
at most $n/b$ intervals, hence at most
$(n+1)^{2n/b+2}=2^{o(n)}$ choices of the list of dates.
The same total bound holds after taking the union. The p values
in (5) were fixed by the first arm. Even allowing all possible
integer p values at these starting dates costs only another
$2^{o(n)}$ if one also records the corresponding r values.

In particular, taking the union over those p and r values too,
we have a deterministic exceptional set of size $H^{u+o(1)}$.
For D outside it the long-interval event requires failure of
one of the regularity tests, of probability $o(1)$ uniformly.
This proves (3). The argument also exhibits the exceptional
set by a union of thickened rational grids with disjoint
charged scales.

## 3. The embedded walk and the lost time

Let $M_t$ count mixed steps through date t, and let $L_t$ have
the definition of $L_n$ on $[0,t)$ with the **same** threshold b.
For every fixed $s>0$, uniformly in D, at $t=\lfloor sN\rfloor$,
$$
                        M_t=\tfrac12(t-L_t)+o_{\Pr}(n).         \tag{6}
$$
To check this, at a mixed step the sign of the change is a
fresh fair sign, and the decision to mix is predictable.
Use a stream of independent fair signs for these steps and an
independent stream for shared steps. Thus $\Delta_t=S_{M_t}$
for one simple symmetric walk S, with unused signs available
after the horizon. The number of visits of S through t to
$\{-1,0,1\}$ has expectation $O_s(\sqrt n)$ by the binomial
point bound. The number of physical dates at these three levels
is therefore at most $L_t+O_{\Pr}(b\sqrt n)$: at level zero
count all the long holds separately, and at nonzero levels all
shared runs have length $O_s(\log n)$ with high probability by
the uniform shared-run bound of Haar offset §3. The number of
long holds is itself $O_{\Pr}(\sqrt n)$.

Partition into blocks of length $\lfloor n^{1/5}\rfloor$ and a
remainder. The blocks touching those three levels contain only
$o_{\Pr}(n)$ dates **outside** the long holds: each of the
$O_{\Pr}(\sqrt n)$ visits in mixed time contributes at most b
short shared steps or one long hold, plus two boundary blocks.
In the other blocks the gap stays strictly above one in absolute
value. Conditional at block entry, the probability of such
avoidance together with mixed count differing from half the
block length by a fixed positive fraction is $o(1)$ uniformly
in the history. Indeed use the stopped mixed-clock estimate
[Two groups (3)](TWOGROUP.md) with initial bound $O_s(n)$.
Test a grid of mixed indices spaced by the block length over
$\log^2 n$, rounded down. The union of errors tends to zero
since the block length is a fixed power of n and the logarithm
of the initial bound is $O(\log n)$. The last incomplete grid
interval costs $o(n^{1/5})$ physical dates by the shared-run
bound. This is the argument in [Sharp §2](../renewal/SHARP.md)
on a shorter block. Markov's inequality for the total length
of bad blocks and then decreasing the fixed tolerance give (6).

## 4. Counting by capacity and merger time

Outside the exceptional set of (3), (6) gives
$M_n\ge (u-o_{\Pr}(1))N/2$. For any $0<u'<u$ take
$k=\lfloor u'N/2\rfloor$. The random index $M_n$ is a bounded
stopping time of S, on adjoining the independent shared stream
at time zero. Indeed whether at most k mixed signs will be used
by date n can be decided by simulating up to the need for sign
$k+1$. Optional sampling of the submartingale $|S|$ between k
and $\max(k,M_n)$ gives
$$
            K(D)\ \ge\ \mathbb E|S_{M_n}|
                    \ \ge\ \mathbb E|S_k|-o(\sqrt N)
                    \ =\ \sqrt{u'N/\pi}+o(\sqrt N).
$$
For the replacement on $M_n<k$ use Cauchy–Schwarz, the uniform
second moment bound n and its vanishing probability. This
shows that the upper exponent in (1) is at most u for every
$u>a^2$. For the lower exponent use all
$D\le\lfloor H^q\rfloor$ with fixed $0<q<a^2$ and Sharp (1)
at that smaller height, then increase q to $a^2$.

For the second assertion, if $\sigma_D\le sN$, the embedded
walk is zero at $M_{\lfloor sN\rfloor}$, and this index is at
least $M_n$. For $s<1$ this uses permanence of a merger,
so the two indices then coincide. By (6) the index is at most
$(s+o_{\Pr}(1))N/2$. Thus outside the exceptional set in (3)
the upper limiting merger probability is at most
$$
      \Pr\{\text{Brownian motion has a zero in }[u,s]\}
                    =\frac2\pi\arccos\sqrt{u/s}=A(s/u)
$$
when $0<u\le s$, and zero if $u>s$. For a direct walk
justification use the enlarged interval with endpoints
$(u-\eta)N/2,(s+\eta)N/2$, condition on the walk at the
first endpoint and use reflection and the binomial limit.
For Brownian motion the hitting probability after the first
endpoint is the mean of
$\operatorname{erfc}(|Z|\sqrt{(u-\eta)/(2(s-u+2\eta))})$
for a standard normal Z. Integrating by the uniform angle of
two independent normals gives the displayed expression as
$\eta\downarrow0$. No independence of the random mixed clock
and the walk is required.

The function $A(s/u)$ drops below v when
$u>s\cos^2(\pi v/2)$. This proves the upper exponent in (2).
For the reverse use all $D\le\lfloor H^q\rfloor$ at any
$0<q<s\cos^2(\pi v/2)$ and apply Sharp (1) at that height.
Continuity and the strict margin give the desired lower bound.
Taking q up to the threshold finishes the proof.

These are exponents of cardinalities, with no assertion that
every small-capacity offset is small in ordinary size. Large
powers of two illustrate why the two concepts must be kept
distinct. An exceptional sequence could still include a
prescribed family of ordinary launches.
