# Fourier cancellation for the untransformed correction product

**PROPOSED written theorem, source-qualified.** The linear phase
excluded by [CURVE](CURVE.md) requires a different proof. We combine
trit cancellation and counted merger on the *same* inputs. The
two savings multiply. Using the smaller of the two separately would
lose a factor in the final rate.

Work on **all positive integers** with the shortcut map
$T(2v)=v,\ T(2v+1)=3v+2$. Let $Q_j$ count odd departures in j
steps. Let V be any set with
$$
                 |V\cap[1,Y]|\le C Y^{1-\eta},\quad 0<\eta\le1 .
$$
For starts hitting V use the segment to first hit a, with the label
$\lambda=(a,j,Q_j)$ where j is the hitting time. For escaping starts
missing V use the whole path, with a separate label for the component
on which they escape. Omit all other starts. Use the product
$$
          P(x)=\prod_{n\ \text{odd departure on the segment}}
                                                \frac{3n}{3n+1} .
$$
Write $L(x)$ for the label. The products lie in $[p_0,1]$ for some
absolute $p_0>0$ by simple-path reciprocal summability as in
[CLOCK §3](CLOCK.md). All included labels use one common frequency.
Then for $t=|\tau|\ge2$ and $Y\ge t$,
$$
   \boxed{\quad
    \frac1Y\sum_\lambda
        \left|\sum_{\substack{Y\le x<2Y\\L(x)=\lambda}}
                                  e^{i\tau P(x)}\right|
                        \ll_{C,\eta} (\log t)^{-1/2} .\quad}          \tag{1}
$$
The estimate applies as well to $1-P$. It uses both clocks but
does not retain arbitrary additional gap statistics. In particular,
it gives the indicated Fourier decay for the limiting first-hit
law at any fixed target, if expressed as an unnormalized ordinary
measure on relative **additive** corrections. For a fixed target
this is a linear transform of the real inverse intercept.
Choosing V empty gives the sum of absolute Fourier amplitudes on
all escaping components. In neither case is a limiting law needed
to state (1).

The non-elementary inputs to the proof are as follows.

* Use [MARKED §4](MARKED.md) with its trit input from Tao.
* Use [the counted merger estimate for shifts](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)
  with its proof by the level walk. On a uniform full binary
  period of length $2^b$, the fraction on which starts n and
  $n+d$ have different pairs $(T^b,Q_b)$ is at most
  $O(\sqrt{(1+\log(1+d))/b})$ for $d\ge1$. The needed event
  is failure of absorption **including the level** in that proof.
  Absorption means equality of states and slopes. This is stronger
  than equality of states alone on a particular lift.

We first prove a common estimate for intervals at height W.

## 1. What a counted meeting preserves

On any first k steps avoiding V at the departing vertices, inclusion
is decided by the endpoint. The label follows from its label and
the two prefix clocks, by adding clocks for a finite hit and keeping
a component label unchanged on escape. Define
$$
                         a(x)=P(x)/x
$$
on included starts. At every such prefix,
$$
                   a(x)=3^{Q_k(x)}2^{-k}a(T^k x).                   \tag{2}
$$
In particular the same counted endpoint gives the same coefficient.
For a fixed positive h and counted merger by date b we therefore have
$$
                      P(x+h)=P(x)+h\,a(x)
$$
whenever included, with both labels equal, provided neither arm has
met V earlier. This linear change is exact.

Let $W\ge t$ and $N=\lfloor(\eta/10)\log_2 W\rfloor$. In the sequel
we may charge inputs around $[W,2W)$ whose first N departures include
a member of V. The number charged is $O(W^{1-\eta/2})$, since
all those states are $O(W2^N)$ and a state has at most $2^i$
preimages at time i. This includes the same charge for $x+h$ when
$h\le W$.

For a scalar $w$ defined on $[p_0/(4W),2/W]$ with $|w|\le1$, put
$$
        F_w(x)=w(a(x))e^{i\tau P(x)}\mathbf e_{L(x)}
$$
and use zero when omitted. These are counting $\ell^1$ vectors.
Write $D=W/t$ and $d=1+\log D$. We claim
$$
\begin{split}
 W^{-1}\left\|\sum_{W\le x<2W} F_w(x)\right\|
     &\ll \sqrt{d/\log W}+W^{-c}+t^{-1},\\
 W^{-1}\left\|\sum_{W\le x<2W} \psi(x) F_w(x)\right\|
     &\ll_A d^{-A}\sqrt{d/\log W}+W^{-c}+t^{-1},                 \tag{3}
