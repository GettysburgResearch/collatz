# A change of exponent for close real intercepts at equal grade

**Explore · PROPOSED.** This counts pairs of finite words whose
real affine offsets are within one of each other. We obtain the
exponential rate and the power of length on both sides of a
transition, including the bias $3/4$ in [Moment][mom]. The fixed odd-depth form is (8). The proof
uses elementary one-dimensional estimates and does not assume
any asymptotic property of individual Collatz trajectories. It
does not control the corresponding exceptional trit residues.

## 1. Definitions and result

For a length-$n$ binary word $w=(b_1,\ldots,b_n)$ write
$q_j=\sum_{i\le j}b_i$, $q=q_n$. Use the maps
$L_b(z)=(3^b z+b)/2$, composing with the first letter outermost.
Set
$$
      R_w=L_{b_1}\cdots L_{b_n}(0)=D_w/2^n,\qquad D_w\in\mathbb Z.
$$
This word is in reverse shortcut order. For $0<p\le3/4$ put
$$
 \begin{aligned}
  P_{p,n}(h)&=
   \sum_{\substack{w,v:\ q(w)=q(v)=q\\D_v-D_w=h}}
                   p^q(1-p)^{n-q},\\
  U_{p,n}&=2^{-n}\sum_{|h|\le2^n}P_{p,n}(h).
 \end{aligned}
$$
The first sum runs over ordered pairs with their common $q$
varying. Thus $U_{p,n}$ is the probability of matching grade
and $|R_v-R_w|\le1$ for independent words, one at bias $p$
and one fair. For $p<\log_3 2$, $P_{p,n}(h)$ is also the overlap
of the infinite joint law with its dyadic translate $h/2^n$
by [SharpTranslations][sharp] (1) and [BiasedShifts][biased] §5.
We use only its finite meaning here.

Write
$$
 \begin{aligned}
 L&=\log2,\quad D=\log3,\quad r=L/D,\quad
     p_c=\frac{r^2}{r^2+(1-r)^2}=0.7450559\ldots,\\
 h_0(v)&=-v\log v-(1-v)\log(1-v),\\
 F_p(v)&=2h_0(v)+v\log p+(1-v)\log(1-p)-L,\qquad
 \rho_p=\tfrac12+\sqrt{p(1-p)} .
 \end{aligned}
$$
The conclusion at fixed bias is
$$
 \boxed{
 U_{p,n}\asymp_p
 \begin{cases}
    n^{-1/2}\rho_p^n, & 0<p<p_c,\\
    n^{-3/2}\rho_p^n, & p=p_c,\\
    n^{-3}e^{n F_p(r)}, &p_c<p\le3/4 .
 \end{cases}}                                                     \tag{1}
$$
The unrestricted maximizer of $F_p$ is
$v_p=\sqrt p/(\sqrt p+\sqrt{1-p})$, with value $\log\rho_p$.
It crosses $r$ at $p_c$. At $p=3/4$ the answer simplifies to
$$
             U_{3/4,n}\asymp n^{-3}e^{-2n(L-h_0(r))},            \tag{2}
$$
since $rD=L$. Here $2(L-h_0(r))=0.06937637\ldots$.
In particular at $3/4$, imposing the unit real window costs a
strict exponential factor even after the grades match.

## 2. Changing the reference probability

At any reference bias $s\in(0,1)$, let $w,v$ be independent
words of that bias. On the event $q(w)=q(v)=q$, the ratio of
the original weight to this reference probability is
$$
 \exp\{n F_p(s)+(q-ns)(\log(p/(1-p))-2\log(s/(1-s)))\}.           \tag{3}
$$
At $s=v_p$ the linear term vanishes. If $p<p_c$ then $s<r$.
At this bias $R_w$ has uniformly bounded small positive moment
because the multiplier has negative mean logarithm, by
subadditivity and geometric summation. Thus a fixed positive
fraction of words have $R_w\le C_p$ and $|q-ns|\le C_p\sqrt n$
for a large enough constant. Partition these words by $q$ and
by unit intervals for $R_w$. The sum of squared masses of the
$O_p(\sqrt n)$ parts is $\gg_p1/\sqrt n$. Conversely the maximum
binomial atom gives an upper bound $O_p(1/\sqrt n)$ even without
a real restriction. This proves the first line of (1).

