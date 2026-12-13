# Fourier compression on arbitrary intervals, including the critical date

**PROPOSED written theorem.** Let $N=2^L$ and take **any** N
consecutive positive integers, indexed by $x=A+u$, $0\le u<N$.
Use $Q_n(x)$ odd departures of the shortcut map
$T(2v)=v,\ T(2v+1)=3v+2$. Take the Fourier transform on u modulo
N, normalized by $1/N$. Write
$$
 \gamma=\log_2 3,\qquad \mu=1-\gamma/2,\qquad
 B=40\sqrt L\log_2 L,\qquad J_*=\lfloor(L-B)/\mu\rfloor .
$$
All statements are for sufficiently large L. Fix $\epsilon>0$.
Consider the vector
$$
             f(u)=g(Q_n(x),T^n x),\qquad |g|=1 .
$$
We allow either of the following.

* At **any** date $n\ge0$ take $g(q,y)=b_q(-1)^y$, with
  arbitrary unit phases $b_q$.
* At **any** date $n\ge J_*$ take any g whatsoever of unit
  modulus on the pairs of integers. In particular this covers
  the critical date in [UNWEIGHTED](../local/UNWEIGHTED.md),
  and all later dates with no upper bound.

We claim
$$
 \boxed{\displaystyle
     \mathsf H\big((|\widehat f(h)|^2)_{h\bmod N}\big)
                             \ll_\epsilon L^{1/2+\epsilon}.}       \tag{1}
$$
Here $\mathsf H$ is Shannon entropy in bits. More precisely,
there is a common list $\mathcal L_{L,\delta}$ of size
$2^{O_\epsilon(\delta^{-1} L^{1/2+\epsilon})}$, depending on
neither A, n nor g, such that for every allowed test
$$
 \boxed{\displaystyle
       \sum_{h\notin\mathcal L_{L,\delta}}|\widehat f(h)|^2
                      \le\delta\qquad(0<\delta\le1).}             \tag{2}
$$
The tail estimate also holds for $|g|\le1$ in the second case,
by convexity, and for $|b_q|\le1$ in the first. The exponent
$1/2$ in (1) cannot be decreased uniformly over the first class,
by [ENTROPY (1)](ENTROPY.md) at $n=L-1$.

This uses [TAO (1)](../harmonic/TAO.md) and the translated-pair
survival estimate of [FUSION (2)](../probe/FUSION.md), with
their named dependencies. The point of retaining ternary
residues is to transport Fourier probabilities *through*
the sparse image of the odd branch without a constant loss
at every step. At the critical date the zero-frequency
coefficient itself is the quantity sought in the one-bit
test. We leave that coefficient open.

## 1. Approximate weights on the intermediate integers

Take $0<\epsilon<1/4$, $K=\lceil L^\epsilon\rceil$,
$J=\min(n,J_*)$. Call a bound negligible if it is
$O_{a,\epsilon}(L^{-a})$ for every $a>0$, uniformly over
the other parameters. For $0\le j\le J$, use indices
$$
          0\le q\le j,\qquad |q-j/2|\le\sqrt L\log_2 L
$$
called retained grades. Write
$$
        I_{j,q}=3^q2^{-j}[A,A+N),\qquad
        W_{j,q}=|I_{j,q}|=2^{L-j}3^q .
$$
The binary log of W at retained grades is
$L-\mu j+O(\sqrt L\log L)$ and is at least
$(L-\mu j)/2\ge B/2$.

Let $P_j(q,y)$ denote the probability of $(Q_j(x),T^jx)=(q,y)$
for x uniform in the original interval. There are nonnegative
functions $D_{j,q}$ of period $3^K$, with mean $\pi_j(q)$
on a period, $\pi_j(q)=2^{-j}\binom jq$, such that
$$
  P_j^*(q,y)=W_{j,q}^{-1}\,\mathbf1_{I_{j,q}}(y)D_{j,q}(y)
       \quad\text{on retained grades, zero elsewhere},
             \qquad \|P_j-P_j^*\|_1\ \text{negligible}.          \tag{3}
