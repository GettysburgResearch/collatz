# Exact first entrances after prescribing almost all the initial bits

**PROPOSED written consequences of PR 230,
[PAIR](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md)
and [FLOW](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md).**
These results use those written proofs and their named inputs.
Write $T(2n)=n$, $T(2n+1)=3n+2$, and $Q_j(x)$ for the number
of odd departures in the first j steps. For any set of positive
integers D put
$$
 R_D(x)=
   (T^s x,s,Q_s(x)),\qquad s=\min\{i\ge0:T^i x\in D\},
$$
with the single symbol $\partial$ for a miss. The clocks in this
record are **exact integers**. The first coordinate determines
the entire trajectory from entrance on.

Fix a finite set of primes S containing 2 and 3. Let $V\to\infty$,
let $a\le V^C$ be odd with part outside S equal to $V^{o(1)}$,
and take arbitrary integers $B\ge1$, $0\le r<a$. Use uniform v
in $\{0,\dots,V-1\}$, and let U be uniform on the integers in
$[B,B+aV)$. Suppose D, which may change with V, satisfies either

1. $|D|\le V^{1-\eta}$ for fixed $0<\eta<1$, with no restriction
   on target heights, or
2. D is any subset of the union of at most $V^c$ full forward
   trajectories, for fixed $0<c<1/40$.

Then, without restricting the location of the interval,
$$
 \boxed{\quad d_{\rm TV}\big(\mathcal L(R_D(B+r+av)),
                                  \mathcal L(R_D(U))\big)=o(1).\quad} \tag{1}
$$
In case 1 the exponent one is a genuine obstruction. Take $a=3$
and D equal to the progression of V starts. The chance of date-zero
entrance is one on the progression and $1/3$ on the full interval.

For the corresponding sharp source law, fix $0<\theta<1$. Take
**any prescribed class** modulo $P\le X^{1-\theta}$ on
$[X,2X)$ with the part of P outside S equal to $X^{o(1)}$.
Let V be the number of integers in that class. Use either of
the same two conditions on D. The first entrance record reduced
modulo m in both clocks has law at distance $o(1)$ in total
variation from $\pi_D^{(m)}$ of [HEAT](HEAT.md), for every
$m\le(\log X)^{1/6-\xi}$, fixed $0<\xi<1/6$. This further assertion
uses the inputs of HEAT as well. In particular one may prescribe
any binary parity prefix through $(1-\theta)\log_2 X$ dates.
Orthogonality here concerns every such class individually.
The conclusion is an absolute error on the whole probability law.

PR 230, FLOW (1) already compares fixed labels invariant above
a fixed bound against their natural means, and PAIR (1)
transfers all data after a deterministic late date. The additional
point is that a **first** hit is allowed to depend on the earlier
history, even for a growing family of sparse targets.

## 1. Counting possible early hits

Use natural logarithms for this proof. Write
$L=\log V$, $\nu=\log 2-(\log 3)/2$. Pass to any subsequence
with $\log a/L\to A$. Choose a small constant $\beta>0$ and set
$$
                 j=\left\lfloor\frac{A+\beta}{\nu}L\right\rfloor.
$$
We will take $\beta<\min(1/2,\eta)$ in case 1 and
$0<\beta<1-40c$ in case 2. By PAIR (1) the laws of
$(Q_j(x),T^j x)$ have TV distance $o(1)$ between the two
populations in (1). On either population write
$$
          T^i x=g_i x+b_i,\qquad g_i=3^{Q_i(x)}2^{-i}.
$$
Simultaneously for $0\le i\le j$, outside probability $o(1)$,
$$
        g_i=\exp(-\nu i+o(L)),\qquad 0\le b_i\le V^{o(1)}.           \tag{2}
$$
Indeed FLOW (first assertion) gives the grade estimate on each
fixed finite mesh of times $i/L$ in $[0,(A+\beta)/\nu]$.
For the full interval use log length $(1+A+o(1))L$ and unit
spacing. The upper time is strictly below the corresponding
endpoint for both laws. Rounding each date on the adjusted mesh
for the full interval costs $o(L)$ by the bounded increments.
Those increments also give the uniform grade estimate by making
the mesh finer. The uniform estimate for $b_i$ then follows from
$$
 b_i=\tfrac12\sum_{0\le h<i,\ T^h x\ {\rm odd}} g_i/g_{h+1},
$$
since every displayed ratio is $\le\exp(o(L))$. One may choose
deterministic vanishing tolerances in (2) by convergence in
probability.