For the rest use $s=r$. Put
$$
    E_j=Dq_j-Lj,\qquad z=E_n,\qquad
    b=\frac{\log(p/(1-p))-2\log(r/(1-r))}{D}.
$$
The last factor in (3) is $e^{bz}$, where $b=0$ at $p=p_c$ and
$$
  0<b\le0.024\quad (p_c<p\le3/4),\qquad
  c_*=-\tfrac12\log(1-r(1-r))>0.132.                            \tag{4}
$$
Only $b<c_*$ matters. These inequalities follow for example
by enclosing $\log2,\log3$ to seven places with the geometric
series for $\log((1+x)/(1-x))$. The increments of $E$ under
the new reference are independent, bounded and centered.
Write $M=\max_{0\le j\le n}E_j$. We have
$$
                         R_w=\tfrac12\sum_{i=1}^n b_i e^{E_{i-1}}.
$$

## 3. Barrier estimates

For $m\ge0$ and any possible $z\le m$ we will use
$$
 \begin{aligned}
   \Pr(M\le m)&\ll(1+m)(n+1)^{-1/2},\\
   \Pr(M\le m,\ E_n=z)&\ll(1+m)(1+m-z)(n+1)^{-3/2}.              \tag{5}
 \end{aligned}
$$
For the first bound assume $0\le m\le\sqrt n$, the other cases
being immediate. Stop at the first exit from $[-\sqrt n,m]$.
This has finite mean for each fixed $n,m$, for example by
using a long string of negative increments. Bounded overshoots
and the zero-mean martingale give lower-exit probability
$O((1+m)/\sqrt n)$. Stopping the square minus variance times
date gives expected exit time $O((1+m)\sqrt n)$. These two
bounds and Markov's inequality suffice. The same proof works
for the reflected process. For the second line split into
thirds. The first third stays under $m$ and the reversed,
negated last third stays under $m-z$. Conditional on those
two parts the independent middle segment must realize one
prescribed endpoint, at probability $O((n+1)^{-1/2})$ by the
binomial bound. This proves (5), with bounded lengths absorbed
in the constants.

## 4. A real window at a large maximum

The key estimate, uniform over the position of an interval $I$
of length two, integer $m\ge0$ and possible endpoint $z$, is
$$
 \Pr(m\le M<m+1,\ E_n=z,\ R_w\in I)
   \ll (n+1)^{-3/2}(1+m)^3(1+m+|z|)\,e^{-c_*m}.                 \tag{6}
$$
Group bits in disjoint consecutive pairs, leaving a possible
final singleton. At the even boundaries the values of $E$ depend
only on the pair counts, with upward steps at most $2(D-L)<1$.
For each level $2j+2$, $1\le j\le J=\max(0,\lfloor(m-4)/2\rfloor)$,
select the first pair **starting** at an even boundary whose
$E$ is at least $2j+2$. Such a pair exists on $M\ge m$, since
a maximum occurs within two steps of a starting boundary and
each upward increment is less than one. For bounded $m$ with
no selections the ordinary barrier bound suffices. Selected
pairs are distinct, and the selection is predictable before
reading each pair. Their starting log multipliers are in
$[2j+2,2j+3)$.

Reveal all pair counts, the singleton, and all unselected
orientations. At each selected mixed pair the two possible
orientations are independently fair. The change in $R_w$
on switching one orientation is $e^{E_i}/4$, with $i$ its
starting boundary, by comparing $L_0 L_1$ and $L_1 L_0$.
All later weights are unchanged. The consecutive changes
increase by a factor at least $e$, with first change at
least $e^4/4$. Hence different configurations give offsets
separated by more than two, by subtracting the sum of smaller
changes from the largest differing one. At most one configuration
can work. If $B$ selected pairs are mixed this costs $2^{-B}$
in conditional probability.

Retain only the endpoint and the condition that the even
boundary maximum is at most $m+1$, together with completion
of all selections. These tests do not see the mixed orientations.
At every selected pair multiply its count law by $1/2$ on a
mixed count and by one otherwise, then normalize. The normalizer
is $a=1-r(1-r)$. Since the selections are predictable, on
completed paths the weighting $2^{-B}$ gives exactly $a^J$
times the new probability. Formally one can use the same rule
on paths with fewer selections and then restrict to those with
$J$. We have $a^J\ll e^{-c_*m}$.

