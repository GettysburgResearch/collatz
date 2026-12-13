# How much of the erased prime can one keep?

**PROPOSED written theorem.** Use the shortcut terminal
test of [ERASE](ERASE.md), with all its dependencies. Thus
$N=2^L$, $I=[A,A+N)$, $1\le A\le C N$ and
$$
  \nu(x)=F(x)/(N\rho),\quad F(x)=G(Q_n(x),T^n x),\quad
  0\le G\le1,\quad \rho=\mathbb E_I F\ge L^{-D},\quad n\ge J_*.
$$
Here $J_*=\lfloor(L-40\sqrt L\log_2 L)/(1-(\log_2 3)/2)\rfloor$.
Let U be uniform on the integers in I. Let $X\sim\nu$ be
independent of U.

One can keep a short interval containing the erased prime
and a residue of it. The cofactor and the residue have the
ordinary law even **jointly with the location** of X within I,
which may itself be far from uniform. The resolution can
increase with the smaller of the prime and its cofactor.

Use the decreasing list of prime factors with multiplicities
as in ERASE. At any given rank $k\ge1$ write $p=p_k(x)$,
$m=x/p$, using $p=m=0$ on exhaustion. Fix $0<a<1/2$ and put
$$
   r=L^{-a},\qquad c_a=\min(1/8,(1/2-a)/2),\qquad
           \mathcal M=[N^r,N^{1-r}]\cap\mathbb Z .
$$
At $m\in\mathcal M$ take its dyadic range $M\le m<2M$ and set
$$
   N^\lambda=\min(M,N/M).
$$
Here $\lambda=\lambda_M$ lies in $[r/2,1/2]$ for large L.
For each M choose any integers
$$
          1\le B_M,Q_M\le N^{\lambda/512}.
$$
Partition I into $B_M$ consecutive equal real intervals,
with index function $j_M$. Take q uniform on the integers
from 1 to $Q_M$ independently given m. Alternatively prescribe
a particular $q=q_M\le L^K$ for each band, with K fixed.

Define $Z(x,y)$ as follows. Take m and p from x, the
interval index from y, and make the above choice of q.
Report
$$
             (m,q,p\bmod q,j_M(y)).
$$
If $m\notin\mathcal M$ report a single symbol instead.
For every $\epsilon>0$ uniformly even in k we propose
$$
 \boxed{\displaystyle
        d_{\rm TV}\big(\mathcal L(Z(X,X)),\mathcal L(Z(U,X))\big)
                      \ll_{a,C,D,K,\epsilon} L^{-c_a+\epsilon}.}   \tag{1}
$$
For fixed k and $a=1/4$ the single symbol has probability
$O(L^{-1/8+\epsilon})$ under either law by ERASE §4, with
an additional dependence on k. In particular any convention
outside the retained range is immaterial at this accuracy.

For example take $B_M=Q_M=\lfloor N^{\lambda/512}\rfloor$.
The interval supplied for p has length $N/(m B_M)$. With
probability $1-o(1)$, $x>N/L^{D+2}$ and $q\ge Q_M/L$
whenever the observation is retained, under the actual
sample. Thus the relative width is at most $L^{D+2}/B_M$,
and the number of possible integers in the interval after
using the residue is at most
$$
                        1+\frac{L N}{m B_M Q_M}.
$$
When both p and m are at least $N^\delta$ for any fixed
$\delta>0$, this saves a fixed positive fraction of the
digits. Exact p together with m would simply determine x.

The theorem includes the first-hit samples of [HITS](HITS.md)
with $A\le CN$ by the negligible replacements there. Use
their enclosing interval I to define the bins and uniform
comparison. One may also use $x+h$ for the arithmetic data
and $I+h$ for the bins if $1\le A+h\le C N$, as in [DIVISION](DIVISION.md).

## 1. Signed counting form

We prove an absolute error bound after summing over
$m\in\mathcal M$, the bins j, and the classes $b\bmod q$,
averaging over the indicated q at each band. The count of
$x$ under $\nu$ with cofactor m, $p\bmod q=b$ and
$j_M(x)=j$ has main term
$$
 \nu\{j_M(X)=j\}\cdot
    \frac{\mathbf1_{(b,q)=1}
            \mathbf1_{p_k(m)\le N/m\le p_{k-1}(m)}}
         {\varphi(q)m\log(N/m)},                                  \tag{2}
$$
where $p_0(m)=\infty$. The sum of the absolute errors is
$O(L^{-c_a+\epsilon})$. This suffices for (1). Indeed take
also $F=1$ and sum over j to obtain the corresponding
cofactor and residue estimate for U. Multiply that estimate
by the bin probabilities under $\nu$ and sum. The remaining
symbol is controlled by subtraction.

