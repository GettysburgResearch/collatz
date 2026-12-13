# Translated large deviations near the fair bias

**PROPOSED written theorem.** Let $T$ be the shortcut Collatz
map, $q_j(x)$ the number of odd departures in j steps, and
$\gamma=\log_2 3,\ \alpha=1/\gamma$. Logs are binary.
Write $H_2$ for binary entropy and $\kappa(p)=1-H_2(p)$.
We consider the **worst translation** of a starting interval
of length $2^L$. The large-deviation exponent at any fixed
proportional time **strictly below $2L$** has the same terms
through degree six in the deviation as a binomial count.
At $2L$ we get the same leading quadratic term.

Inputs are the classical S-adic Subspace Theorem, including
its use in [BALANCE](BALANCE.md), and the proposed terminal
parity bounds [TERMINAL (6)](../trace/TERMINAL.md)
and [MASS (1)](../trace/MASS.md) with their dependencies.
We use the propagation argument of [SIXTH](SIXTH.md).
None of the numerical Fourier certificates are needed here.

## 1. Results

Fix $1<\rho<2$ and a bounded number of time intervals
partitioning $[0,N)$, where $L\le N\le\rho L$. Write
$n_j,h_j(x)$ for their respective lengths and grades.
Choose biases $p_j$ and $u=\max_j|p_j-1/2|$ sufficiently
small, with the biases fixed as L grows. For every
$\epsilon>0$ we have
$$
 1\le\sup_I 2^{-L}\sum_{x\in I}
   \prod_j(2p_j)^{h_j(x)}(2-2p_j)^{n_j-h_j(x)}
      \le 2^{O_{\rho,\epsilon}(u^{7-\epsilon}L)+o(L)} .          \tag{1}
$$
I ranges over intervals of $2^L$ consecutive positive
integers. As throughout, the fixed bound on the number
of intervals is allowed in the constants. In particular
if $h_j$ is prescribed to equal the nearest integer to
$p_j n_j$, the log of the supremum of the count differs
from
$$
                         L-\sum_j n_j\kappa(p_j)                 \tag{2}
$$
by at most $O_{\rho,\epsilon}(u^{7-\epsilon}L)+o(L)$.
One can also impose the corresponding one-sided tails,
using $\ge$ above $1/2$ and $\le$ below, with integer
rounding and either side at $1/2$.

At $N=2L$ let $p=1/2\pm u$ for small fixed $u>0$. Demand
the single count $q_N$ to be the nearest integer to $pN$
or impose its corresponding one-sided tail. Then
$$
    \log\sup_I\#\{x\in I:\text{demand holds}\}
      = L-N\kappa(p)+O_\epsilon(u^{17/6-\epsilon}L)+o(L).        \tag{3}
$$
In (1)–(3) first let L grow at fixed biases, then take
the biases to $1/2$. There is no claim of an effective
remainder for a prescribed rate $u=u(L)\to0$.
All upper bounds hold uniformly in I. Lower bounds are
for the supremum.

Indeed the full parity period of length $2^N$ has exactly
one copy of every word. This follows by the parity bijection
in [PROFILE §1](PROFILE.md). Averaging over a partition of
that period into intervals I proves the lower bound in (1)
and the count lower bounds up to $O(\log(2N))$ by binomial
estimates. To deduce the upper count statement of (2) from
(1), each word in the event has weight at least
$2^{\sum_j n_j\kappa(p_j)-O(1)}$.

## 2. A small-bias estimate for the primitive fourth moment

For $\mu_r$ of [MOMENTS](MOMENTS.md) at bias p write
$F_{r,p}$ for its unnormalized Fourier transform. We show
for $r\ge2$ and $|p-1/2|\le r^{-1/2}$ with
$|p-1/2|\le1/10$ that
$$
        T_r(p)=\sum_{t\ {\rm odd}\bmod 2^r}|F_{r,p}(t)|^4
              \ll_\epsilon |p-1/2|^4 r^{-3/2+\epsilon}.           \tag{4}
