# All-depth comparison to survival of a positive source

**PROPOSED written theorem**, using the inputs of
[SHALLOW](SHALLOW.md) and [MARKED](MARKED.md). The point of
the estimate below is total absolute error **summed over time**
with a bound uniform in the lattice. We will also keep the
terminal states of each loss distinct in the error estimate.

Use [SHALLOW §4](SHALLOW.md) and its odd-lattice transfer
$\mathcal V$ on $X_q$ for q prime to six. With S the odd
transition, put
$$
 c_i(x)=\prod_{j<i}c(S^j x),\quad
 c_\infty(x)=\lim_i c_i(x),\quad
 \ell_i(x)=c_i(x)-c_{i+1}(x).
$$
Thus $\ell_i\ge0$ and $\sum_{i\ge0}\ell_i\le1$.
Let $G(v)=\Pr(B<v)$ for the stationary real series of
[FREQUENCIES](FREQUENCIES.md), and $g(v)=G(v)/v$. Write
$C_i(q)$ for the odd Fourier trace in
[PRIME_TRACE](../backward/PRIME_TRACE.md), starting also
at depth zero. Equivalently
$$
       C_i(q)=q^{-1}\sum_{x\in X_q}g(x)\ell_i(x)-\nu .           \tag{1}
$$
Indeed $\mathcal V^i g(y)=K^{[i]}(y,y)/y$ by exposing i
gaps of the stationary series, since the independent remainder
at the decoded input has real distribution function G. The
factor tested at y is $1-c(y)$.

For the **same** M and positive s at every q, set
$$
              A_i(q)=q^{-1}\sum_{x\in X_q}s(x)c_i(x).
$$
We obtain
$$
        \boxed{\quad \sum_{i\ge0}|C_i(q)+A_i(q)|\ll 1,
           \qquad A_i(q)\downarrow \Delta(q)/q .\quad}           \tag{2}
$$
The constant is independent of q and the depth. In fact the
summable difference can be taken before summing the terminal
lattice points, as specified below. At every odd lattice point,
$$
               \mathcal V^i M(y)\uparrow K(y,y)/y .             \tag{3}
$$
Consequently
$$
       \Delta(q)=\sum_{x\in X_q}s(x)c_\infty(x)
                =\sum_{x\in Y_q}r(x)c_\infty(x_{\rm odd}),       \tag{4}
$$
where $x_{\rm odd}$ is obtained by removing all initial even
steps. Every factor here is nonnegative, and the application
of (4) to reduced denominator q follows by subtraction over
divisors. The s-weight has no record requirement on its input.

This is still a normalized bound. For instance (2) allows
a loss of order one at one depth for each growing prime p.
The integer signal in $A_i(p)$ can be as small as a constant
times $1/p$. We cannot sum the error in (2) over those
primes at the scale required to rule out escape.

## 1. A vector estimate

Use the vector $L(x)$ on $\mathbb N\times X_q$ whose only
entry at date i is $\ell_i(x)$ at $S^i x$. Its counting
$\ell^1$ norm is at most one. We claim
$$
                \left\|\sum_{x\in X_q}
                    (g(x)-M(x))L(x)\right\|_1\ll q .            \tag{5}
$$
The sum is taken on successive height octaves. The proof
actually sums their norms, after grouping each octave.
Every individual date is absolutely convergent. This follows
also from (1) by the bounded trit density at fixed depth,
and from (4) of SHALLOW by positive iteration for M.

At bounded heights (5) follows from $G(v)\le 2v$ by the
first gap, and the cutoff on M. Fix a large
$X=2^m$ with m integral and use $X\le x<2X$. Here we may
replace $g(x)$ by $1/x$ at cost $O(q/\sqrt X)$ using
$\mathbb E\sqrt B<\infty$.

Put $k=\lfloor m/100\rfloor$ and let $\rho_k$ be the
unrestricted trit density. Then
$$
    \sum_{x\in X_q\cap[X,2X)}
                  |M(x)-\rho_k(x)/x|\ll q m^{-3}.               \tag{6}
