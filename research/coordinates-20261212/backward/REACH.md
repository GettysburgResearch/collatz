# A power separation for dyadic outputs in a fixed real interval

**PROPOSED written theorem.** This sharpens the logarithmic
gain on the unbounded side of
[PR232, DYNAMICS_REACH](https://github.com/GettysburgResearch/collatz/blob/bcdc633bf83af6adaf7f83e57d4ebb976f6c6505/research/pointwise-20261212/grid/DYNAMICS_REACH.md).
The new lower bound uses [ACTIVITY](ACTIVITY.md) and
[BRIDGES](BRIDGES.md) with their listed inputs, notably the
Subspace Theorem through PR231, and scalar synchronization
through [WIENER](WIENER.md) and [RATES](RATES.md). No
irrationality measure for a logarithm is needed for this bound.

From an integer $x\ge1$ allow all finite compositions of the
real maps
$$
           F_0(v)=v/2,\qquad F_1(v)=(3v+1)/2 .
$$
Let $N_k(x)$ be the number of **distinct** results in $[1,4)$
of reduced denominator $2^k$. The shortcut trajectory means
iterating $T v=F_{v\bmod2}(v)$ on integers. There is an absolute
$\delta>0$ such that, for all sufficiently large k,
$$
 \boxed{\begin{aligned}
   \text{bounded shortcut trajectory}
      &\quad\Longrightarrow\quad N_k(x)\ll_x 2^k k^{-1/2},\\
   \text{unbounded shortcut trajectory}
      &\quad\Longrightarrow\quad N_k(x)\gg 2^k k^{-1/2+\delta}.
 \end{aligned}}                                                   \tag{1}
$$
The first line is the written result of PR232 with its own
inputs. We prove the second line in the following stronger
finite form. Take any $\lfloor k^{1/4}\rfloor$ successive
shortcut states $v_0,v_1,\ldots$ with
$$
             e^{\nu k}\le v_0\le2 e^{\nu k},\qquad
                         \nu=\log 2-\tfrac12\log 3 .
$$
Even using just words of **exactly k steps** from these states
gives the indicated lower bound with absolute constants.
An unbounded orbit from fixed x has such a segment at the
first crossing, since $Tv\le2v$. The result does not prove
that an orbit is bounded or that every start reaches one.

## 1. Sets of outputs

Choose the integer A of ACTIVITY divisible by eight and let
$M=A^J\le k^{1/4}$ with J maximal. Use the first M states.
Write $\alpha=\log_3 2$, $c=\log_3(2^k/v_0)$ and
$$
     z_i=\lceil \alpha i+c\rceil,\qquad
     r_i=z_i-Q_i(v_0),\qquad
     \tau_i=(v_0/2^k)2^{-i}3^{z_i},\qquad
     t_i=3^{r_i}v_i/2^k.
$$
Thus $1\le\tau_i<3$ and $r_i=k/2+O(k^{1/4})$. For $i<M$,
$$
               0\le t_i-\tau_i\le e^{-\nu k+O(k^{1/4})}.          \tag{2}
$$
Indeed each odd step contributes the additional multiplicative
factor $1+1/(3v_i)$, and $v_i\ge 2^{-M}v_0$.
The ideal quantities $z_i,\tau_i$ are defined also at $i=M$.

Use chronological words w of k bits, with $q(w)$ ones, writing
$$
           F_w(v)=(3^{q(w)}v+c_w)/2^k,\qquad \beta_w=c_w/2^k .
$$
At index i let $A_i$ consist of the results from $v_i$ with
$q(w)=r_i$, first bit different from the true parity,
and $\beta_w\le1/2$. They are in $[1,4)$ by (2). The wrong first
parity gives an odd numerator over two, and each further choice
increases the reduced denominator exponent by one. The
coefficients $c_w$ are all distinct at a fixed grade, since
$c_w\bmod 2^k$ determines the parity class via
$-3^{-q(w)}c_w\bmod 2^k$.

We have uniformly
$$
                   |A_i|\asymp 2^k/\sqrt k .                       \tag{3}
$$
For the upper bound count the grade. For the lower bound
add a fixed number h of prescribed zeros at the end of the
word. Under uniform choice among these words with the stated
grade and first bit, the square-root moment of the intercept
immediately before the final h dates is bounded by an absolute
constant for all large k depending on h. Indeed a departure
with d subsequent bits in this shorter word contributes at
most $3^Q/2^{d+1}$, Q the count of those d bits. For d
at most half the free length, their law has bounded density
relative to fair bits by the ratio of the largest binomial
point mass on the free remainder to the prescribed point mass
on the free length. The latter is central as $k\to\infty$
for fixed h. For larger d the bound $O(\sqrt k)$ suffices.
The fair square-root moments are summable geometric with
ratio $(1+\sqrt3)/(2\sqrt2)<1$. This proves the bound by
subadditivity. Choose h large enough that after division by
$2^h$ at least half the words have intercept at most $1/2$.
The number of prescribed words is $\gg_h 2^k/\sqrt k$,
proving (3).

## 2. A common output on the binary tape

For $i<j<M$ use a Haar binary w and the starts
$$
               x=v_i+3^{r_j}w,\qquad y=v_j+3^{r_i}w .
$$
Let E be the event
$$
           Q_k(x)=r_i,\qquad Q_k(y)=r_j,\qquad T^k x=T^k y.
$$
The resulting grades $r_j+Q_k(x)$ and $r_i+Q_k(y)$ agree,
so E is determined by the first k bits of w. We have
$$
                   |A_i\cap A_j|/2^k\le\Pr(E).                    \tag{4}
$$
For each common output take the unique producing words of
grades $r_i,r_j$. Their respective parity residues $a,b$
satisfy
$3^{r_i}(v_i-a)\equiv3^{r_j}(v_j-b)\bmod 2^k$ by equality of
the output numerators. There is exactly one w residue for
which $x\equiv a$ and $y\equiv b$. Applying the affine words
on this residue gives equal terminal states since both
numerators have gained $3^{r_i+r_j} w$. Distinct common
outputs use different residues.

## 3. Activations and grade gaps

Use the scales $\mathcal S$ of BRIDGES, and let
$L=\lceil C_0\log k\rceil$ for a sufficiently large
absolute $C_0$. Put
$$
     D_n=r_i-r_j+Q_n(y)-Q_n(x),\qquad b_t=Q_k(x)-Q_{k-t}(x)
                            \quad(0\le t\le6M).
$$
The following two regularity conditions hold outside
unconditional probability $O(k^{-4})$ at each pair.

* The suffix sequence b satisfies ACTIVITY (1). This follows
  from the binomial tail bound and a union bound on the
  independent fair x parities, choosing $C_0$ large.
* Each of the intercepts $E_n(x),E_n(y)$ in
  $T^n v=3^{Q_n(v)}v/2^n+E_n(v)$ is at most $k^{12}$
  through k steps. Indeed each arm individually has fair
  parities, so the square-root moment is bounded by the
  geometric calculation in §1, without any grade conditioning.
  Markov and a union bound give the claim.

Here affine identities on Haar prefixes can always be
evaluated on an ordinary integer lift. Suppose the conditions
hold, $Q_k(x)=r_i$, and take a suffix date $s/2\le t\le5s$.
If $D_n=0$ throughout $[k-t-L,k-t]$, then at its right end
the state difference is
$$
         T^{k-t} y-T^{k-t}x
              =(t_j-t_i)\,2^t3^{-b_t}
                        +E_{k-t}(y)-E_{k-t}(x).                  \tag{5}
$$
Indeed the w terms cancel by equal grades, leaving the
stated multiples of $v_j$ and $v_i$. This difference is
an integer. On the L preceding departures equal grades
throughout force identical bits, hence the intercept
difference contracts by a factor at most
$(3^{.55}/2)^L$ by the first regularity condition.
Its resulting absolute value is below $1/100$ for the
chosen $C_0$ and large k. Replacing $t_j-t_i$ in (5)
by $\tau_j-\tau_i$ costs less than $1/100$ by (2) and
$t\le 6M$.

Group pairs by the lag $h=j-i$ and by $l=z_j-z_i$.
There are at most two choices of l for each h. On that
group
$$
      |\tau_j-\tau_i|\,2^t3^{-b_t}
         = B\,2^{t-i}3^{z_i-b_t},
      \qquad B=(v_0/2^k)|3^l/2^h-1|.                              \tag{6}
$$
Restrict to $1\le h\le H=\lfloor M^{1/4}\rfloor$.
The absolute difference factor is at most two and at
least $2^{-h}$ by integrality and coprimality. Thus B
meets the bounds of ACTIVITY for **all** $0\le i\le M$,
even when the selected l does not occur at a particular i.

By (5)–(6), every active date t at i from ACTIVITY requires
a nonzero $D_n$ for some $n\in[k-t-L,k-t]$. This range lies
inside $[k-6s,k-s/2]$. Consequently the active dates in
$[s/2,5s]$ can be covered by reflecting the successive
nonzero excursions in that window and enlarging each to
length $a+2L$ for an excursion of a dates. If (3) of
ACTIVITY holds at this scale, then $U_s\ge1/C_A$ in the
notation of BRIDGES, by summing the cover masses.

## 4. The gain from using many anchors

On regular tapes satisfying the two prescribed counts,
if i is not exceptional for ACTIVITY at the observed b,
then $U_s\ge1/C_A$ for at least half the scales. The cost
of this case is $O(k^{-1/2-\epsilon})$ per pair by BRIDGES
(1), decreasing $\epsilon>0$ if necessary.

In the exceptional case fix h and l first. For **each**
i the probability of a given x suffix word of length $6M$
together with $Q_k(x)=r_i$ is at most
$C k^{-1/2}2^{-6M}$ by the binomial point bound on the
unexposed $k-6M$ bits. For each regular suffix word,
ACTIVITY gives at most $M^{1-\eta}$ exceptional indices
i, since B in (6) is now fixed. Thus summing first over
indices and then over suffix words costs at most
$C k^{-1/2} M^{1-\eta}$ for this group. No union bound
over possible suffix count paths is needed beyond the
probability weights themselves.

Choose $\delta>0$ small in terms of the absolute constants,
with $\delta<1/16$. Using $M\asymp_A k^{1/4}$, (4) and
the regularity error, we obtain
$$
       \sum_{0\le i<j<M,\ j-i\le H}|A_i\cap A_j|
                   \ll 2^k M H k^{-1/2-\delta}.                    \tag{7}
$$
Only short lags were used here. They allow the elementary
bound $2^{-h}$ in (6) while the exceptional-index estimate
uses all M anchors at every lag.

To finish, partition the indices into consecutive bands
of H, allowing a shorter last band. For each band and each
result count the number of its representations among the
sets of that band. The sum of all these counts is
$\gg 2^k M/\sqrt k$ by (3). Their squared sum in the
sense of the sum of squares is $O(2^k M H k^{-1/2-\delta})$
by (3) and (7), since $H\gg k^{1/16}$. At most
$O(M/H)|\bigcup_i A_i|$ of the counts are positive.
Cauchy–Schwarz therefore gives
$$
                 \left|\bigcup_i A_i\right|
                           \gg 2^k k^{-1/2+\delta}.
$$
This proves the finite assertion and (1). An upper
bound $2^k k^{-1/2+o(1)}$ for a fixed input along any
unbounded sequence of k would now suffice to exclude
escape of that input. No such universal upper bound has
been established here.

## Verification boundary

[Reach.lean](Reach.lean) proves an exact equality in (4) before
the reduced denominator and intercept filters, with words indexed
by their unique input residues. This is theorem
`DyadicReach.overlap`. The theorem
`DyadicReach.active_forces_gap` checks the implication
from activity to a nonzero grade gap using deterministic bounds
on the approximation and contraction errors. It uses numerator
units for both the ideal phase and the error bounds, with
$m+ l=k-t$ and $l=L$ in (5). The module imports
[Wiener.lean](Wiener.lean) for the shortcut convention and
concatenation formula. The counting, probability and
asymptotic arguments are written proofs.
[check_reach.py](check_reach.py) compares the complete
fixed-grade output arrays and checks the integer identity on
equal-grade intervals by two direct calculations through
$k=10$ on six pairs per k.