$$
Put $n=r-1$ and use the grade contributions $M_{n,q}(h)$
of TERMINAL. For odd t,
$$
 F_{r,p}(t)=(1-2p)
     \sum_q (2p)^q(2-2p)^{n-q} M_{n,q}(-t).
$$
Indeed after n original bits the two starting residues
modulo $2^r$ differ by $2^n$ and have opposite last
parities. The one with last parity zero is
$-3^{-q}D\bmod2^r$ with D the intercept. The identity
follows from [TERMINAL (3)](../trace/TERMINAL.md).

We first record
$$
          \sum_h\left(\sum_q |M_{n,q}(h)|\right)^4
                         \ll_\epsilon n^{-3/2+\epsilon}.          \tag{5}
$$
Take $m_h=\max_q|M_{n,q}(h)|$. The terms with
$m_h<n^{-3}$ contribute $O(n^{-3})$ by bounding two
powers by $O(n^{-4})$ together and using
$\sum_h(\sum_q|M_{n,q}(h)|)^2\le n+1$ from Parseval.
Otherwise $\sum_q|M_{n,q}(h)|\ll_\eta n^\eta m_h$
for any $\eta>0$. Indeed retain grades within $n^\eta$
of a maximizing grade and use arbitrary polynomial decay
in the distance from [TERMINAL (6)](../trace/TERMINAL.md)
on the rest. Also $m_h\ll n^{-1/2}$, and
[MASS (1)](../trace/MASS.md) with $a=n^{-5/2}$ gives
$\sum_{h:\,m_h\ge n^{-3}}m_h^2\ll_\eta n^{-1/2+\eta}$.
Taking $\eta$ sufficiently small proves (5).

On $|q-n/2|\le C\sqrt{n\log(2n)}$ the extra weight
$w_q=(2p)^q(2-2p)^{n-q}$ is $n^{o(1)}$ for fixed C.
The rest is negligible even in the second norm, since
$$
      \sum_h |M_{n,q}(h)|^2=2^{-n}\binom nq
$$
and $w_q^2 2^{-n}\binom nq$ is the mass of a binomial
law of parameter $p^2/(p^2+(1-p)^2)=1/2+O(n^{-1/2})$
times $[1+(2p-1)^2]^n=O(1)$. Choose C large, apply
a binomial tail bound and sum over at most $n+1$
grades by Cauchy–Schwarz. The squared norm of the
discarded sum is then $O(n^{-10})$. Combining the
two ranges with (5) proves (4).

## 3. The transfer for fixed moment order

Take $k\ge2$ integral. For $u>0$ and all $p$ in
$|p-1/2|\le u$ use
$$
          r=\lfloor 1/(ku^2)\rfloor,\qquad
    \lambda=1+\binom{k}{2}T_r(p)[1+(2p-1)^2]^{r(k-2)} .
$$
Assume $u$ small, $r\ge2$. The proof of
[SIXTH (2)–(5)](SIXTH.md) works unchanged at this p,
since it uses only the binary product structure and unit
multipliers. In particular
$\sum_x Q_n(x)^k\ll_{p,k,r}2^{-(k-1)n}\lambda^n$
for $Q_n=\mu_n*\check\mu_n$.
The power of $1+(2p-1)^2$ in the displayed definition
of $\lambda$ is bounded by an absolute constant. Thus
$$
 \frac{\log\lambda}{2k}
        \ll_\eta k u^4 r^{-3/2+\eta}
        \ll_\eta k^{5/2} u^{7-2\eta}
                  \qquad(0<\eta<1).                            \tag{6}
$$

To prove (1), take k fixed with $c=1/k<2/\rho-1$.
Use [BALANCE §§1–3](BALANCE.md) with arbitrary small
mesh bound $\delta L$, respecting the given time cuts
before also splitting at minima. The proof there uses
$N=\lfloor41L/25\rfloor$ only in evaluating the final
capacity. Before substituting that value, (12) reads
$$
  -m+\sum_i p_i'
       +\tfrac12\left(\sum_i c_i l_i-(2L-N)\right)_+
       +3\delta L+o(L),\qquad m=N-L .                            \tag{7}