Couple the modified process to an ordinary iid reference word
by using independent replacements of the selected pairs with
their modified law. Whether to replace a pair depends only on
the preceding modified pairs. At most $2J$ letters change, so
every partial log multiplier changes by at most $2JD$.
Consequently the unmodified reference process satisfies
$M\le m+2+2JD$ and its endpoint lies within $2JD$ of $z$.
There are $O(1+m)$ possible endpoints there, since the lattice
spacing at a fixed date is $D$. Apply (5) and multiply by
$a^J$ to obtain (6).

## 5. Summing the two paths

Take the path with the larger maximum as $w$, paying a factor
of two, and let $m=\lfloor M(w)\rfloor$. Given the other
path $v$, apply (6) at $z=E_n(v)$ to the interval centered
at $R_v$. The other path must have maximum $\le m+1$.
If $b>0$, (5) applied to that path bounds the resulting
probability after weighting by $e^{bz}$ by
$$
   \ll (n+1)^{-3}
     \sum_{m\ge0} (1+m)^4 e^{-c_*m}
      \sum_{z\le m+1}(1+m+|z|)^2 e^{bz}
   \ll_p (n+1)^{-3}.
$$
Here and below $z$ runs over the possible endpoints at date
$n$, spaced by $D$. The final sum converges by (4).

If $b=0$ instead sum over $v$ using
$$
     \mathbb E[(1+m+|E_n|){\bf1}_{M\le m+1}]\ll1+m.
$$
Indeed stop the centered process at the first crossing of $m+1$
or at date $n$. The stopped contribution on crossing is bounded
by $m+2$, and on survival the positive part of $E_n$ is at most
$m+1$. The zero expectation bounds the negative part as well.
With (6) this gives $O((n+1)^{-3/2})$ after summing $m$.
Multiplying by the constant in (3) proves the upper estimates
in (1).

## 6. Matching lower bounds

At $z\in[-D,0]$ given by $q=\lfloor rn\rfloor$, the event
$M\le0,\ E_n=z$ has probability $\gg n^{-3/2}$. Indeed rotations
after a maximum give at least a fraction $1/n$ of all words
of that grade staying nonpositive, and the grade has probability
$\gg1/\sqrt n$. We also have
$$
           \mathbb E[R_w{\bf1}_{M\le0,\ E_n=z}]\ll n^{-3/2}.     \tag{7}
$$
To verify this, split at $j=0,\ldots,n-1$ in the sum for $R_w$.
Given $E_j=y\le0$, the first segment ends under barrier zero,
and the second has barrier $-y$ and desired increment $z-y$.
By (5) the contribution at this $j,y$ is bounded by
$$
               \frac{C e^y(1+|y|)^2}
                    {(j+1)^{3/2}(n-j+1)^{3/2}} .
$$
Sum first over $y$, then $j$. This proves (7). A sufficiently
large fixed $C'$ thus retains probability $\gg n^{-3/2}$ at
this grade with $R_w\le C'$. Pairing in the same unit interval
by Cauchy–Schwarz gives probability $\gg n^{-3}$, with $e^{bz}$
bounded below. This proves the lower bound for $b>0$.

For $b=0$ use all grades with $-2\sqrt n\le z\le-\sqrt n$.
At each such grade the fraction of rotations staying nonpositive
is at least $|z|/(Ln)$. To see this, repeat the word periodically
and extend the sums by $E_{j+n}=E_j+z$. The future supremum
$U_j=\max_{t\ge j}E_t$ drops by $|z|$ over a period, by at
most $L$ at each step, and a strict drop forces $E_j=U_j$.
Every such $j$ gives a good rotation. Consequently the probability
of the retained grades and $M\le0$ is $\gg n^{-1/2}$ by the
central binomial estimates. Here the analogue of (7) with no
endpoint restriction is $O(n^{-1/2})$. In the same proof apply
the first line of (5) to the second segment, giving a denominator
$(j+1)^{3/2}(n-j+1)^{1/2}$. Thus $R_w\le C'$ again retains a
fixed positive fraction. Pair by grade and unit interval, now
in $O(\sqrt n)$ parts, giving probability $\gg n^{-3/2}$.
This completes (1).

