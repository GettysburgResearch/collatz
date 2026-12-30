# What equality in the flat inverse bound would require

**Explore · PROPOSED, source-qualified.** We give necessary
conditions on the entropy-rich intervals arising in
[Binary §§2–5][bin] if its second bound is sharp on the
high-slope side. They constrain the positions of the letters carrying
the entropy, including at scales well below the size of the
original discrepancy in the one counts.

Use binary logs throughout, write $h$ for binary entropy,
$\gamma=\log_2 3$ and $r_0$ for the solution of $3^{-r_0}=r_0$.
For $r_0<r<1/\gamma$ write
$$
 x=3^{-r},\quad p=\frac{1-r}{1-x},\quad
 a=\gamma-1,\quad b=1-\gamma x,\quad c=1-\gamma r.
$$
Thus $1/2<x<r_0<r$, $0<p<1$ and $0<c<b$.
For a binary word $V$ of length $m$, with $Q_i$ ones strictly
before position $i$ and grade $q=Q_m$, let
$$
 D(V)=\sum_{i:V_i=1}2^i3^{q-Q_i-1},\qquad
 Z(V)=2^{-m}D(V)\pmod{3^q}.
$$
The flat inverse exponent $\beta(r)$ is the supremum of
limiting upper log cardinalities per letter over families
with common grade and common $Z$, and
$\max_i|Q_i-ri|=o(m)$ uniformly. Use bits for this exponent
as well.

## 1. The extremal mask

**Theorem.** Suppose
$$
             \beta(r)=(1-r)\log\!\frac1{3^r-1}.                 \tag{1}
$$
There must exist lengths $m\to\infty$, flat families of words
of common grade with **varying** $Z$, and deterministic
subsets of the $m$ dates called active, with these properties.

* There are $pm+o(m)$ active dates and $o(m)$ switches between
  active and inactive. For a uniform word in the family,
  the sum over active dates of
  $\mathbb E|\Pr(V_i=1\mid V_{<i})-x|$ is $o(m)$.
  The expected number of zeros at inactive dates is $o(m)$.
* Let $A(t)$ be the cumulative active length through time $t$
  on $[0,m]$, interpolating linearly and starting at zero. Put
  $C(t)=(a+b)A(t)-at$. We have
  $C(t)=ct+o(m)$ uniformly, and for **every** partition
  into $o(m)$ consecutive intervals $J=[l,u)$, with
  $w_J=\max_{l\le t\le u}(C(t)-C(l))$,
  $$
       \boxed{\displaystyle
        \sum_J [A(l+w_J)-A(l)]\ \ge\ pc m-o(m).}               \tag{2}
  $$
  Real as well as integral cuts are allowed.

For instance partition into consecutive runs of $d$ inactive
dates followed by $e$ active dates, allowing the initial $d$
or final $e$ to be zero. By (2),
$$
 \boxed{\displaystyle
      \sum (be-\gamma d)_+\ge pc m-o(m),
      \qquad \sum (\gamma d-be)_+\ge\gamma r(1-p)m-o(m).}      \tag{3}
$$
Indeed $w_J=(be-ad)_+$ and the active length in the prefix
is $(be-\gamma d)_+$. For the second bound use
$p(b-c)=\gamma(1-p)(1-r)$. Thus at least a fraction
$r-o(1)$ of the inactive length lies in runs with
$\gamma d>be$. At least a fraction $c/b-o(1)$ of the active
length lies in pairs with the opposite strict inequality.
Regular repetition of just one pair of these two lengths
cannot give the required extremal mask.

We prove a further test on the **size of the fluctuations**
of $C$ in §5, using (2) on partitions at random real levels.

## 2. Retaining both sumset bounds

We detail the extraction because passing to a substring can
lose a cyclic sumset estimate. In this proof $K S$ denotes
the set of sums of $K$ elements of $S$.

Apply [Binary §§2–4][bin] at (1), using bits. Its output
has a rate $u$ and
$p_*=(u-\beta(r))/(\gamma r)$ in $[0,1]$. The optimization in
[Binary §5][bin] has a unique maximizer on this branch.
Indeed the function
$$
 t\longmapsto t\left[h\!\left(\min(1/2,(1-r)/t)\right)-\gamma r\right]
$$
has derivative $1-\gamma r>0$ up through $2(1-r)$ and
derivative $-\log(1-(1-r)/t)-\gamma r$ thereafter.
The zero of the latter derivative is $p$. Thus
$$
                   p_*=p,\qquad u=p h(x).                       \tag{4}
