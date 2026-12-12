# The cost of a cut through the binary tree

**PROPOSED written results.** The exact finite and infinite stopping
identities below use just the ordinary shortcut. The evaluation of the
limits uses [TRIT_POISSON](TRIT_POISSON.md), with its stated inputs.
We determine an optimized asymptotic cost, including when the cost
is assessed only extremely close to zero.

Read binary digits from **least significant first** under fair sampling.
Use any bounded stopping time $\tau$, which amounts to cutting a finite
full binary tree at all its leaves. At a leaf of length t let
$r\in[0,2^t)$ be the represented integer. This leaf has probability
$2^{-t}$. Define
$$
  H_t(x)=2^t3^{-Q_t(x)} T^t x,\qquad
  u_t(r)=2^{-t}H_t(r),\qquad B_t(r)=
          \begin{cases}1/u_t(r),&r>0,\\0,&r=0.\end{cases}
$$
For every fixed positive x, $H_t(x)$ increases weakly to
$H(x)=x/U(x)$, allowing infinity. Indeed each odd departure
adds the relative factor $1+1/(3T^i x)$.
Write $F(x)=1/H(x)$ on positive x and set $F(0)=0$.
Take $A$ from TRIT_POISSON (2) with weight one on all escaping
components, so $\sum_{r\le X}F(r)=A\log X+O(1)$.
The question whether $A=0$ is the question whether there are
no escaping positive trajectories. Bounded nonstandard cycles
would not contribute.

## 1. The uniform law over stopping rules

For **all** such trees as $\mathbb E\tau\to\infty$,
$$
          \sum_{\text{leaves}} F(r)
                    =A\log 2\,\mathbb E\tau+o(\mathbb E\tau).
                                                                      \tag{1}
$$
In particular this sum depends to first order only on the entropy
of the leaf probabilities. The same holds for the signed
component weights of TRIT_POISSON with their own A.
In terms of the finite quantity B we have
$$
    \lim_{m\to\infty}
      \inf_{\substack{\tau\ {\rm bounded}\\ \mathbb E\tau\ge m}}
                   \frac{\mathbb E B_\tau}{\mathbb E\tau}
          =A\log 2 .                                                \tag{2}
$$
There is no prescribed upper depth in the infimum. The same limit
holds if one requires $\tau\ge m$ at every leaf.

To prove (1), associate to a vertex $(r,t)$ the cell
$$
           k=Q_t(r),\qquad x=T^t r,\qquad a=x+1,\qquad L=3^k.
$$
It satisfies $0\le x<L$. In fact the two children are obtained by
applying the shortcut to $x$ and to $x+L$, raising the level at
an odd departure. This follows inductively from the exact lift
$T^t(r+2^t v)=T^t r+3^{Q_t(r)}v$. Both children again satisfy
the representative requirement, since for $0\le z<2L$ the
even branch gives $Tz<L$ and the odd branch gives $Tz<3L$.
Thus fair extension is exactly the transition P of TRIT_POISSON.

Consequently the mean terminal level is $\frac12\mathbb E\tau$
and the mean of $R_k(a)$ there is $\nu A\,\mathbb E\tau$.
These identities follow by summing the conditional drifts over
the internal vertices. On every leaf
$$
            2^{-t}3^k F(T^t r)=F(r).
$$
Apply the uniform estimate (3) of TRIT_POISSON at the leaves.
The $o(k)$ there contributes at most
$\epsilon\mathbb E k+O_\epsilon(1)$ for every $\epsilon>0$.
We obtain (1) since $\nu+\frac12\log 3=\log 2$.

For clarity, if $\mathcal I$ denotes the internal vertices,
the sum on the left of (1) is exactly
$$
       \sum_{(r,t)\in\mathcal I} F(r+2^t).
$$
Expanding one leaf retains its old representative and adds precisely
$r+2^t$. Thus (1) also controls predictable inclusions of the next
representative, subject to always including the ancestors.

Each positive leaf costs $1/H_t(r)\ge F(r)$ after multiplication
by its probability. This gives one side of (2). For the other,
first read m bits. Continue at most h more bits, stopping at the
first added one among these extra bits. This is the first child
formed from $x+L$, and it has $u\ge1/2$, since
$T(x+L)\ge L/2$ at an even departure and
$T(x+L)\ge 3L/2$ at an odd one. Its total contribution to the
expectation is therefore at most two. On all remaining leaves
the m-bit representative is unchanged. Their total contribution
tends, as $h\to\infty$ for fixed m, to
$\sum_{0<r<2^m}F(r)$. The mean stopping time lies in $[m,m+2]$.
This proves (2).

## 2. The test arbitrarily close to zero

Fix any nondecreasing positive real sequence $W_t$ with
$W_t<2^{t-1}$ for all sufficiently large t. Define
$$
    J_m=\inf_{\substack{\tau\ {\rm bounded}\\\tau\ge m}}
            \mathbb E\!\left[B_\tau
                       1_{\,0<u_\tau\le 2^{-\tau}W_\tau}\right].
$$
For all sufficiently large m,
$$
 \boxed{\quad
 J_m=\sum_{\substack{1\le r<2^m\\ H_s(r)\le W_s\ \forall s\ge m}} F(r).
 \quad}                                                            \tag{3}
$$
In particular, if $W_m\to\infty$ at **any** rate subject to the
displayed assumptions, then
$$
                            J_m=A\log W_m+O(1).                     \tag{4}
$$
For example $W_t=2^{\delta t}$ with $0<\delta<1$ reads only a window
of width $2^{-(1-\delta)t}$. Even $W_t=\log(t+2)$ works.

For a lower bound in (3), every m-bit representative r determines
a unique terminal leaf by continuing with zeros until stopped.
These leaves are distinct. For each of the r in the sum this
leaf contributes at least $F(r)$. For the converse continue every
m-bit prefix until the first extra one or the first failure of
$H_s(r)\le W_s$, subject to a cap $m+h$. On either stopping
condition its cost is zero, because an extra one gives $u\ge1/2$.
The remaining leaves give (3) by letting h grow.

For an escaping x we have $x\le H(x)\le C_0 x$ for an absolute
constant by simple-segment packing. Thus (3) is between the
partial sums of F at $W_m/C_0$ and at $W_m$, giving (4).
For constant $W_t=W$ it is precisely
$\sum_{H(r)\le W}1/H(r)$ once $2^{m-1}>W$. At that fixed width
one may replace the infimum by the limit over ordinary deterministic
terminal depths tending to infinity. For signed windows and a moving
real scaling the calculation is different, as discussed in
[RAYS](RAYS.md).

These optimizations use an unresolved coefficient. In particular,
the cap h in the upper bounds is not estimated uniformly in m.