\end{split}
$$
where $\psi$ is any mean-zero function modulo three of modulus at
most one, and $c>0$ depends only on $\eta$. The second bound will
also be used for $D$ very large, when the rounding term $t^{-1}$
needs separate treatment.

## 2. A shifted difference with a bounded multiplier

In the first bound take $h=\lceil D\rceil$. In the second, for D
larger than a fixed constant, put
$$
       \kappa=\eta/100,\qquad
       k=\lfloor\kappa\log_2 D\rfloor,\qquad K=2^k,
$$
and choose h in $[D,2D]$ divisible by $3\cdot2^k$. We may assume
t sufficiently large. In the remaining bounded range of D in
the second bound, take $h=3\lceil D/3\rceil\in[D,4D]$.
Then for every included starting point of the octave,
$$
                 p_0/2\le |\tau h a(x)|\le 4 .
$$
Set
$$
                    B(x)=\frac{F_w(x)}{1-e^{i\tau h a(x)}}
$$
on included inputs, zero on omitted inputs. The same formula for
$x+h$ is bounded uniformly, using the lower bound $p_0/3$ there.
Write $\psi=1$ for the first bound. Translating a sum of B by h
preserves the weight and costs $O(h)$ at the ends, so
$$
 \sum_{[W,2W)}\psi(x)F_w(x)
    =\sum_{[W,2W)}\psi(x)
      \big(B(x+h)-e^{i\tau h a(x)} B(x)\big)+O(h).                 \tag{4}
$$
The second term of the difference is defined as zero for omitted x.
By (2) the difference vanishes on a counted meeting by time N,
apart from the V exception. Over the original interval the failure
fraction is $O(\sqrt{d/N}+2^N/W)$ by complete periods. This proves
the first bound and the bounded-D case of the second.

## 3. Using the remaining binary digits

Take the second bound of (3) with D sufficiently large. Partition
the octave into whole aligned blocks $[Ku,K(u+1))$, losing
$O(K/W)$ after normalization. For $0\le r<K$ in a block group r by
$$
                          (Q_k(r),T^k r),
$$
using $T0=0$. Each group E has a common value q of the odd count.
Writing $b=T^k r$, the two outputs at date k for $x=Ku+r$ are
$$
            y=b+3^q u,\qquad y'=y+3^q h/2^k .                   \tag{5}
$$
Both counts are q. These identities follow because changing a
start by a multiple of $2^k$ preserves all k parities. Put
$d_q=3^q h/2^k$, a positive integer with $\log(1+d_q)\ll d$.

On any one aligned block,
$$
      K^{-1}\sum_E \left|\sum_{r\in E}\psi(Ku+r)\right|
                                               \ll_A d^{-A}.       \tag{6}
