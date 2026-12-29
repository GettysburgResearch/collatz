# Arbitrarily short bottom windows or sustained drift

**Explore · PROPOSED, source-qualified.** In [Columns §4](Columns.md)
the strip has a fixed ratio. Here the ratio can exceed every
fixed power of the length of the binary numeral. The price is a
condition on the local drift. It needs **no rate** of approach
to the critical frequency. A failure of the digit law would
force both upward and downward drift in the same limiting parity
process. This uses [Endpoint §3][e] including its quantitative
counting input. We give the argument for a scale changing along
the path, for which the conclusion of Endpoint at a single
frequency would not suffice.

## 1. The alternative

Logs are binary except for $\ln$. Take ordinary consecutive odd
states $2^{g_i}x_{i+1}=3x_i+1$ with
$$
      M\le x_i\le M^{1+o(1)},\qquad 0\le i<N,\quad
      M\to\infty,\quad N\ge M^\eta
$$
for fixed $\eta>0$. Put $\gamma=\log 3$. Consider
$$
    \lim_{h\to\infty}\limsup_{M\to\infty}
       \frac1{Nh}\sum_{i<N-h}|\log x_{i+h}-\log x_i|=0.           \tag{1}
$$
All limits in M are along the given arrays. A liminf in h
equal to zero suffices. For fixed $0<\delta<1$ take **any**
interval of L consecutive binary positions inside
$[0,(1-\delta)\log M]$, with $L\to\infty$ at any speed.

**Theorem.** Under (1), each fixed word of b bits occurs with
frequency $2^{-b}+o(1)$ in this interval on all but $o(N)$
rows. Positions count from the right starting at zero. The
rows can be odd or one can use the entire intervening shortcut
trajectory, with the same conclusion separately. The interval
is common to the tested rows and can vary with the array.

Equivalently for purposes of the hypothesis, on every stationary
local limit of shortcut parity words, almost every two-sided
word should have limiting forward odd frequency $1/\gamma$.
In particular if the digit conclusion fails with positive
tolerance and positive proportions on a subsequence, **every**
local limit along that subsequence has positive probability
both of frequencies above and of frequencies below $1/\gamma$.

Here and below one can periodize finite sequences for local
limits. End corrections have vanishing proportions. For the
equivalence put $S=\sum_{i<N-1}g_i=(\gamma+o(1))N$ by telescoping.
On the S shortcut departures let $W$ be parity and use
$D_l(t)=\sum_{j<l}(\gamma W_{t+j}-1)$. The analogue of (1)
with mean $|D_l|/l$ over these dates is equivalent to the
criterion on limiting processes by the ergodic theorem. Indeed
if a fixed-length mean is small in one limiting process, then
along the subsequence converging to it all sufficiently long
block means are small by partition into blocks of that fixed
length and the triangle inequality. A failure for diverging
lengths would therefore persist in some local limit. The
marginal mean of W on every limit is $1/\gamma$.

Here are details comparing the two clocks. From an odd date
take $l=\lfloor\gamma h\rfloor$ and $A=g_i+\cdots+g_{i+h-1}$.
If the raw criterion holds then also the maximal partial
discrepancy through $3l$ divided by l tends to zero in mean,
by testing a fixed fine mesh and using bounded increments.
Sample odd dates at bounded cost. On the event of maximal
discrepancy $o(l)$ one has $A=\gamma h+o(h)$ by inversion of
the counts. This gives convergence in probability in the
iterated limit. Since the mean of $A/h$ tends to $\gamma$
at every fixed h (even boundary terms cost $O_h(\log M/N)$),
the convergence is in mean as well. Log-height increments
differ from $\gamma h-A$ by $O(h/M)$.


Conversely if (1) holds even just along a sequence of h,
the gaps are uniformly integrable along the arrays. Indeed
in an h-window the sum of gaps exceeding $2\gamma h$ is
at most $2|A-\gamma h|$ whenever one occurs, and each
interior gap belongs to h windows. At the odd dates
$|D_l|\le|A-\gamma h|+|A-l|$ by the identity at A and
bounded increments. To average over all shortcut dates,
first keep only the first K dates of each gap and use
the odd-date bound K times plus a cost $2K$ in each
discrepancy. The remaining proportion tends to zero as
K grows. This gives the raw criterion by subadditivity.
These arguments prove the equivalence and the two-sided
consequence in §1.

## 2. A coarse level along the odd trajectory