In all three regimes the same two-sided orders hold if the
sum defining $U_{p,n}$ is restricted to **odd** $h$. For the
lower bound carry out the corresponding construction at length
$n-2$ in intervals of width $1/2$, retaining only endpoints
$z\le0$. This is already built into the critical constructions,
and in the first regime follows automatically in the central
grade window at negative drift for large $n$. Append $01$ and
$10$ to the two words respectively. The grades still match,
the change in the real difference has magnitude $e^z/4\le1/4$,
and the last bits now force an odd difference of numerators.
The probability cost is a fixed positive factor.

## 7. Exact odd depth for one critical and one fair word

Take independent words of exactly $d$ gaps, the first having
independent probabilities $3\cdot4^{-g}$ and the second $2^{-g}$.
Let $S_d,S'_d$ be the total costs and let
$$
            Z_d=\sum_{i=1}^d 3^{i-1}2^{-S_i}
$$
and $Z'_d$ be their real offsets. With $\gamma=D/L$ and
$H(v)=v\log v-(v-1)\log(v-1)$ define
$$
                    \mathcal C_d=\{S_d=S'_d,\ |Z_d-Z'_d|\le1\}.
$$
We obtain
$$
          \boxed{\Pr(\mathcal C_d)
            \asymp d^{-3}\exp\{-2d(D-H(\gamma))\}.}              \tag{8}
$$
Moreover conditionally on this event the common total differs
from $\gamma d$ by $O(1)$ in probability, with a uniform
exponential tail. Both maximum partial log multipliers $M$
satisfy the same bound.

Indeed a gap word of cost $n$ is an $n$-bit word of grade $d$
ending in a one, with each gap given by zeros then one.
The weights on these words are exactly the binary masses used
in (2), with no normalization. Sum the calculation of §§4–5
over all $n\ge d$ at fixed $q=d$, relaxing the terminal
bit restriction for the upper bound. With $z=Dd-Ln$ and
$\Delta=L-h_0(r)$ the weight in (3) becomes
$$
   e^{-2n\Delta+bz}
       =e^{-2d(D-H(\gamma))}\,
                        \exp\{(b+2\Delta/L)z\}.
$$
Here $\gamma h_0(r)=H(\gamma)$ and $0<b+2\Delta/L<c_*$.
For the last inequality, $x=2r-1<0.262$ gives
$$
  \Delta=\sum_{j\ge1}\frac{x^{2j}}{2j(2j-1)}
           \le x^2/2+x^4/(12(1-x^2))<0.035,
$$
so $L>2/3$ and (4) suffice.

For each $n$ replace $(n+1)^{-3}$ in §5 by $d^{-3}$.
As $n$ varies, $z$ now lies on a lattice of spacing $L$.
With the coefficient $b+2\Delta/L$ in place of $b$ the same
double sum is finite. We can even multiply by
$e^{c(m+|z|)}$ for sufficiently small fixed $c>0$, giving the
tail claims once the lower bound holds.

For that bound take $n=\lceil\gamma d\rceil$, use the first
construction of §6 on the first $n-1$ bits at grade $d-1$, then
append one to each word. The shorter endpoint is
$z-(D-L)\in[-D,0]$. The proof of (7) and the rotation argument
apply without change in that interval. Adding the same final
bit at equal grade adds the same real amount to the two offsets,
and costs only a constant factor. This proves (8).

## 8. Relation to the critical moment

At $p=3/4$ the weight of the first word is $3^q4^{-n}$, as
for a specified inverse gap word in [Moment][mom] when the
number of ones is $q$ and the total is $n$. The event here
requires a second independent word with exactly the same
counts. It tests real closeness and does not require closeness
to a fixed trit residue. The upper estimate (2) is therefore
compatible with a single anomalous word of large trit weight.
In particular it gives no decay of the ordinary second moment.

## 9. Finite checks

Run [check_real_collision.py](check_real_collision.py) with Python 3.
It checks the numerical margins (4) by rational arithmetic, the
exact spacing of $1024$ mixed-pair configurations on one word
pattern and the rotation count on all $6423$ negative-endpoint
words through twelve bits. The spacing example uses decimal
thresholds to choose positions, then integer arithmetic to check
the differences. These finite tests concern local ingredients.

[sharp]: SharpTranslations.md
[biased]: BiasedShifts.md
[mom]: ../../eliminate/Moment.md