Use arbitrary complex coefficients $z_{m,q,b,j}$ of
modulus at most one, with signs allowed to depend on all
the displayed labels. For convenience choose one q per band
according to the given law at the outset. Write $\mathbb E_q$
for this auxiliary average, including the deterministic
option. On I put $x_0=N/L^{D+15}$ and
$$
  B(x)=\mathbf1_{x\ge x_0}
  \sum_{\substack{mp=x,\ m\in\mathcal M,\ p\ {\rm prime}\\
                      p_k(m)\le p\le p_{k-1}(m)}}
                 z_{m,q,p\bmod q,j_M(x)}=\sum_M B^{(M)}(x),
$$
where the superscript restricts m to its band. There is
at most one term by insertion at rank k as in ERASE §1.
Thus $|B|\le1$ and the removed range costs $O(L^{-15})$.
It suffices to evaluate $\mathbb E_q\mathbb E_\nu B$.

Let $H=\lfloor\exp(L^{3/4})\rfloor$ and
$J_M=\lfloor N^{1-\lambda/8}\rfloor$. Average $B^{(M)}$
over H consecutive backward shifts, starting at zero and
cyclically within I, to obtain $W^{(M)}$. Average again
over $J_M$ consecutive shifts to get $V^{(M)}$. Write W,V
for the respective sums. As in ERASE (3), the first average
changes $\mathbb E_\nu B$ by $O(L^{-1/8+\epsilon/2})$.
Indeed shift F instead and use the prefix bound on the
failure of fusion. Only $|B|\le1$ is used.

## 2. Short intervals and residues in the bilinear sum

Use normalized Fourier coefficients on I at centered grid
frequencies $\beta$. We claim, for $\kappa=\min(3/4,1-a)$,
$$
       \sup_\beta\mathbb E_q
        |\widehat{W-V}(\beta)|\ll\exp(-c L^\kappa)                 \tag{3}
$$
with some $c>0$. Work at a single M, writing $B_0=B_M$.
Frequencies of magnitude below $N^{-1+\lambda/16}$
gain $O(N^{-\lambda/16})$ from the second averaging
multiplier minus one. Above $H^{-1/2}$ the first multiplier
costs only $O(H^{-1/2})$. The trivial coefficient bound
of one suffices there.

In the middle take $D_0=\lfloor N^{1-\lambda/32}\rfloor$,
$d_0=\exp(L^\kappa/128)$, and a reduced approximation
$$
               |\beta q-b'/d|\le1/(dD_0),\qquad d\le D_0.
$$
The numerator is nonzero since $|\beta|>1/D_0$. If
$q\le L^K$ then $d>d_0$ since $|\beta|q d_0=o(1)$.
In the uniform option the probability of an approximation
with $d\le d_0$ is at most
$$
                   O(|\beta| d_0^2)\ll H^{-1/4}.
$$
Indeed for each such d one needs an integer at distance
$\le 1/D_0$ from $|\beta|dq$ in the range from one to
$|\beta|dQ_M+1/D_0$. There are at most $2|\beta|dQ_M$
possibilities and each gives at most one q by
$|\beta|D_0\to\infty$. Use the trivial coefficient estimate
on this exceptional set.

Take now $d>d_0$. Split p into dyadic ranges $P\le p<2P$,
where all contributing pairs satisfy
$$
           N/(4L^{D+15})\le MP\le(C+1)N .
$$
For one m and bin j all permitted p in this range before
checking primality or residue lie in an interval of length
at most $N/(B_0 M)$, by the bin condition on $mp$. The rank
and lower cutoff are interval restrictions as well. Split
the integers in that interval into disjoint dyadic blocks
with at most two per level. At a fixed level apply Cauchy
to the sum over m, j, the block and the residue b, gaining
a factor at most $2M B_0 q$ in the squared bound. The
nonnegative sum left over consists of terms
$$
       \left|\sum_{\substack{p\text{ in block},\ p\ {\rm prime}\\
                                   p=b\bmod q}}
                                e(\beta m p)\right|^2,\qquad
                         e(t)=\exp(2\pi i t).
$$
For each j and block enlarge the m range to **all** m
in the dyadic band sending the entire block into bin j.
This is an interval of length at most $N/(B_0 P)+1$.
After expansion each ordered prime pair occurs at most
once for this j across blocks and residues. It has
difference $q h$ with $|h|\le N/(B_0 M q)$ and there
are $O(P)$ choices per difference. The m sum has
magnitude at most
$$
          \min(1+N/(B_0 P),\,1/(2\|\beta qh\|))
$$
using the first bound at integral phases.

Split h into blocks of $\lfloor d/4\rfloor$ consecutive
integers. The phases are $1/(2d)$ separated within each
by the rational approximation. Summing inverse distances
after removing a nearest term gives a squared bound at this
level, before normalization, of
$$
 \ll (M B_0 q)(B_0 P)
     \left(1+\frac{N}{B_0 M q d}\right)
     \left(1+\frac{N}{B_0 P}+d\log(2d)\right).