Write $m_i=2^{\{\log x_i\}}$, $s_i=\lfloor\log x_i\rfloor$
and $R=\log M$. Choose h tending to infinity so slowly
that $h=o(L)$, $h=o(R)$ and the empirical mean in (1)
at that h is $o(1)$. On consecutive blocks of h dates take
$p_i$ constant at the **minimum** of the $s$ values in that
block. Choose the alignment of the blocks as follows.
$$
   \frac1N\sum_{i<N-1}|p_{i+1}-p_i|=o(1),\qquad
   \frac1N\sum_{i<N}(s_i-p_i)=O(h).                              \tag{2}
$$
For the first assertion initially use the first value of
s in each block. Average over the h alignments and use (1),
with floors costing at most $1/h$. Replacing these values
by minima costs at most twice the sum of intrablock ranges.
We explain why those ranges are $o(h)$ on average for a
suitable alignment. Incomplete end blocks can be given
their own minima and cost $O(R/N)$ in the first estimate.


The mean absolute log increment divided by the length in
(1) tends to zero for **all** diverging lengths up to
$O(R)$, by partition at a large fixed length. The mean
absolute variation per single step is bounded by telescoping
and the upper bound 1 on upward increments. For a random
h-window, use a mesh of $J+1$ endpoints with spacing at
most $h/J+1$. All log values between two test points lie
below the left and above the right value up to $h/J+1$,
again by the upward bound alone. Hence the expected range
is $o_J(h)+O(h/J)$ for each fixed J. Averaging over the
alignments proves (2), since the costs are nonnegative.
The same argument in fact gives $o(h)$ for the second mean.

We claim that for
$$
      j\to\infty,\qquad j\le (1-\delta)R+O(1)
$$
and fixed nonzero real a,
$$
             \frac1N\sum_i e\left(a\,2^{p_i-j}m_i\right)=o(1),
         \qquad e(v)=\exp(2\pi\mathrm i v).                       \tag{3}
$$
We give the proof since variable scales inside the sum
do not follow from uniformity in a **common** scale.

## 3. Encoding the changes of scale

Translate by $0\le l<n$, $n=\lfloor\delta R/20\rfloor$,
at a cost of $o(1)$ in the average. Put
$$
       \epsilon_i=\log(1+1/(3x_i)),\qquad
       E_{i,l}=\sum_{k<l}\epsilon_{i+k}.
$$
Here the sum starts at $k=0$. Except on $o(N)$ initial
dates i the winding numbers for $m_{i+l}$ agree with
$B_l=\lfloor\{\log x_i\}+l\gamma\rfloor$ throughout,
by the power discrepancy [Endpoint §1][e] and
$E_{i,l}=O(n/M)$. Record the whole vector from among
$O(n)$ possibilities and set $\Gamma_l=3^l2^{-B_l}$.


The phase in (3) at date $i+l$ equals
$$
       a\Gamma_l(2^{p_{i+l}-j}m_i+V_l),\qquad
       V_l=2^{p_{i+l}-j}m_i(2^{E_{i,l}}-1).
$$
At a change $\Delta=p_{i+l+1}-p_{i+l}$ we have, including
$\Delta=0$,
$$
         V_{l+1}=2^\Delta(V_l+O(2^{-j})).
$$
Indeed $p_{i+l}\le s_{i+l}$ and
$\epsilon_{i+l}\ll1/x_{i+l}$. Thus this estimate works
even if the next odd height is much smaller.

The total variation of p on a window is $o(n)$ outside
$o(N)$ windows by (2) and Markov. The initial level and
integer jumps therefore cost $o(n)$ bits by counting
compositions. Fix a small constant precision $\xi>0$.
Record $V_0=0$. Start a new piece at each nonzero jump
and subdivide constant-level pieces to length at most
$\lfloor 2^{j/2}\rfloor$. There are $o(n)$ pieces.
At the start of each record the nearest multiple of $\xi$
to the current V. Within the piece it approximates V to
within $\xi$ for large j. At a new piece predict the next
record from the last by multiplying by $2^\Delta$.
The number of possibilities is $O(1+2^{\max(0,\Delta)})$
by the recurrence, since $\xi$ is fixed. Hence the records
need only $o(n)$ bits in all. The ability to compress these
real errors is the use of (1).


## 4. Oscillation and the ordinary digits