$$
Here $p_i'$ are local prices for the **log count**,
with local lengths $l_i$, grades $a_i$, rises $R_i$,
and reciprocal norm exponents $c_i$. This argument also
works if m is small because the trivial bin count gives
(2) of BALANCE when $m=o(L)$.

Consider a piece within interval j, write $p=p_j$ and
$x=a_i/l_i$. The price corresponding to the target
weight is
$$
                l_i A_p(x),\qquad
             A_p(x)=-x\log p-(1-x)\log(1-p).
$$
We bound each price plus $\frac12(c_i-(2/\rho-1))_+l_i$
against this reference. Only the following cases occur.

* For $\alpha/2\le x\le\alpha$ we have $R_i=0$.
  Take $c_i=c$ and [BALANCE (5)](BALANCE.md) at p
  with (6). The cost above the reference is
  $O_{k,\epsilon}(u^{7-\epsilon} l_i)$.
* For $x>\alpha$, take $c_i=c$ and use the trivial
  norm bound $\|P_i\|_{1/c}\le W^{1+c}$ on ordered
  difference counts for a word list of size W, by
  [BALANCE (7)](BALANCE.md). Here $l_i+R_i=\gamma a_i$,
  so a valid price per unit length is
  $$
        \tfrac12\big[(1+c)H_2(x)+(1-c)\gamma x\big].
  $$
  This is bounded away from one for fixed c. Indeed
  $H_2(x)+\gamma x\le 2$ by the tangent at $3/4$,
  and $H_2(x)\le H_2(\alpha)<1$. Consequently this
  price is below $A_p(x)$ for all sufficiently small u.
* For $x<\alpha/2$ use [BALANCE (7)](BALANCE.md)
  with $c_i=1-2\gamma x$. The price per unit
  length **including even $c_i/2$** is
  $1/2+(1-\gamma x)H_2(x)$, uniformly below one by
  the strict quadratic comparison in BALANCE §4.
  This again suffices.

All choices satisfy [BALANCE (4)](BALANCE.md). Thus
(7) is bounded by
$-m+\sum_i l_i A_{p_j}(x_i)+O_{\rho,\epsilon}(u^{7-\epsilon}L)
+3\delta L+o(L)$, using the enclosing j for each i.
Multiplying by the word weights adds
$N-\sum_i l_i A_{p_j}(x_i)$ and division by $2^L$
subtracts L. The polynomially many classes have no effect.
Let $\delta$ tend to zero. This proves (1), also immediate
when $u=0$.


## 4. Reaching twice the initial length

At $N=2L$ there is no fixed spare capacity $2L-N$ in (7).
We remove a short initial segment to create a small amount
of it. To control the cost we make all interior cuts at
successive record minima. In this section u is fixed and
sufficiently small, and L is sufficiently large depending
on u. Set
$$
             H=\lceil10^5u^2 L\rceil,\qquad
             J=\lceil u^{5/3}L\rceil .
$$
In particular $H=o_{u\to0}(J)$ in the stated order of
limits.

Call t a record date when
$\Delta(t)=\gamma q_t-t$ is a minimum through t, allowing
zero. Write $D=-\Delta(t)\ge0$. At fixed t and grade,
$$
                     T^t x=2^{-D}x+O(t) .                       \tag{8}
$$
Indeed every individual additive term in the affine
formula is bounded by one, since the multiplier on each
suffix is at most one. If $L-D\ge .2L$, outputs from
I thus lie in an interval of length at most $2^{L-D+2}$
and have multiplicity at most $O((t+1)2^D)$ by solving (8)
for x, with constants independent of the translate.

Except for $O(2^{L-10u^2L})$ starts, at every such record
date $t\le N-H$ all following lengths $a\in[.04H,H]$
have grade fraction in $[.4,.6]$. To see this, at fixed
t and grade cover the output interval by full parity
periods of length $2^a$, including the final partial
one. This costs at most a constant in the bound since
$H<.1L$. The fraction removed per period is at most
$2\exp(-.02a)$ by Hoeffding's inequality. Multiply by
the multiplicity and sum over the polynomially many
parameters. The choice of H gives the asserted slack.

