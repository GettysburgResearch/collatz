# Sharp downward parity records over the entire ordinary trajectory

**Explore · PROPOSED.** This provides the bias estimate in [Profile §5](Profile.md).
It includes the case of a never-terminating trajectory. It uses
[Cone](Cone.md) and [Returns](Returns.md) for the upper count,
[Coefficient](Coefficient.md) for lower counts and comparisons.
There is no assumption of universal convergence in the record law.
For comparison [Weaver 211 v1](https://rstation.ai/problems/collatz/papers/211/v1)
studies confinement on both sides at fixed width. Here the
deviation is one-sided and proportional to the log of the launch.

## 1. A finite record test

Let $q_i(x)$ count odd departures in the first $i$ shortcuts.
Write $\tau=\tau_1(x)$ for the first visit to one, possibly
infinite, and put
$$
            R(x)=\sup_{0\le i\le\tau}(i/2-q_i(x)),
$$
using finite indices only. For $0<\rho<1/(2L)$ set
$$
  L=\log2,\quad D=\log3,\quad G=2L-D,\quad
  c_\rho=\frac{2(1-D\rho)}G,\qquad
  P_\rho=E(c_\rho)
$$
with $E$ as in [Moderate §1](Moderate.md). Then
$1/L<c_\rho<c_0=2/G$. In every sufficiently large octave
the proposed counting law is
$$
  \#\{x\in[X,2X):R(x)>\rho\log X\}=X^{P_\rho+o(1)}.             \tag{1}
$$
In particular $P_\rho=1-G\rho^2+O(\rho^3)$ near zero.
The test can be stopped at any fixed deadline $c\log x$ with
$c>c_\rho$, for all sufficiently large $X$.

Here is a comparison with that deadline. Write
$$
  A(X)=\#\{x\in[X,2X):\tau>c\log x\},
$$
and $N(X)$ for the number in $A(X)$ passing the record test.
Keep $c>c_\rho$ and $\rho$ fixed. We claim
$$
                    N(X)\le A(X)X^{P_\rho-1+o(1)} .             \tag{2}
$$
Moreover:

* If every positive integer reaches one in $O(1+\log x)$
  shortcuts, there is $\eta>0$ such that the exponent on
  the right in (2) can be replaced by $P_\rho-1-\eta$.
* Otherwise there is an unbounded sequence of octaves with
  $N(X)=X^{P_\rho+o(1)}$ and $A(X)=X^{1+o(1)}$. If there is
  any failed launch this holds as $X\to\infty$ without
  selecting octaves.

Thus a power saving below the known exponent $P_\rho$ in
the **joint** test at even one such pair of parameters would
give universal logarithmic convergence. Both tests use finitely
many steps at each scale. No such strict saving is proved.

## 2. Witnessing the record

Write $B=\log X$ and $A_i=iL-q_iD$. At the first witness
$i$ of the record test all states through $i$ are distinct.
Indeed between any two occurrences of one state before first
visit the total excess $A$ equals its correction in
[Moderate (2)](Moderate.md). Each odd correction is at most
$\log(10/9)<G/2$, since the segment avoids one. Thus the change
in $A_r-rG/2=D(r/2-q_r)$ over such a period is negative.
Removing the period would give an earlier witness on the same
trajectory by determinism. The correction to the logarithmic
multiplier through the first witness is therefore $O(\log(i+1))$. In
particular
$$
        iG/2+D\rho B<A_i\le B+O(\log(i+1)).
$$
This gives first $i=O(B)$, then $i\le c_\rho B+O(\log B)$.
Hence the claimed finite deadline suffices. Also
$A_r\le rG/2+D\rho B<A_i$ whenever $r<i$ by the first-witness
condition. Continue from $T^i x$ by halvings up to the next odd
$z$, allowing no extra halvings if already odd. Write $j$ for
this extended cut. Since additional halvings increase $A$
by $L>G/2$ without further correction, we have
$$
 \begin{aligned}
     j/2-q_j&>\rho B,\qquad A_j\ge \max_{r\le j} A_r,\\
     A_j&=\log(X/z)+O(\log B)\le B+O(\log B),\\
     j&\le c_\rho B+O(\log B).
 \end{aligned}                                                   \tag{3}
$$
For $q_j>0$, $z$ must be a unit because an odd shortcut produces
a unit and halvings preserve it. If $q_j=0$ and $z$ is a
nonunit, continue through one odd
return to a unit $z'$ and update $j,q_j,A_j$ accordingly. The
new length is at most $\log_2 x+2$ since $2^jz=x$ before
updating and the extra length is at most $\log_2(3z+1)$.
Thus (3) holds with $O(1)$ slack in the first deficit and
the maximum condition removed. In this special case only
$O(B)$ launches per updated triple $(j,q_j,z')$ are possible,
by the position of its single odd departure.

## 3. Counting old launches

For the unmodified cuts, prescribe $j,q_j,z$.
At any fixed $0<s<1$, as in the fast upper bound of
[Moderate §6](Moderate.md), the maximum condition in (3)
gives
$$
       \#\{\text{old launches at this triple}\}
             \le \exp(s A_j-q_j\psi(s)+o(B)).
$$
This is uniform in $z$. At $q_j=0$ it also follows immediately.
The estimate remains valid for the modified triples of §2
because there $q_j=1$, $A_j\ge2L\rho B-O(1)$ and only
polynomially many launches need be counted.

Use $\psi(s)<0$ and $A_j-Gq_j\ge 2L\rho B-O(1)$ to get
$$
 \begin{aligned}
     (s-1)A_j-q_j\psi(s)
       &\le \left(s-1-\frac{\psi(s)}G\right)A_j
                         +\frac{2L\rho B}{G}\psi(s)+O(1)\\
       &\le \left(s-1-\frac{1-2L\rho}G\psi(s)\right)B+O(\log B).
 \end{aligned}                                                   \tag{4}
$$
The coefficient of $A_j$ is strictly positive by strict concavity
of $\psi$, $\psi(1)=0$ and $\psi'(1)=G$. Since
$(1-2L\rho)/G=(c_\rho L-1)/D$, the optimizer of Moderate §2
makes the coefficient of $B$ in (4) equal to $P_\rho-1$.
For $Y=X/z$ (using the updated unit if needed) this gives
the triple bound
$$
                         Y X^{P_\rho-1+o(1)} .                   \tag{5}
$$
Summing over $O(B^2)$ possible pairs of indices and all $z$
with $1\le z\le 2X$ costs $X^{1+o(1)}$ for the $Y$ factor by
the harmonic sum. This proves the upper bound of (1).
For the lower bound every fast first visit at time at most
$(c_\rho-\epsilon)\log x$ gives the record. Indeed at first
visit $A_\tau=\log x+O(\log B)$ by distinctness, so
$D(\tau/2-q_\tau)=A_\tau-\tau G/2>D\rho B$ for large $X$.
Apply Moderate §1 and let $\epsilon\downarrow0$.

## 4. Comparing the two counts

Now retain only old launches also passing the deadline test
$\tau>c\log x$. By (3) their unit targets $z$ are always
different from one. We have $\log Y\ge 2L\rho B-O(\log B)$.
Apply Coefficient at mean two to reach $z$
from launches in the same octave. The constructed first visits
take at least $(c_0-\epsilon)\log Y$ steps, and at most $O(B)$.
Since $\log Y\ge jG/2+D\rho B-O(\log B)$, this adds a positive
multiple of $B$ to the old prefix length at sufficiently small
$\epsilon$. Since $z>1$ is odd
it is outside the forward orbit of one. Following the old suffix after $z$
therefore misses the deadline, whose
change between launches in this octave is bounded by $cL$.
Thus all the new launches are counted by $A(X)$, including
when $z$ fails to reach one. Each occupied triple
therefore supplies $Y^{1-o(1)}$ launches to $A(X)$, uniformly
by letting the fixed tolerance decrease after $X\to\infty$.
The total multiplicity over triples is polynomial in $B$
since the target occurs within $O(B)$ steps. Thus (5) gives
(2).

With universal logarithmic convergence, every occupied target
satisfies
$$
 C(1+\log z)\ge \tau_1(z)>
                  (c-c_\rho)B-O(\log B).
$$
Consequently $A_j\le(1-\delta)B$ for some fixed $\delta>0$
and all sufficiently large $X$. Strict positivity of the
first coefficient in (4) now saves a fixed power in (5)
and therefore in (2).

Finally suppose universal logarithmic convergence fails. A
failed launch gives a fixed failing odd unit $z$ by taking
an odd return. If there is no failure but the ratio is
unbounded, [Dichotomy §2](Dichotomy.md) gives odd units $z$
with $\log z=o(\tau_1(z))$, $\tau_1(z)\to\infty$. Choose
$X=\exp(\tau_1(z)/(2c))$ in this case. In either construction
$\log z=o(B)$ and all launches in the octave reaching $z$ miss
the deadline at one, since one cannot reach odd $z>1$.

Use the fast-side lower construction of Moderate §2 at $z$
and scale $X/z$, with a deadline parameter $c_\rho-\epsilon$.
It is uniform in the target. At the first visit to $z$ the
excess is $B+o(B)$ since $\log z=o(B)$. This gives the record
as in §3 and supplies at least $X^{E(c_\rho-\epsilon)-o(1)}$
launches to the joint test. Let $\epsilon\downarrow0$ to
obtain the claimed exponent for $N(X)$ by (1), and for $A(X)$
by (2).


## 5. What the first witness looks like

Take the uniform sample in (1). Write $i$ for the first witness,
$B=\log X$ and $p=(L-1/c_\rho)/D$. For each fixed $\delta>0$,
except with probability at most $X^{-\eta}$ for some $\eta>0$,
$$
 \left|i/B-c_\rho\right|<\delta,\qquad T^i x\le X^\delta,
 \qquad
 \max_{0\le r\le i}
     \big|\log T^r x-\log x+r/c_\rho\big|<\delta B.              \tag{6}
$$
The empirical parity estimate (1) of [Profile](Profile.md)
holds up to $i$ at this parameter $p$, including on orbits whose
eventual behavior is unknown.

To see this, use the original witness $i$ and $v=T^i x$ in
the upper bound of §3, without extending the cut to an odd
unit. The inverse count is uniform at even targets too. If
$v>X^\epsilon$, then $A_i\le(1-\epsilon)B+O(\log B)$,
giving a power saving in (4) by its strictly positive first
coefficient. Summing over the triples preserves that saving.
Otherwise $A_i\ge (1-\epsilon)B$ by positivity of the correction.
The first crossing gives
$$
           \rho B<i/2-q_i\le\rho B+1/2 ,
$$
so the first two assertions follow for small enough $\epsilon$.
For parity use the same sums over $i,q_i,v$ with the
exponentially weighted segment bound [Profile (5)](Profile.md)
in place of the unmarked estimate. At $s$ optimizing (4)
the parameter is exactly $p$. The upper bound on the log sum
divided by $B$ is then
$P_\rho+O(\lambda^2)+o(1)$, taking the block cutoff to infinity
after the octave limit. As in Profile §4, test marked full gaps
and lengths of individual gaps and of the final zeros. This
gives the stated power-saving parity concentration after division
by (1). The one-bit version and the $O(\log B)$ correction
through any prefix of the first witness prove the final
height assertion of (6).


## 6. Lower reference slopes and the change of rate

For $0<b<1/2$ replace $R(x)$ by
$$
                    R_b(x)=\sup_{0\le i\le\tau}(bi-q_i).
$$
Use $0<\rho<b/L$. Put $V=L-bD>0$ and let $I>0$ solve
$$
                     e^{b I}(1+e^{-I})=2.
$$
Write $p_0=(1+e^I)^{-1}$ and $\rho_0=(b-p_0)/(L-p_0D)$.
Then $0<p_0<b$ and $0<\rho_0<b/L$. We propose
$$
 \begin{aligned}
 &\lim_{X\to\infty}\frac{\log\#\{X\le x<2X:R_b(x)>\rho\log X\}}
                              {\log X}\\
 &\hspace{35mm}=
 \begin{cases}
  1-I\rho                              &0<\rho\le\rho_0,\\[1mm]
  E\big((1-D\rho)/V\big)               &\rho_0\le\rho<b/L .
 \end{cases}                                                     \tag{7}
 \end{aligned}
$$
The first line equals the rate from independent fair bits.
The typical first crossing in that line is at
$i/\log X\to\rho/(b-p_0)$. Thus it lies **beyond** the first
$\log_2 X$ bits for $(b-p_0)/L<\rho<\rho_0$. The second line
reflects the bound from positive integer size.

**Optimizer.** The strictly concave function
$$
              f(s)=b\log(2^s-1)-(s-1)L
$$
tends to $-\infty$ at $0^+$, vanishes at one and has negative
derivative there. Its unique other zero $s_0\in(0,1)$ has
positive derivative. Putting $I=(1-s_0)L/b$ gives the stated
equation and $p_0=1-2^{-s_0}<b$. The positive solution is unique
by strict convexity of the sum of exponentials and its negative
derivative at zero. The assertions on $\rho_0$ follow.

**Upper bound.** At the first witness $i$, use the same
distinctness argument as in §2 since $V>G/2$. The quantity
$A_i=iV+D(bi-q_i)$ is maximal through $i$, so
$$
 \begin{aligned}
      &A_i=\log(X/v)+O(\log B)\le B+O(\log B),\\
      &i=(A_i-D\rho B)/V+O(1),\qquad
       q_i=(b A_i-L\rho B)/V+O(1),
 \end{aligned}
$$
where $v=T^i x$. Here the witness overshoots its threshold by
at most $b$. The bound $i=O(B)$ follows as before. For every
fixed $0<s<1$, the log count at $i,q_i,v$ after subtracting
$\log(X/v)$ is at most
$$
    (s-1)A_i-\psi(s)q_i+o(B)
              =-\frac{f(s)}{V}A_i+\frac{L\rho}{V}\psi(s) B+o(B).
                                                                    \tag{8}
$$
At $s=s_0$ this is $-I\rho B+o(B)$. For $\rho\ge\rho_0$ put
$$
     c=(1-D\rho)/V,\qquad
     p=(L-1/c)/D=(b-L\rho)/(1-D\rho).
$$
Then $p\le p_0$ since the displayed fraction decreases with
$\rho$. At $s=-\log(1-p)/L\le s_0$ we have $f(s)\le0$.
Replacing $A_i$ by $B+O(\log B)$ on the right of (8) gives
$(E(c)-1)B+o(B)$ by Moderate §2, since
$(cL-1)/D=(b-L\rho)/V$. The two answers agree at $\rho_0$.
Sum over triples as in §3 to give the upper bound in (7).

**Lower bound.** For $\rho\ge\rho_0$, use every first visit to
one faster than $c-\epsilon$ times $\log x$. At first visit
$A_\tau\ge\log x$, so $b\tau-q_\tau=(A_\tau-V\tau)/D>\rho B$.
Let $\epsilon\downarrow0$ in the fast count.

For $\rho<\rho_0$ fix $d$ slightly above $\rho/\rho_0$ and
below one. For every odd unit $v\in[X^{1-d},2X^{1-d})$ use
the fast lower construction at relative scale $X/v$ and
tilt $p_0$. Thus at least
$$
          X^{d(E(c')-\epsilon)},\qquad c'=1/(L-p_0D)
$$
launches per target have first visits to $v$ at times $i$
within $\epsilon B$ of $dc'B$ and odd counts within
$\epsilon B$ of $p_0dc'B$, for any sufficiently small fixed
$\epsilon>0$. This follows from the construction in Moderate
§2 and its clock identity uniformly in the target. No visit to
one could precede that to $v$. Thus $bi-q_i$ exceeds $\rho B$
since $(b-p_0)dc'=d\rho_0>\rho$. Count the
$\asymp X^{1-d}$ targets with at most $O(B)$ multiplicity.
Let $\epsilon\downarrow0$ and then $d\downarrow\rho/\rho_0$.
The exponent tends to $1-I\rho$ since $E(c')=1-I\rho_0$ by
the equality at the transition. This proves (7).

**Location and the fair bit comparison.** Under uniform
sampling from the counted set at $\rho\le\rho_0$,
$A_i/B\to\rho/\rho_0$ in probability. In fact write $w=A_i/B$.
The leading expression of (8) divided by $B$ is the function
$-f(s)w/V+(L\rho/V)\psi(s)$. Its derivative at $s_0$ equals
$$
       \frac{L(b-p_0)}{p_0 V}(\rho/\rho_0-w).
$$
Outside any fixed neighborhood of $w=\rho/\rho_0$ its sign
therefore selects one of two fixed small perturbations of
$s_0$ giving a strict saving, uniformly by bounded second
derivatives for $0\le w\le 2$. Summing as before bounds such
exceptions by a power-saving fraction. Substitution into the
identity for $i$ gives $i/B\to\rho/(b-p_0)$.

For iid fair bits the likelihood ratio for independent bits of
odd probability $p_0$ through $i$ is exactly
$\exp(I(bi-q_i))$. At first crossing this is between
$e^{I\rho B}$ and $e^{I(\rho B+b)}$. Crossing is almost sure
under the changed probabilities by the positive drift $b-p_0$.
Summing over the disjoint first-crossing words gives the fair
crossing probability $\exp(-I\rho B+O(1))$, explaining the
comparison with the first branch of (7).