If (3) fails at tolerance $\beta>0$, choose $\xi$ so the
pointwise phase-test errors above are at most $\beta/10$.
Exactly as in [Endpoint §4][e], rotate to positive real
mean and partition by the records. Some cell of relative
mass $2^{-o(R)}$ has conditional empirical law $\mu$
of $m_i$ satisfying
$$
      n^{-1}\sum_{l<n}|\widehat\mu(\lambda_l)|\ge\beta/2,
               \qquad \lambda_l=a\Gamma_l 2^{p_{i+l}-j}.
$$
Indeed a positive proportion lies in cells with the required
mean, and there are $2^{o(R)}$ cells. The signed sums over
the $\lambda_l$ with coefficients in $\{-1,0,1\}$ are
distinct and 1-separated. In their differences, after
taking out $a\,2^{\min_l(p_{i+l}-j-B_l)}$, each term is
an integer. The extracted magnitude exceeds one since
$p_{i+l}\ge R-1$, $B_l\le\gamma n+1$, $j\le(1-\delta)R+O(1)$.
The first nonzero term has uniquely least three-order,
as its coefficient has magnitude one or two.

For any $A>0$ and sufficiently large fixed even r, [Endpoint
§3 (9)][e] gives for this signed list $\Lambda$
$$
          \sum_{v\in\Lambda}|\widehat\mu(v)|^r
                    \le M^{\exp(-Ar)+o(1)} .
$$
Use $S=M$ there, so the mean absolute angular error is
$O(1/S)$ as required in that section. The normalized
indicator of the cell costs $M^{o(1)}$ at fixed r. The
frequencies have size at most $M^{1+o(1)}$. Cover this
range by $M^{o(1)}$ translates of $[-M,M]$, absorbing
each translate into the complex weights permitted in (9).


But the last Riesz product argument of [Endpoint §4][e]
bounds the natural log of the same sum below by
$n(\beta/2)^{2r}/4$. In detail integrate
$\prod_l(1+\rho\cos(2\pi\lambda_l v))$ against the law
of the difference of two independent sums of $r/2$ samples
of $\mu$, with $\rho=(\beta/2)^r/2$. The expansion has
coefficients at most one and the integrating transform is
$|\widehat\mu|^r$. Jensen and $\ln(1+z)\ge z-z^2$ for
$|z|\le1/2$ give the lower bound. Take $A>2\ln(2/\beta)+1$
and then r sufficiently large to get a contradiction.
This proves (3).

For odd rows (3) with integer a gives uniformity of the
phases $\{2^{p_i-j}m_i\}$ whenever both bounds on j hold.
Consequently the empirical row measures of these phases
averaged over the L positions converge in probability to
Lebesgue measure. Indeed their mean converges by ignoring
boundedly many small j and using the sequence version of (3).
Any subsequential distributional limit is supported on
doubling-invariant circle measures, by telescoping adjacent
positions, and has Lebesgue barycenter. This forces the
point mass at Lebesgue measure by ergodicity of doubling.
The real number $2^{p_i}m_i$ differs from the original
integer by a shift of $s_i-p_i$ bit positions. By (2) this
costs $o(L)$ positions on all but $o(N)$ rows. The ordinary
word tests are dyadic intervals with null boundaries, using
j immediately above the word. This proves the claim for
odd rows.


For each fixed positive distance d from an odd date, use
(3) with the extra factor $3/2^d$ in a. The additional
translation $2^{-d}$ in $(3x_i+1)/2^d$ makes no difference
to the phase means at diverging j. Equivalently take the
test on $3\cdot2^{p_i-d}m_i$ and then shift positions as
before, adding the translation only at the end. Use this
comparison on all rows and then restrict to actual gaps
longer than d. The uniform integrability proved in §1
disposes of large d. This gives the shortcut statement.

The average odd frequency of a whole lap is insufficient
for (1) by itself. As a model of this distinction, raw
parity words can alternate long pieces with frequencies
$1/\gamma\pm\epsilon$, each piece rounded to bounded
prefix error, and have bounded error per pair by rounding
cumulative counts. If the lengths grow but are $o(\log M)$,
these symbolic words have height discrepancy $o(\log M)$
throughout and still violate (1) on the raw clock. This is
not a construction of long legal integer paths.

[Finite checks](check_columns.py) exercise the word permutation,
signed sums and changing-level recurrence. They give no numerical
threshold in the asymptotic statements.

[e]: https://github.com/GettysburgResearch/collatz/blob/92fe31955018311039b0fb100171ec6da18235d9/research/dec12_integral_orbits/tensor/ENDPOINT.md