$$

In the notation there, $I=P V$, with $|V|=m$,
$\gamma q_I=m+o(m)$ and $q_V=rm+o(m)$.
The cyclic set $\mathcal A$ at modulus $3^{q_I}$ has
$|K\mathcal A|\le 2^{pm+o(m)}$ for every fixed $K$.
The event $Z_I\in\mathcal A$ has probability $2^{-o(m)}$
or more in the original law. In this law
$$
 \begin{aligned}
   -\log\max\Pr(Z_I)&=p m+o(m),\\
   \log|\operatorname{supp}Z_V|&=p\gamma r m+o(m).
 \end{aligned}
$$
These are the regularity estimates for the corresponding
tuples at the chosen cuts there. Discard any residues in
$\mathcal A$ whose projection modulo $3^{q_V}$ has fewer than
$2^{p(1-\gamma r)m-\epsilon_m m}$ preimages in $\mathcal A$.
Indeed this projection is $Z_V$ on the event. The discarded
probability is at most $2^{-\epsilon_m m+o(m)}$, negligible
compared to the event when $\epsilon_m\downarrow0$ slowly.

One can now fix $Z_P$ while retaining
$2^{um+o(m)}$ words $V$, by the regular tuple bound for
$(Z_P,W_V)$ as in [Binary §4][bin].
For the resulting uniform law write $\mathcal D,\mathcal Z$
for the sets of its $D(V)$ and $Z(V)$ values. For each fixed $K$,
$$
           \log|K\mathcal D|\le p m+o(m),\qquad
           \log|K\mathcal Z|\le p\gamma r m+o(m).                 \tag{5}
$$
The first estimate follows as there by lifting from
$2^m Z_I-3^{q_V}Z_P\bmod3^{q_I}$ using the real bound
$D(V)\le 2^{m+o(m)}$. The second follows because each sum in
$K\mathcal Z$ has at least $2^{p(1-\gamma r)m-o(m)}$ lifts in
$K\mathcal A$. Fix any representation of the sum and vary
the lift of one summand. Here and throughout, sums in $\mathcal Z$
are cyclic and sums in $\mathcal D$ are ordinary integer sums.

## 3. Entropy equality forces long runs

Write $X_i=\Pr(V_i=1\mid V_{<i})$ and
$t_i=\mathbb E\min(X_i,1-X_i)$. By [Binary (10)][bin] and (5)
the fraction of dates with $t_i$ above any fixed positive
threshold has upper limit at most $p$. Use a threshold
tending to zero sufficiently slowly and call dates above
it active. The other dates contribute $o(m)$ entropy by
concavity. The tangent to $h$ at $x$ gives on active dates
$$
 \sum_{\rm active}\mathbb E h(X_i)
      \le h(x)\#\text{active}
             +h'(x)\sum_{\rm active}\mathbb E(X_i-x).