$$
Here are details. Use the last-minimum expansion of $\rho_k$
in TRIT_WINDOWS (4) and the length cutoff $l(u)$ of SHALLOW
(3). For all large m each word in the latter has grade
$d\le2l(u)=o(k)$. Its strict mass $\Lambda_{k-d}$ in the
former differs uniformly from $\lambda_{l(u)}$ by $O(m^{-6})$
by (S) and (2) there. Also $1-F(u+D_w)\ll m^{-5}$.
Unmatched or tapered terms have length at least
$c_0m^\epsilon$ and cost at most a constant times their
legal weights, including for the expansion to depth k.
Thus a nonnegative trit majorant for $|x M(x)-\rho_k(x)|$
uses a constant times $m^{-5}$ times all legal weights
of last-minimum words to grade k, plus a constant times
the weights with length at least $c_0m^\epsilon$. These
weights exclude the strict factors. Their Haar means at
length t are at most $O(e^{-c_1t})$ by the fair binomial
tail. The majorant uses only k trits. The odd numerator
interval costs at most $O(qX+3^k)$ times the Haar mean,
as q and two are units at three. This proves (6).

## 2. A trit at the other end of a prescribed prefix

For $0\le j<k$ we will show
$$
 \left\|\sum_{y\in X_q\cap[X,2X)}
       \frac{\rho_{j+1}(y)-\rho_j(y)}{y} L(y)\right\|_1
                              \ll_A q m^{-A}                       \tag{7}
$$
for every fixed A. Telescoping and (6) then give (5).

Let $\psi=\rho_1-1$, a bounded mean-zero function of one
trit. Split at j gaps, using the full density on the remaining
one gap. For y in the octave all inverse inputs are positive
since their intercepts are at most $(3/2)^j-1<X$. Thus the
sum inside (7) is exactly
$$
   \sum_{\substack{x\in X_q\\X\le S^j x<2X}}
                  \frac{\psi(x)c_j(x)}{x}L(S^j x).              \tag{8}
$$
Indeed legality gives an odd input numerator and the specified
length of each division, and $c_j(x)/x=(3^j/2^t)/y$ at
total t. The case $j=0$ is included with $t=0$.

Drop totals $t>m/8$ at cost $O(q e^{-c_2m})$:
in the original trit expansion at y they cost at most
$3^j\Pr(\operatorname{Bin}(\lfloor m/8\rfloor,1/2)<j)$
per trit argument, exponentially small for $j\le m/100$
by testing $(1/5)^{\operatorname{Bin}}$. At fixed remaining
t put $W=X2^t/3^j$. In (8) replace the source interval
by $[W,2W)$ and $c_j$ by one, keeping the condition that
the total through j gaps is t. The endpoints move by at
most $W(3/2)^j/X$, and for each true term
$1-c_j\le(3/2)^j/X$ by the intercept formula. As
$W\ge X/3^j$ the total cost per t is exponentially small
times q, just by counting grid points and bounding the norm
by one.

Take $b=\lfloor m/16\rfloor>j$ and let $t_i$ be the
total through i gaps. Drop $t_b>m/2$ at an exponentially
small relative cost by the fair bit comparison, since
$qW\ge2^{0.98m}$. Otherwise all states through b gaps
are at least $W2^{-m/2}$, so $1-c_b(x)$ is exponentially
small. In $\ell^1$ we can therefore replace $L(S^j x)$
by $L(S^b x)$ shifted up $b-j$ dates. The omitted early
loss and the error of the later survival multiplier together
cost at most $2(1-c_b(x))$. Crucially the terminal state
at every retained date agrees exactly after this shift.
The remaining test, apart from $\psi(x)$ and the smooth
weight $1/x$, depends only on $(t_j,t_b,S^b x)$.

## 3. Uniformity of the extra-trit estimate

For completeness the three changes to
[MARKED §§1–4](MARKED.md) used here are as follows.

