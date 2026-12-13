# A single exponent change can alter the character law at three

**PROPOSED written results.** Under [DEPTH](DEPTH.md) use
the positive odd recurrence $2^{a_i}x_{i+1}=3x_i+1$
with N states, $\log_2 x_0\le CN$ and $k\to\infty$,
$k=o(N)$. Characters are uniform on units modulo the
indicated modulus, extended by zero elsewhere.

At $2^k$ the lengths of periodic runs give the whole
derivative profile. At $3^k$ one must also account for the
depth of congruence **at entry** to the run. We give two
families of simple ordinary paths X and Y of the same
length N with all their exponents bounded by six.
Their exponent words agree except on $O(N/k)$ dates,
and all fixed exponent patterns therefore have the same
limiting frequencies on any common convergent subsequence.
All parameters of the limiting marked laws
[WILD (6)](WILD.md) at two agree as well. Yet in mean
square over the characters we have
$$
 \boxed{\begin{array}{c|cc}
    & N^{-1}\sum_i \chi(X_i)& N^{-1}\sum_i \chi(Y_i)\\ \hline
    2^k &0+o(1)&0+o(1)\\
    3^k &1/5+o(1)&0+o(1).
 \end{array}}                                                       \tag{1}
$$
Here exponents agree at the indicated dates. The ordinary
states need not agree there. The distinction is between
changing samples, with no counterexample to convergence
of any individual start.

## 1. Formula for the entry contribution

Use the runs of starts counting rotations of a fixed
rational cycle c from DEPTH §1. In a run of l positions,
let i be the first, v its rational phase and
$D=v_3(x_i-v)$ with infinite valuation at zero.
Then the limiting weights in WILD at three satisfy,
before passing to the limit,
$$
  \frac1N\#\{i<N:\exists v\in c,\ v_3(x_i-v)\ge k/m\}
        =\frac1N\sum_{\rm runs}
                 \big(l-(k/m-D)_+\big)_+ +o(1)                   \tag{2}
$$
for each fixed m. This is the length of a **suffix** of
the run, whereas DEPTH (3) measures a prefix.

Indeed, along the matched steps the depth increases by
one at each date. Up to $O_{C,c,m}(1+N/k)$ exceptions
every high-depth date matches the next $r_c$ exponents
of its phase by WILD §3. Thus it lies in a run with the
correct phase. Each run containing a high date at its
designated phase has a high final position. From the
final position the next $r_c$ exponents match, but
the following exponent fails to continue the periodic
word unless the path ends there. At distance $r_c$ the
depth at the returned phase is still high. By WILD §3
this new date must be among the exceptions or at the
terminal boundary. Distinct final positions give distinct
new dates. Hence $O_{C,c,m}(1+N/k)$ runs have a
high position. Rounding the nonintegral thresholds can
only affect runs with an actual or a potential high
position. For the latter use threshold $k/m-1$ in
the same argument. This gives (2).

A related identity tests simultaneous congruence to
the same phase at two and three. Keep thresholds $k/m$
at two and $b/n$ at three, where $m,n$ are fixed and
$b\to\infty$, $b=o(N)$. The fraction of dates satisfying
both is
$$
     \frac1N\sum_{\rm runs}
       \big(l-k/(m\bar a_c)-(b/n-D)_+\big)_+ +o(1).
$$
This follows by intersecting the prefix and suffix
in (2) and DEPTH (2), with the same rounding and endpoint
bounds. These frequencies require no sampling of primes.

## 2. An ordinary word with a prescribed ternary end

Let $l=\lfloor k/4\rfloor$. We build a length-k word
$B=(b_0,\ldots,b_{k-1})$ of exponents in $[1,6]$
with the properties below.

* Its final state is one modulo $3^k$ on **any** ordinary
  realization of the word.
* The last exponent is four.
* It contains no contiguous string of $s=\lceil\sqrt k\rceil$
  letters of period at most $s/4$.

Start at the ternary unit $v_k=1$ and work backwards over
the rationals with
$$
                   v_j=(2^{b_j}v_{j+1}-1)/3 .
$$
With the prescribed last exponent this gives $v_{k-1}=5$.
Whenever $v_{j+1}$ is a ternary unit, exactly two of the
six choices give a ternary unit $v_j$. Indeed powers of two
run once through the units modulo nine, and
$2^{b_j}v_{j+1}$ must be four or seven modulo nine.
All intermediate values here are integers.
An actual integer input differs from $v_0$ by a ternary
integer. The forward affine slope through the word has
valuation k, proving the first claim.

Choose the two allowed letters fairly at each remaining
backward step. For a fixed interval of s letters and a
fixed period $d\le s/4$, once its last d letters are
known the rest are prescribed. Even conditioned on all
later choices, their chance is at most $2^{-(s-d)}$.
Summing over intervals and d gives a probability less
than one for large k. Thus such B exists. This is a
finite search construction, with no random model
assumed for ordinary trajectories.

## 3. The two paths

For X take k copies of the word B followed **in each
copy** by l letters all equal to two. For Y use the
same word except that the last letter of each B changes
from four to one. These have $N=1+k(k+l)$ states.
Realize them by [RATIONAL §3](RATIONAL.md), choosing
the high ordinary representative of the binary class
so all states are distinct. No ternary restriction on
the starting integer is required.

For every fixed periodic exponent word, the portions
within B that match its repetitions have length $O(s)$
for large k. Altering its last letter preserves this
bound. Thus for any fixed cycle other than the phase
one of constant exponent two, every run has length
$O_c(s)$. A different primitive word cannot continue
through a long block of twos. Such cycles contribute
zero limiting weight at every fixed threshold at both
primes, by the return grouping in DEPTH §3.

At two, the only long runs are the blocks of l twos
up to $O(s)$ endpoints. By DEPTH (3), for the cycle
of one the two paths have the common weights
$$
                          w_{c,m}=\tfrac15(1-2/m)_+ .
$$
In particular the single-state weight vanishes.
At three each block of twos in X starts at depth at
least k, so the whole block contributes at threshold k.
For Y the last step of the preceding bridge has exponent
one and produces a state equal to two modulo three.
Its entry depth at one is zero. The block is too short
to reach depth k. Any other portions of runs of twos
of length $O(s)$ cannot contribute in positive density
by §1, since runs reaching high depth are few. Thus
the respective weights $w_{c,1}$ are $1/5$ and zero.
As $\chi(1)=1$, WILD (3) proves (1).