$$
Since $h'(x)<0$ and there are $(1-r)m+o(m)$ zeros in total,
the right side is bounded by
$$
   [h(x)+(1-x)h'(x)]\#\text{active}
                  -h'(x)(1-r)m+o(m)
               \le p h(x)m+o(m).
$$
The coefficient of the count is $-\log x>0$.
The left side is $p h(x)m+o(m)$ by the chain rule and (4).
Equality up to $o(m)$ therefore gives the active length,
the inactive zero bound and the active conditional bias
assertion by strict concavity. In particular flatness implies
$A(t)=pt+o(m)$ uniformly by taking expectations of the grades.

For a transition from active to inactive, group these two dates
as one pair. Keep all other dates as singletons. Take $K$
independent copies of $V$ and read the sum of the numerators
from the low bits up. At each group starting at position $j$,
condition on the whole preceding prefix in each copy. This
determines the lower bits and the incoming offset in the sum.
Up to this known offset, the least bit of each individual
contribution after division by $2^j$ equals $V_j$, by the
odd coefficient. This uses the fixed grade. Consequently
both for one-bit groups and for two-bit groups beginning at
an active date, the next group of digits of the sum has
conditional entropy approaching its full width on average
as $m\to\infty$ then $K\to\infty$.

To check the last assertion, for fixed $K$ the total over
active group starts of the probability some conditional bias
is outside $[1/4,3/4]$ is $o(m)$. For the remaining histories,
on the group of order two or four every nonconstant character
has expectation of absolute value bounded away from one on
each summand. Indeed both parities have probabilities at
least $1/4$. Equality in modulus one would require a single
character value on the support, impossible since opposite
parities differ by a unit. Compactness gives a uniform gap.
The $K$th power bound for convolution and finite Fourier
inversion give the assertion. By the chain rule, conditioning
on these prefixes only lowers the entropy estimate. Thus a
positive limiting fraction of active-to-inactive transitions
would contradict the first bound in (5). This proves the
switch count.

## 4. The trit cost on an arbitrary partition

We prove (2) first with integer cuts. In each $J=[l,u)$ let
$P_J$ be the prefix of length $\lceil w_J\rceil$ and $B_J$
the remaining part. We may prescribe the grades of both
parts of every interval and condition the uniform law
accordingly. The number of lists of grades is $2^{o(m)}$
by concavity, since the number of parts is $o(m)$.

We state the precision of this conditioning explicitly.
It is possible to retain all three properties
$$
 \begin{aligned}
 H(V)&=p h(x)m+o(m),\\
 \mathbb E\,\#\{\text{inactive zeros}\}&=o(m),\\
 \mathbb E\sum_J e_J(V)&=o(m),
 \end{aligned}                                                     \tag{6}
$$
where
$$
 e_J(V)=\max_{l\le t\le u}
     |(t-l)-\gamma(Q_t-Q_l)-(C(t)-C(l))|
$$
on integral $t$. Before conditioning the last estimate follows
from the bias assertions in §3 and the martingale differences
$V_i-X_i$. The expected maximum of their partial sums inside
one interval is $O(\sqrt{|J|})$ by the maximal inequality,
summable to $o(m)$. The last two nonnegative costs in (6)
therefore have sum $o(m)$ on average over grade lists, and
grade lists of probability below $2^{-\epsilon_m m}$ have
negligible total probability for $\epsilon_m\downarrow0$
slowly. Choose a list with both small costs and at least
this probability. Uniformity on the retained words gives the
first estimate in (6). The bounds (5) remain valid.

For a fixed $K$ take independent copies of this law.
In reverse interval order condition at each $J$ on all the
words in later intervals, then on the $K$ words in $P_J$.
Within $B_J$ read the letters forwards. For each copy this
ordering is a chain rule, so the entropy sum over active
dates is again $p h(x)m+o(m)$ by (6) and concavity at the
inactive dates. Hence the same active bias conclusion holds
in this new order by the tangent argument in §3. Different
copies are still conditionally independent given their
individual histories.

Use the trits of the sum of the $Z(V)$ modulo $3^q$,
in consecutive groups of $q_J$ trits from the low end,
where $q_J$ is the total grade in $J$. Given the later
words and the $P_J$ words, all earlier groups read in this
order are known and the current group is a known translate
of an invertible multiple of
$$
                 \sum_{v=1}^K D(B_J^{(v)})\pmod{3^{q_J}}.
$$
This follows by the concatenation formula for $D$, and the
power of two multiplying the tail is a unit.
The entropy cost of lifting these residues to ordinary sums
is $o(m)$ in total for fixed $K$. Indeed a term at date $t$
of a tail numerator has log size at most
$$
  \gamma q_J+(t-l)-\gamma(Q_t-Q_l)-\lceil w_J\rceil
                      \le\gamma q_J+ e_J(V).
$$
Thus the log of the number of lifts is at most
$O_K(1+\log(|J|+1))+\max_v e_J(V^{(v)})$ after specifying that
last error rounded up. The integer error itself costs
$O_K(1+\log(|J|+1))$ bits as it is $O(|J|)$.
Sum and use (6).

For the ordinary sum within each $B_J$, read its low binary
digits one at a time, conditioning also on preceding letters
in that tail for each copy. As in §3 the fixed grade gives
the odd coefficient. The active dates each contribute a
full bit in the limit, averaged as there. Combining the
trit and binary chain rules yields
$$
       \limsup_{m\to\infty}\frac{\sum_J\#\text{active in }B_J}{m}
                    \le p\gamma r ,
$$
by the second bound of (5), first fixing $K$, then letting
$K\to\infty$. As $c=1-\gamma r$, this proves (2). Rounding
each real cut to a nearest integer affects the total by
$o(m)$ by the Lipschitz bounds, merging empty pieces.

## 5. An excursion test at every growing scale

Put
$$
      R(t)=\max_{0\le s\le t} C(s),\qquad E(t)=R(t)-C(t)
$$
and extend $R$ constantly on either side of $[0,m]$.
Thus $E$ measures the depth below a previous maximum.
For **any** $h\to\infty$, $h=o(m)$ the mask in §1 satisfies
$$
 \boxed{\displaystyle
 \int_0^m E(t)[R(t)-R(t-h)]\,dt
   \le \frac12\int_0^m [R(t+h)-R(t)-ch]^2\,dt+o(mh^2).}        \tag{7}
$$

For example there cannot be scales $d\to\infty$, $d=o(m)$
with both of the following properties for fixed $B,\delta>0$.

* On every interval the discrepancy in active length from
  $p$ times length is at most $Bd$.
* A fraction at least $\delta$ of all dates lies in inactive
  runs of length at least $\delta d$.

In fact then $|R(t)-ct|\ll_B d$ and $E(t)\ll_B d$ on $[0,m]$,
with implicit constants also depending on $r$. Within an
inactive run $E$ grows at rate $a$, so
$\int_0^m E(t)\,dt\gg_\delta md$. Take $h=K d$ for a large
fixed $K$. Outside the initial $h$ dates,
$R(t)-R(t-h)\ge ch-O_B(d)$. Thus in (7) the left side is
$\gg_{r,\delta} K m d^2$ for $K$ sufficiently large, while
the right side is $O_{B,r}(m d^2)+o(m d^2)$, counting the
last $h$ dates separately. This is impossible.

**Proof of (7).** Let $L=R(m)=cm+o(m)$ and let $T(z)$ be
the first date at which $R=z$, $0\le z\le L$. For a spacing
$w\to\infty$, $w=o(m)$, partition $[0,L]$ at a grid of
step $w$ with uniform random phase in $[0,w)$. Include the
endpoints. Transfer the cuts to dates by $T$, then append
$m$ if necessary. All intervals have width $w_J$ from (2)
equal to their length in record coordinates, with the final
appended interval having width zero. For record endpoints
$z,z+w$ the contribution in (2) is
$$
            \frac{a w+C(T(z)+w)-z}{a+b}.
$$
The two possibly incomplete grid intervals contribute $O(w)$.
Averaging (2) over phase therefore gives
$$
    \int_0^{L-w}[C(T(z)+w)-z]\,dz
              \ \ge\ c L w-o(mw),
$$
using $(a+b)p-a=c$. Indeed the sum before averaging has
error $o(m)$ uniformly in phase, since the partition test
holds along any sequence. The grid average of the sum over
full intervals is $1/w$ times the indicated integral.

Extend $C$ constantly after $m$. Adding the last $w$ record
levels to the integral costs $O(w^2)$ by the Lipschitz
bound on $C$. Substitute $z=R(t)$, using $T(R(t))=t$ and
$R(t)=C(t)$ almost everywhere for the measure $R'(t)\,dt$.
We obtain, with $X_w(t)=R(t+w)-R(t)-cw$,
$$
 \int_0^m R'(t) E(t+w)\,dt
          \le \int_0^m R'(t)X_w(t)\,dt+o(mw).                    \tag{8}
$$
In the right integral we can replace $R'(t)$ by $R'(t+w)$
at cost $O(w^2)$ by integrating the time derivative of
$X_w^2/2$. Also
$\int_0^m X_w(t)\,dt=w(L-cm)+O(w^2)=o(mw)$.
The right side of (8) is therefore
$$
       \frac12\frac{d}{dw}\int_0^m X_w^2(t)\,dt + o(mw)
$$
for almost every $w$.

Integrate up to $h$. For $w\in[\sqrt h,h]$ the errors are
uniform by the sequence formulation of (2). On $[0,\sqrt h]$
the integrals in (8) are individually $O(mw)$ since $E(t)=0$
on record times and the functions are Lipschitz. On the
left use Fubini and omit the nonnegative term for $t+w>m$.
This gives (7).

**Scope.** These conditions apply to special families extracted from
equality.
They still permit inhomogeneity on nested scales. We have
neither established nor ruled out equality in (1). The
exclusion of ordinary positive cycles remains open.

[bin]: https://github.com/GettysburgResearch/collatz/blob/b1b011d240304efe80d87aa6547e15de7fcf023a/research/dec12_integral_orbits/independent/BINARY.md