$$
Indeed the groups coincide with the classes of the exact pair at
date k. Split off the initial number e of halvings. Values
$e>k/2$ cost $O(2^{-k/2})$. In each remaining slice the odd parts
are a consecutive odd interval of length $H\asymp K2^{-e}$ in
odd indices, with a centered trit weight. Take
$q_0=\lfloor(\log_2 H)/64\rfloor$ complete gaps. Totals over
$4q_0$ cost $O(e^{-c' k})$ by the usual period and geometric
estimate. Otherwise $e+4q_0\le k$ and the pair at k is a function
of the two early clocks and the odd output. Apply MARKED §4 in
each slice and sum using the relative lengths. This proves (6),
uniformly in u.

To apply (6) to (4), subdivide the block quotients u by their
residue modulo three, then along each such progression split them
into consecutive batches of size
$$
                           2^{N-k}.
$$
Incomplete batches cost $O(K2^{N-k}/W)$ after normalization, a
negative power of W. The grouping, and every signed group sum in
(6), are now fixed throughout a batch. For a fixed E, (5) shows
that as u runs through the batch the y on the first arm advances
by $3^{q+1}$, which is odd. Thus y traverses a full binary
period of length $2^{N-k}$. Among these u the count of failures
to merge from y and $y+d_q$ with equal counts at the remaining
date $N-k$ is
$$
                   O(2^{N-k}\sqrt{d/N}).                           \tag{7}
$$
Here $k\le N/2$ for large W. This bound holds for **each E**,
and the event for a given u is identical on the whole group.

On a successful group at u the difference in (4) vanishes apart
from the charged exceptions. On a failing group, ignoring V
exceptions, each of $a(x),L(x)$, inclusion, and the corresponding
data at $x+h$ is separately constant over r by (2) and (5).
Consequently the difference is a sum of at most two fixed vectors
times phases of the form $e^{i\tau a r}$ with $a\ll1/W$.
On the whole group replace each such phase by one at cost
$O(K/D)$ per term. If there are exceptional inputs use the
common data from a nonexceptional one and pay bounded cost on the
exceptions. If all inputs are exceptional charge them all.

For the first term after replacement use a constant times
$|\sum_{r\in E}\psi(Ku+r)|$ on the failure event. For the error
use a constant times $|E|K/D$ on the same event. Sum over u
**for each E**, applying (7), and only then use (6). This gives
$$
                   O_A\left(\sqrt{d/N}\,(d^{-A}+K/D)\right)
$$
after normalization, apart from the previously charged errors.
Since $K/D\le D^{\kappa-1}$, this proves (3).

For $D\ge t$ we will use instead the simpler bound
$$
      W^{-1}\left\|\sum_{[W,2W)}\psi(x) F_w(x)\right\|
                              \ll_A d^{-A}+W^{-c}.                \tag{8}
$$
Use the same aligned groups directly on the original sum,
without any shift. Formula (6) and the same phase replacement
cost $O_A(d^{-A}+K/D)$ apart from the exceptional fraction
and incomplete blocks. Thus (8) has no $t^{-1}$ rounding cost.
In fact (8) holds for all $D\ge1$.

## 4. The size walk

Write $B_0(Y)$ for the left side of (1) and use $Y>4t$.
Transport the even inputs exactly to $Y/2$. The odd inputs
correspond, up to bounded endpoints, to $y=Tx$ in
$[W,2W)$ with $W=3Y/2$ and $y=2\bmod3$. The label is updated
by the common addition of one to both clocks for finite hits,
and is preserved for the infinite labels. Outside V,
$$
                 P(x)=P(y)-a(y)/2 .
$$
Replace the phase by $e^{i\tau P(y)}$, and remove the class
restriction with factor $1/3$. The phase replacement on the
class uses the extra multiplier $e^{-i\tau a(y)/2}-1$ of
size $O(t/W)$. Apply both estimates of (3) to this multiplier
after scaling to unit size, splitting the class into its mean
and centered part. For the centered error in removing the class
use the second estimate of (3) with $w=1$.

Explicitly, putting $s=\log(Y/t)$, we obtain
$$
           B_0(Y)\le \tfrac12 B_0(Y/2)+\tfrac12 B_0(3Y/2)+E(Y).
$$
For $Y\le t^2$ the errors just listed and those from V,
endpoints and incomplete blocks give
$$
 E(Y)\ll (1+s)^{-2}(\log t)^{-1/2}+Y^{-c}+t^{-1}.
$$
Here $t/W\ll e^{-s}$. For $Y>t^2$ bound the entire phase change
by its supremum and use (8) for the centered trit error, giving
$E(Y)\ll (1+s)^{-3}+Y^{-c}$. These upper bounds are summable
on unit strips of log height with total $O((\log t)^{-1/2})$.

Run the fair log-size walk with increments $-\log 2,\log(3/2)$,
stopping at or below $\log(4t)$. Its mean is negative and the
expected occupation of every unit strip is bounded as in
[PHASE §4](PHASE.md). At the stop the height is in $[2t,4t]$.
The first bound of (3) with $w=1$ gives (1) there and throughout
$[t,4t]$. Truncate the iteration, use bounded convergence and
sum the errors to obtain (1) for all remaining heights.

The factor in (7) is also the familiar scale for failure of
counted merger at a fixed shift. No matching lower bound on
the Fourier amplitude is asserted. The result is compatible
with a positive singular law and does not decide convergence.

## 5. Arithmetic verification

[Linear.lean](Linear.lean) proves the counted lift, its stability
under a common shift, and the fresh binary period after preserving
the trit. In particular theorem fresh proves injectivity up to
$2^b$ quotients at modulus $2^b$. Build Gaps.lean and its
dependencies first, then use `lean -DwarningAsError=true Linear.lean`.
The two inputs to (1) and the analytic argument are written mathematics.

[check_linear.py](check_linear.py) checks the signed factorization
against direct full pairs on 178,176 starts, including a short
deadline with no mergers. The checks distinguish failure from
meeting on a particular lift without an equal grade.