Starting at zero, move to any minimum over the next H
steps, including the current date, until less than H
steps remain. Each step of this construction moves by
at least $.04H$, since after H dates the drop is at
least $(1-.6\gamma)H>.04H$ and the drop per date is at
most one. Thus each new record segment has grade
fraction at least $.4$. Inductively $q_t\ge.4t$ at
the records reached, so $L-D\ge L-(1-.4\gamma)2L>.2L$
throughout, justifying the preceding estimates.
For fixed u there are boundedly many resulting segments.

Let t be the first of these record dates at or after J,
so $J\le t\le J+H$, and b the last one, $N-H<b\le N$.
We may also assume
$$
                   |q_t-t/2|\le 10u^{11/6}L .
$$
Indeed t is at most $2J<L$ and the full parity period
bound applies on I. Hoeffding's inequality and a sum over
the possible t cost $O(2^{L-10u^2L})$ exceptions.
In each class with positions and grades fixed, apply
(8) at t, and choose an integer $K=L-D+O(1)$ with all
outputs in an interval of length $2^K$. The remaining
duration $n=b-t$ satisfies
$$
                2K-n\ge -t+2\gamma q_t+O(1)> J/2               \tag{9}
$$
for u sufficiently small. Here K and n are both comparable
to L, and $n>K$.

Use the record segments from t to b as pieces. They
all have $R_i=0$. Use (5) of BALANCE at bias p with
$$
                    k=\lceil16u^{-5/3}\rceil
$$
and (6) of this note. Thus the excess per unit length
over $A_p(x)$ is $O_\epsilon(u^{17/6-\epsilon})$.
There is one modification at the beginning. For the
first pieces up through total length at least $4H$
and less than or equal to $5H$, take $c_i=1$ and price
$l_i A_p(x_i)$. This works since the list size is at
most $2^{l_i A_p(x_i)}$ by summing Bernoulli probabilities.
Consequently
$$
                       \sum_i c_i l_i\le5H+n/k<J/4
$$
for u sufficiently small.

We verify why no error of order H is needed in (7).
In [BALANCE §3](BALANCE.md) the difference of group
totals is at most H and rounding a projection costs
at most H in every prefix. The first pieces of combined
length $B\in[4H,5H]$ have zero width so never enter a
complement of positive probability. On a prefix of
length $s\ge B$ the length of either projected complement
is at most $(s-B)/2+3H/2\le s/2$, strictly within
the available cumulative grade times $\gamma$ at
each piece end. Thus the parameter u of **BALANCE (2)**
there can be set to zero. For the total complement length
we need its **lower** bound. It is at least
$$
       \tfrac12(n-\sum_i c_i l_i)-3H/2\ \ge\ n-K
$$
by (9). In place of (10) in BALANCE the log count of
companions for each such complementary set A is therefore
at most
$$
                         R(A)+l(A)-(n-K)+o(L).
$$
Under the same Hölder weights the $l(A)$ term averages
to the exact group width, so each collision estimate
(11) there costs only twice its price sum minus $n-K$,
up to $o(L)$. This accounts for both possible rounding
losses.

We have bounded the log count on the output interval
by
$$
      -(n-K)+\sum_i l_i A_p(x_i)
                     +O_\epsilon(u^{17/6-\epsilon} L)+o(L).
$$
At fixed p the function $A_p$ is affine with slope
$-\log(p/(1-p))=O(u)$. We have
$$
   \sum_i l_i A_p(x_i)
     =n H_2(p)-\log\frac{p}{1-p}\big(q_b-q_t-pn\big).
$$
The tail condition through N bounds the second term
above by
$O(u)(1+H+10u^{11/6}L+ut)=O(u^{17/6}L)$
for either sign. Also
$(N-n)\kappa(p)=O((J+H)u^2)=O(u^{17/6}L)$.
Restore the multiplicity in (8), adding $D+o(L)$,
with $K+D=L+O(1)$. Summing over the polynomially many
classes and the exceptional counts proves (3), since
$2\kappa(1/2\pm u)<10u^2$ for u sufficiently small.