* Retain the partial total $t_j$ as well as $t_b$.
  In the primitive bound expose the orientation of the
  single pair that can straddle this cut. Losing at most
  one more white point costs a constant in the bound.
  In the stopped Plancherel argument the partial mark is
  additive between the two segments, with the cut position
  determined by the stopped length. Include the prefix part
  among the specified cell marks and the remaining part
  among the suffix marks. The maximum atom bound is unchanged
  by restriction to a smaller cell. Only polynomially many
  marks arise when $t_b\le4b$ in the model.
* Use numerator $m'=qx$ and output numerator $qS^b x$.
  The affine numerator map has intercept $qZ_b$ in the
  notation of MARKED. Every word through b gaps of total
  s still fixes exactly one odd input class modulo $2^{s+1}$:
  the added numerator q is odd. The output uses the trit
  class $qZ_b\bmod3^b$ and the input trit is read as
  $2^s(qS^b x-qZ_b)/3^b$ modulo three. The model makes this
  trit uniform and independent of the output and both
  totals, because q is prime to three. The same holds
  after division by q in the trits to evaluate $\psi(x)$.
* On an interval of real width $U\ge W m^{-B_0}$ in this
  octave, with $B_0$ fixed, the complete binary periods
  for $s\le m/2$ give relative errors $O(2^s/(qU))$. The
  allowed output interval can ignore the translation by
  $qZ_b$ at relative cost
  $O(2^s/(qU)+(3/2)^b 2^s/(3^b U))$, by counting the
  changed endpoints on the odd trit progression. Both
  errors are exponentially small in m. The large-s tail
  uses the same binary periods up to $\lfloor m/2\rfloor$
  and the exponential fair tail. Thus the comparison uses
  the size of W and remains uniform for arbitrarily large q.

For the vector estimate partition $[W,2W)$ into
$\lceil m^{B_0}\rceil$ equal pieces and freeze $1/x$
on each. This costs $O(qm^{-B_0})$. The uniform model
gives zero after multiplication by $\psi(x)$, with
arbitrary tests of norm at most one as above. The total
variation error contributes $O_A(qm^{-A})$ at every
desired power by taking the exponent in MARKED large
enough. Take $B_0$ large as well and sum over the $O(m)$
values of t. This proves (7) and completes the proof of (5).

## 4. Identifying the mass

For each i, (5) before summing terminal states estimates
the signed vector with entries
$$
                (1-c(y))\big(\mathcal V^i g(y)
                                       -\mathcal V^i M(y)\big).
$$
By $\mathcal V M=M+s$ and (4) of SHALLOW,
$$
 \begin{aligned}
 \sum_{y\in X_q}(1-c(y))\mathcal V^i M(y)
     &=\sum_y(1-c(y))M(y)+\sum_x s(x)(1-c_i(x))\\
     &=q\nu-q A_i(q).
 \end{aligned}
$$
This proves the absolute comparison in (2). Monotone
convergence of the survival products and the limit of (1)
in [FREQUENCIES §3](FREQUENCIES.md) give (4) and the
claimed limit of $A_i$. For each y the losses of
$\mathcal V^i g(y)$ tend to $(1-c(y))K(y,y)/y$.
Indeed the pointwise lower limit follows by the same
finite-piece truncation of the stationary mark as in
FREQUENCIES, and the sum of those limits is the limit of
the sums. Applying Fatou off y proves convergence there.
The norm estimate (5) now implies the same pointwise limit
for $\mathcal V^i M$. Since $1-c(y)>0$ and
$\mathcal V M\ge M$, this proves (3).

For example, summing (2) through $n-1$ shows that the
stationary harmonic transport, defined by the accumulated
deficits $-q\sum_{i<n}C_i(q)$, is at least
$n\Delta(q)-O(q)$ **uniformly** in n and q. The unresolved
absolute-scale step is to exploit cancellation in the error
when many denominators grow with the depth. Neither (5)
nor the rapid quadrature of the initial source by itself
gives such cancellation after high iterates.