At fixed i, fixed grade and fixed output y, the good x lie in
an interval of length $\le V^{o(1)}/g_i$. On the progression
their number divided by V is at most
$$
             \frac1V\left(1+\frac{V^{o(1)}}{a g_i}\right)
                      \le V^{-1+\beta+o(1)} .                     \tag{3}
$$
For the full interval use spacing one and divide by $aV$ for
the same bound. In case 1 sum (3) over D and $O(L^2)$ pairs
of date and grade. The result tends to zero.

For case 2 use the following translated version of the elementary
count in HEAT (10). For any full forward orbit O as a set and
**any** interval J of width $H\ge2$,
$$
                    |O\cap J|\ll H^{1-1/40}.                       \tag{4}
$$
Set $k=\lfloor\log_2 H\rfloor$. There are $O(H e^{-k/50})$
inputs with $Q_k>3k/5$ by the binary period and Hoeffding's
inequality. At each remaining grade q the image interval has
width at most
$$
           3^q 2^{-k}H+3^q\le 3\cdot 3^q.
$$
Here $b_k\le3^q$ follows by bounding the successive odd
contributions by $3^r/2$ with r later odd steps. Each image
allows at most two inputs from O, since $T^k$ is injective on
a simple orbit, or separately on the cycle and its strict
preperiod. Sum over the grades, using
$(3/5)\log_2 3<1-1/40$ and $1/(50\log 2)>1/40$.

Let F denote the stated union of full orbits. If x has hit D
by date j, then $T^j x\in F$. On (2) each fixed grade at j
restricts the output to an interval of width
$$
             aV g_j+ V^{o(1)}=V^{1-\beta+o(1)} .
$$
By (4) this gives at most $V^{c+(1-\beta)(1-1/40)+o(1)}$
possibilities in F. Sum (3) over these and the $O(L)$ grades
to bound the good probability of this event by
$V^{c-(1-\beta)/40+o(1)}=o(1)$.

Thus on both populations with probability $1-o(1)$ the full
record $R_D(x)$ is recovered from $(Q_j(x),T^j x)$. Apply
$R_D$ at the terminal state and add j and $Q_j(x)$ to the
two clocks on a hit, retaining the miss symbol otherwise.
Contraction of TV and the comparison at j prove (1). Since
every sequence has such a subsequence, the conclusion holds
without a limit assumption on $\log a/L$.

## 2. After prescribing the binary prefix

Write $P=2^k d$ with d odd and let $x_0$ be the first source
in the prescribed class on $[X,2X)$. All $x=x_0+Pv$ have the
same first k departure bits, hence a common grade $q_0$ at k.
Every earlier state is an injective affine function of v and
$$
      T^k x=B+av,\quad B=T^k x_0,\quad a=3^{q_0}d .
$$
Here $V=X/P+O(1)\gg X^\theta$, so a has the required smoothness
and size in powers of V. In case 1, hits before k cost at most
$k|D|/V=o(1)$ by injectivity. In case 2, take the j of §1
on the shifted population. Even a hit **before** k forces
$T^{k+j}x\in F$, already an event of probability $o(1)$
by that section.

It follows that the exact law of $R_D(x)$ is within $o(1)$
of the law of $R_D(U)$ with $(k,q_0)$ added to the two clocks
on hits, where U is uniform on $[B,B+aV)$. One may equivalently
take U uniform on $[Y,2Y)$ with
$Y=3^{q_0}2^{-k} X$. In fact $B=Y+O(a)$ and $aV=Y+O(a)$
by the intercept bound.

We have $Y\asymp aV\gg X^\theta$ and $\log Y\asymp\log X$.
Case 1 gives $|D|\le Y^{1-\eta/2}$ for large X. In case 2
we may increase c slightly while retaining $c<1/40$, then use
that amended exponent for the number of orbits at scale Y.
Thus HEAT (2) with any fixed $\delta>0$ applies on $[Y,2Y)$
after reducing the clocks modulo m. The deterministic shift
of the two clocks preserves $\pi_D^{(m)}$. This proves the
assertion for prescribed classes. The parity bijection between
length k words and classes modulo $2^k$ gives the prefix claim.

## 3. Scope and checks

[Restart.lean](Restart.lean) proves the exact binary lift,
the first entrance identity for arbitrary targets, and safety
by a forward closed cover. Its first entrance function uses
the actual least visit over all time, with a separate option
for a miss. [check_restart.py](check_restart.py) checks 211,486
finite restart examples including 56,420 misses, 759 closure
tests and 32,764 prefix lifts. The asymptotics and the analytic
inputs in FLOW and PAIR are outside those checks. No estimate
on an individual unaveraged progression element is asserted.