$$
All sums in y here use counting measure. In particular
$\|D_{j,q}\|_\infty\le3^K$. At date zero use $D_{0,0}=1$.

To see (3) set $l=\min(j,K)$ and $i=j-l$. For the first i
steps evolve the initial interval by either dilation $1/2$
or $3/2$ with weights $1/2$ each, adding the grade accordingly.
For the remaining l steps use the actual map. More precisely,
we may replace the law at the final date j by the mixture
with weights $\pi_i(r)$ obtained by starting the last l steps
with mass $1/W_{i,r}$ per integer in $I_{i,r}$, using initial
grade r. Drop unretained grades r in this prescription.

Here are the error details. Test the exact law at date j by
any function bounded by one of the two final coordinates
taken together. In the synthetic expansion through date i,
stop on first leaving the retained grades. This costs negligibly
by the fair binomial tail and a union bound. All widths at
continuing nodes and their two children are at least $2^{B/2-2}$.
In one expansion step the even image is exact. The odd image
lies in the class $2\bmod3$ on the dilated interval shifted
by $1/2$. Dropping this shift costs $O(1/W)$ for the current
width W. To remove the class with its correct weight apply
TAO (1) on subintervals of length $2^K$, ignoring a final
incomplete piece at negligible cost. The time still to run
is at least K whenever such a step is taken. TAO permits the
remaining grade to be recorded with the terminal state. The
sum of the errors through $i=O(L)$ steps is negligible.
One may restore paths that left the retained grades and
returned, by the same fair tail, since the synthetic terminal
intervals used at retained grades have total mass $1+o(1)$
individually. This proves the replacement, including $i=0$.

In the last l steps a chronological word w of grade d maps
its binary class by $z\mapsto 3^d2^{-l}z+\beta_w$ onto one
class modulo $3^d$, say $y\equiv c_w\bmod 3^d$. The class
is exact since an input increment $2^l$ gives increment $3^d$.
Also $0\le\beta_w\le 2^{O(K)}$. Discarding this translation
of the final real interval costs negligibly even on summing
over the $2^l$ words. Thus we can use
$$
      D_{j,q}(y)=
        \sum_{w:\,|w|=l}
         \pi_i(q-d(w))\,3^{d(w)}2^{-l}
                     \mathbf1_{y\equiv c_w\bmod3^{d(w)}}.         \tag{4}
$$
Missing binomial grades are zero. The mean is $\pi_j(q)$
by convolution. Adding terms with unretained initial grades
at retained final grades costs negligibly by periodic averaging
and the binomial tail. So does discarding final grades outside
the retained range, by total mass or the same calculation on
the children of retained initial grades. This proves (3).

## 2. An operator on padded cyclic groups

We will use an isometry on each branch after normalizing by
the total weight of the incoming branches. Embed the retained
channel $(j,q)$ in a cyclic group of size
$$
             M_{j,q}=2^{8L-j}3^{q+K+2}.
$$
Here $J<5L$, the padding ratio $M_{j,q}/W_{j,q}$ is common
and very large, and $I_{j,q}$ injects into the circle.
A value in that interval always uses its ordinary integer
representative, regardless of wrapping. With counting
$\ell^2$ norms on the direct sum of channels define
$$
 U_j(q,y)=\sqrt{P_j^*(q,y)}
             \ g\big(q+Q_{n-j}(y),T^{n-j}y\big)                 \tag{5}
$$
on these intervals, zero elsewhere. Its squared norm differs
negligibly from one.

On the *whole* padded group put $r_j(q,y)=D_{j,q}(y)/W_{j,q}$.
Map each source coordinate to the next by
$$
        (q,y)\longmapsto(q+b,z),\qquad
                 b=y\bmod2,\quad z=(3^b y+b)/2 .