$$
After division by $N^2$ this is bounded by
$$
   L^{O_D(1)}
      \left(\frac{B_0 q}P+\frac{B_0}M+\frac{B_0^2 q d}N+\frac1d\right)
                         \ll \exp(-c' L^\kappa).
$$
Indeed $M\ge N^\lambda$, $P\gg N^\lambda/L^{D+15}$,
$B_0,q\le N^{\lambda/512}$ and $d\le N^{1-\lambda/32}$.
Only polynomially many levels and bands occur, proving (3).
Keeping the shortened interval of m and taking the difference
in multiples of q are both important in this estimate.

## 3. Low frequencies and comparison

First $\|V\|_\infty\ll\log L$, uniformly without averaging q.
For each m in a single $J_M$ average, p lies in at most
two intervals of length $\le J_M/m+1$ by cyclicity.
Put $Y=N/m$. Then $J_M/m\gg Y^{7/8}$ by $N^\lambda\le2Y$.
The elementary prime upper bound in [PRIME_INPUTS](../slopes/PRIME_INPUTS.md)
on intervals, enlarging shorter intervals, gives a cost
$O(1/(m\log Y))$ after division by $J_M$. Summing gives
the asserted bound as in ERASE. Of course $\|W\|_\infty\le1$.

Use the projection of $f=\sqrt F$ in ERASE §2 with squared
error $\delta\rho$ for $\delta=L^{-2c_a+\epsilon}$,
taking $\epsilon<c_a$ and using exponent $\epsilon/4$ in
[SPARSE](SPARSE.md). The relative $L^1$ error on the
squared modulus is at most $2\sqrt\delta$ and the relative
sum of its absolute Fourier coefficients after projection
is at most $\exp(O(L^{\kappa-3\epsilon/4}))$ since
$\kappa=1/2+2c_a$. Here relative means after dividing by
$\rho$. The projection is independent of q, so (3) gives
$$
            \mathbb E_q|\mathbb E_\nu(W-V)|
                               \ll L^{-c_a+\epsilon}.
$$

Finally omit points $x<2x_0$ and points within $2(J_M+H)$
of any bin boundary in any band, including interval ends.
Their $\nu$ mass is $O(L^{-15})$ by $B_M\le N^{\lambda/512}$
and $\nu\le L^D/N$. This is harmless for V and for the
proposed main term as functions of x, both bounded by
$O(\log L)$.

For every other x each underlying $J_M$ average uses
one bin with the same index as x and a prime interval
$[z/m,(z+J_M)/m)$ where $x_0\le z\le(C+1)N$.
The estimates of ERASE §3 apply. In detail the interval
length $\gg Y^{7/8}$ is at most $Y N^{-\lambda/8}$,
and $Y/L^{D+15}\le z/m\ll_C Y$. For fixed m the sum
over residues of the absolute prime-count errors from
$$
              \frac{J_M}{m\varphi(q)\log(z/m)}
$$
on reduced classes and zero on all others is
$O_E((J_M/m)L^{-E})$ for every E, after the indicated
q average. Use ERASE (6) for a prescribed small modulus
and [DIVISION §1](DIVISION.md) for the uniform option.
The condition in the latter proof is just
$Q_M\le(z/m)^{1/100}$, which holds here. That argument
uses Timofeev in [Maynard (6.28)](https://arxiv.org/pdf/1405.2593v2)
for the class differences and
[Guth–Maynard, Corollary 1.3](https://arxiv.org/pdf/2405.20552v2)
for the total. The logs of the prime scales are
$\gg L^{1-a}$ uniformly.

The rank restriction is constant and agrees with the test
at $N/m$ in (2) unless m has a prime divisor h with
$x_0\le mh\le(C+1)N$. As in ERASE (7), summing
$1/(m\log Y)$ over all such m costs
$O_{C,D}(\log L/(r L))$. Indeed write $m=h v$ and use
$\log Y\asymp\log h$, $h\ge N^{r/2}$ there. For each h
the sum of $1/v$ is $O_{C,D}(\log L)$, and
$\sum_{h\ge N^{r/2},\,h\text{ prime}}1/(h\log h)\ll1/(r L)$.
The actual contribution has the same bound by the prime
upper estimate without the rank restriction. Elsewhere
replace $\log(z/m)$ by $\log Y$ at relative cost
$O_{C,D}(\log L/(rL))$. Summing errors, then integrating
the bin indicator against $\nu$, gives (2) with the
asserted error. The shift variant follows by doing
the first smoothing on the translated arithmetic weight
as in DIVISION §2, with unchanged Fourier magnitudes.

## Finite checks

Run `python3 -B check_location.py` here. It tests the
interval and residue counting argument and the removal
of small denominators for finite examples. It does
not verify the asymptotic estimates.