$$
Drop the edge if the target grade is unretained. The map on
residue classes is well-defined, since the target group size
is $3^b M_{j,q}/2$. An incoming even branch has one predecessor
$2z$, an incoming odd branch has one predecessor $(2z-1)/3$
exactly when $z\equiv2\bmod3$. Denote the sum of their
weights $r_j$ by $r'(q',z)$. For each q' this is periodic
modulo $3^{K+1}$ in z. Define the backward operator
$$
      (V_j v)(q,y)=
          \sqrt{\frac{r_j(q,y)}{r'(q+b,z)}}\,v(q+b,z),            \tag{6}
$$
using zero at a missing edge or zero denominator.
It is a contraction, since the sum of squared multipliers
at any one target is at most one.

We have
$$
                 \|U_j-V_j U_{j+1}\|_2\ \text{negligible}.         \tag{7}
$$
Indeed the push of $P_j^*$ by the ordinary step differs
negligibly in sum norm from $P_{j+1}^*$ by (3). The mass
travelling to unretained channels is therefore negligible.
For each retained target, the actual image of a source
interval has the dilated endpoints, with the possible shift
$1/2$ in the odd case. Thus on its target interval the
pushed weights are $r'$ except within distance one of an
endpoint, and the same exception covers images outside the
target interval. The total weights at these boundaries are
negligible by the supremum bound on D and the minimum W.
This also accounts for spurious sources just outside the
interval when using the whole-group operator. Explicitly
the squared norm sent to any such sources is at most the
mass of $P_{j+1}^*$ at those boundary points. Away from
them the two phase factors agree by composition of T and
the grades. Replace $\sqrt{P_{j+1}^*}$ by
$\sqrt{r'}$ on the target interval at negligible cost by
$(\sqrt a-\sqrt b)^2\le|a-b|$. Its image has the desired
source amplitudes by (6). This proves (7).

Use unitary Fourier transforms separately on every group,
with frequency t in turns, so $M_{j,q}t$ is an integer.
The matrix of $V_j$ between the two Fourier bases can
have a nonzero entry only if
$$
       q'=q+b,\quad b\in\{0,1\},\qquad
                  3^{K+1}(2t-3^b t')=0\bmod1 .                 \tag{8}
$$
Indeed a character $e(t'z)$ pulls back on its parity class
to a constant times $e(3^b t'y/2)$, multiplied by a
function of y of period $2\cdot3^{K+1}$, including the
parity condition and the ratio in (6). All these periods
divide the source group size. This gives (8) without a
loss for the number of possible trit classes.

## 3. Coupling the Fourier probabilities

Here is an elementary finite transport observation. Suppose
$x,y$ are unit vectors in two coordinate spaces and V is a
contraction with $\|x-Vy\|\le\eta$. Put an edge at every
nonzero entry of V. Then the coordinate probabilities
$|x_i|^2,|y_j|^2$ have a coupling using these edges except
with probability at most $2\eta+\eta^2$. Indeed for any
set S of rows,
$$
       \|x_S\|\le \|y_{\Gamma(S)}\|+\eta
$$
where $\Gamma$ denotes the neighboring columns. Square and
apply the finite max-flow min-cut theorem to the graph with
these two probability vectors as capacities at the two ends.
The unmatched masses can be coupled arbitrarily. The same
argument works if the matrix with all other entries removed
has operator norm at most $1+\eta$ and still maps y within
$\eta$ of x, with a loss $O(\eta)$ for small $\eta$.

Use the observation on normalized versions of (5) after
unitary Fourier transforms. The probabilities on each pair
$(q,t)$ can be coupled through all dates $0,\ldots,J$ so that
(8) holds at every step except on an event of negligible
probability. Indeed glue adjacent couplings by their common
marginals and apply (7) and a union bound.

We include a final change of grid to the **exact** N-point
Fourier transform at the initial input. Let $M=M_{0,0}$.
After translation of the input by A the time-zero vector
is $N^{-1/2} f(u)$ on $0\le u<N$, zero elsewhere in M.
Its padded Fourier probabilities do not change on translation.
They can be coupled to those of the N-point transform so
that
$$
                     \|h/N-t_0\|\le L^{40}/N                    \tag{9}
$$
except at cost $O(L^{-5})$ in probability.

For details take the operator restricting M coordinates
to the first N and multiplying there by a cutoff $\chi$.
Let $\chi$ equal one except in end strips of length
$\lceil NL^{-12}\rceil$, where it decreases linearly to
zero, and extend by zero. This contraction changes the
desired restriction on the given vector by $O(L^{-6})$ in
Euclidean norm, using $|f|=1$. Between Fourier bases its
entry at $h,t_0$ has magnitude at most
$$
   O\left(\sqrt{N/M}
         \min\left(1,\frac{L^{12}}{(N\|h/N-t_0\|)^2}\right)\right).
$$
Use two differences in the geometric sum, since the sum
of absolute second differences of $\chi$ is $O(L^{12}/N)$.
For the entries outside (9) the maximum row and column
sums of magnitudes are respectively
$O(\sqrt{M/N} L^{-28})$ and $O(\sqrt{N/M} L^{-28})$ by
summing inverse squares. The omitted operator norm is
$O(L^{-28})$ by the Schur test. This proves (9) by the
transport observation. Here and below $\|s\|$ for real s
is distance to the nearest integer.

## 4. Concentration near trit frequencies

For the coupled frequency on channel $(j,q_j)$ define
$$
        a_j=\operatorname{center}(3^{K+1}t_j)\in(-1/2,1/2],
        \qquad R_j=\min(L-\mu j,n-j).
$$
Uniformly in integer $s\ge1$ we have
$$
    \Pr\{|a_j|\ge 2^{-s}\}
        \ll \min\left(1,\sqrt{\frac{1+s+K}{1+R_j}}\right).       \tag{10}
$$
It suffices to prove this when $1+s+K$ is a small enough
fraction of $1+R_j$. Consider translations of the channel
input by $c=3^{K+1}d$, $1\le d\le2^{s+1}$. They preserve
the periodic weight D. The contribution of either boundary
of a real interval to the squared difference of amplitudes
is negligible, since $3^K c\ll 2^{(L-\mu j)/4}$ for the
chosen small fraction. In the interior, if the two trajectories
from y and $y+c$ have fused with equal grades by date
$m=\lfloor R_j/8\rfloor$, they give identical phases in (5).
This only needs $n-j\ge m$.

The event of no such fusion is determined by y modulo $2^m$.
Indeed the grades are so determined, and on equal grades
the difference of states is fixed by these residues and c.
Consequently its probability for the weights in (3) is
its Haar probability up to negligible error after summing
channels. On every full period $2^m3^K$ the grade weight
$D_{j,q}$ and the event are independent by coprimality,
and even the full mass of one such period divided by W
is negligible. By FUSION (2) as in [ENTROPY (3)](ENTROPY.md)
the Haar probability is
$O(\sqrt{(1+s+K)/(1+R_j)})$. Thus the squared difference
norm of (5) after this translation is at most a constant
times this bound. By Parseval this bounds the expectation
of $1-\cos(2\pi d a_j)$ up to a constant factor. Average
over d as in ENTROPY §1 to obtain (10).

## 5. Describing the last frequency

We need a description of $a_J$ with error at most
$1/W_{J,q_J}$, at cost $O(B)$ bits, outside a negligible
event. The integers J and $q_J$ themselves require only
$O(\log L)$ bits. If $J=J_*$ we have $\log_2 W_{J,q_J}=O(B)$
and the assertion is immediate. Otherwise $J=n$ and the
last amplitude on each interval is a periodic function
of period $P=2\cdot3^K$, times the indicator of the interval.
This uses the terminal sign and the weight in (5).

For clarity, let W denote the width on one such channel,
M its padded length, and write the periodic function as
$\sum_{r\bmod P} c_r e(ry/P)$. Its squared norm on the
interval is $(W+O(P))\sum |c_r|^2$ by summing full periods.
For a single mode of unit coefficient, the Fourier squared
mass at distance greater than $D/W$ from $r/P$ is
$O(W/D)$ for $D\ge1$. This follows from
$M^{-1/2}\min(W+1,1/(2\|t-r/P\|))$ as a bound on each
entry. Therefore by Cauchy–Schwarz the fraction of squared
mass outside the union of these arcs is $O(P/D)$.
Take $D=2^{10K}$. Off this negligible event $a_J$ is within
$3^{K+1}D/W$ modulo one of 0 or $1/2$. Encoding its centered
value to accuracy $1/W$ costs $O(K+1)$ bits, including a
choice between the two sides of the endpoint. This proves
the assertion in both cases.

## 6. A common code through the critical range

On the good coupling event (8) gives
$$
       2^l a_i-3^{q_{i+l}-q_i}a_{i+l}\in\mathbb Z
                                \qquad(0\le i<i+l\le J).         \tag{11}
$$
The grade difference belongs to $[0,l]$. Call the interval
good when the integer is zero. If both absolute values of
the endpoints are less than $2^{-2l-2}$ this is forced.
Hence the probability that the coupling works and the
interval is bad is
$$
                \ll\min\left(1,\sqrt{\frac{l+K}{1+J-i-l}}\right) .\tag{12}
$$
Use (10) and $R_j\ge\mu(J-j)$.

Starting at J and decoding backwards, use the dyadic
interval code of [ENTROPY §3](ENTROPY.md) in reverse
time. On a good interval give the grade difference in
$\lceil\log_2(l+1)\rceil$ bits and recover the earlier
endpoint by division in (11). On a bad singleton give
the grade difference and the bounded integer in (11).
On any other bad interval split in half, handling the
later part first. Each visited interval has a flag bit.
Using (12), the expected number of visited intervals of
length $l=2^a$ on the good coupling event is
$$
                 \ll 1+\sqrt{(1+K/l)J/l}.
$$
Indeed sum the bound at the possible disjoint parents
from the end, using $\sum_{r\le m}(1+r)^{-1/2}\ll\sqrt{1+m}$.
The case $J=0$ needs no intervals. Summing this estimate
times $O(1+a)$ over the lengths gives expected cost
$O(\sqrt{L(1+K)}+\log^2 L)$.

**Precision.** Store the bounded integers and grade
differences exactly. An error in the real number $a_J$
propagates to $a_0$ by the factor
$$
                    3^{q_J}2^{-J}=W_{J,q_J}/N,
$$
even through bad singletons. Thus the description in §5
gives $a_0$ to accuracy $1/N$. The lift from $a_0$ back
to $t_0$ modulo one takes $O(K+1)$ additional bits.
Using (9), only $O(1+L^{40})$ possible h remain, costing
$O(\log L)$ bits by ordering them around the circle.

Use a separate flag for failure of the couplings or of §5,
in which case just give h literally. This costs $O(L^{-4})$
in expectation beyond the flag. All descriptions are
prefix-free at fixed L and K, using fixed length fields
for J, terminal grade and the final index, and the indicated
recursive code. In particular they describe **h alone**
without knowing the shift A, the time n or the function g.
Their expected length is
$$
            O(B+\sqrt{L(1+K)}+\log^2 L)
                            \ll_\epsilon L^{1/2+\epsilon}.
$$
The coding inequality proves (1). Taking all descriptions
of length at most a sufficiently large multiple of
$L^{1/2+\epsilon}/\delta$ proves (2) by Markov's inequality.
The constants at fixed $\epsilon$ are not claimed effective.
