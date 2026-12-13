# Finite decoding of rational real addresses and integer unit parts

**PROPOSED written theorem.** This is a finite version of
[VERTICAL](VERTICAL.md) for the laws on odd grids. It uses
[JOINT](JOINT.md), [RAYS §2](RAYS.md) and their stated inputs.
The constants below are uniform in the odd denominator, which
need not be known by the decoder.

Use $X_D$, $\mathbf P_D$ and the inverse dates $L_k$ of JOINT.
For $y\in X_D$, let $W_t$ be the first t inverse bits,
$q_t$ their grade and Z their infinite ternary sum. For integers
$N\ge1$, $b,J\ge0$ and $0\le j\le J$ observe
$$
 C_N(j,y,\omega)=\left\lfloor
      2^N\left((3^j y-[3^j Z]_{3^N})\bmod 3^N\right)\right\rfloor
$$
with representative in $[0,3^N)$. There is a deterministic map
of this one integer, depending only on N,b,J, estimating
$(j,\lfloor y\rfloor,W_b)$. Uniformly over odd D,
$$
 \boxed{\displaystyle
     \mathbf P_D\{\text{error at some }0\le j\le J\}
       \ll \left(1+\log^+\frac{N}{1+b+J^2}\right)^{-1/3}.}       \tag{1}
$$
For positive odd **integers**, put
$$
      v=v_3(Z-y), \qquad U=3^{-v}(Z-y)\in\mathbb Z_3^\times .
$$
Under $\mathbf P_1$, v is finite almost surely. Given only
$U\bmod 3^N$ there is a deterministic estimate of
$(v,y,W_b)$ with
$$
 \boxed{\displaystyle
          \mathbf P_1\{\text{error}\}
            \ll\left(1+\log^+\frac{N}{1+b}\right)^{-1/3}.}       \tag{2}
$$
The estimates concern existence, with no complexity guarantee.

## 1. Averages under the odd grid law

For any fixed $0<\delta<1/100$, $h=\lfloor\delta R\rfloor$ and
test E on h bits, let $E_t$ apply E to the final h bits of
$W_t$ in reverse order. As in VERTICAL (7) we have
$$
     \frac1R\sum_{R\le t\le2R}\mathbf P_D(E_t,q_t\ge R/4)
                    \ll \Pr_{\rm fair}(E),                       \tag{3}
$$
now with absolute constant. Indeed for any fixed count
$R/4\le k\le 2R$ the inverse state $x=V_t$ belongs to the
positive lattice at denominator $D3^k$, using all numerators.
Over **all dates t and all odd roots y together** each x occurs
at most once at this count. Its forward parity path is unique,
and after an odd endpoint is reached the next step increases
the count. Its mass is $2 f(x)/(D3^k)$. Bound on each unit
interval by complete periods plus one with $2^h\le D3^k$ and
sum the inverse-square majorant for f. The same argument
without a parity test shows $\mathbf P_D(V_t>t^K)\ll t^{1-K}$.

Put $R_0=1+b+J^2$, $L=\lceil\sqrt{NR_0}\rceil$,
$M=\lfloor N/32\rfloor$ and
$$
          m=\sum_{k=L}^M \frac1k,\qquad \epsilon=m^{-1/3}.
$$
Take $N/R_0$ sufficiently large below, so
$m\asymp\log(N/R_0)$. By JOINT (7) and the last bound, outside
probability $O(L^{-2})$ we have, with $D_k=L_k-2k$,
$$
 \begin{split}
         |D_k|&\le k^{.54} &&(k\ge L/8),\\
         |q_t-t/2|&\le t^{.55},\qquad V_t\le t^6 &&(t\ge L/2).
 \end{split}                                                       \tag{4}
$$
For the first line use a sufficiently high moment. Invert
that line for the count by $q_t\ge k$ iff $L_k\le t$.

A second test is
$$
       \max_{0\le j\le J}|S_j|\le \epsilon m/8,
         \qquad S_j=\sum_{k=L}^M k^{-3/2} D_{k-j}.                \tag{5}
$$
Its failure costs $O(1/(\epsilon^2m))$. Indeed
$\mathbf E_D S_0^2\ll m$ by JOINT (7)–(8). For $l\le k\le2l$
use $O(\sqrt{lk})$ for the cross moment. For $l<k/2$ use
$O(l+\sqrt{lk}/\log^2(2+k))$, noting
$\sum_{l\le k}1/l\ll\log(2+k)$. These give the claimed sum
after weighting by $(kl)^{-3/2}$. Also
$$
             \mathbf E_D\max_{j\le J}|S_j-S_0|\ll J/L .
$$
Reindex by $k-j$ and charge the first and last J terms using
$\mathbf E_D|D_k|\ll\sqrt k$. The coefficient changes in the
common range are at most $CJ k^{-5/2}$. This proves the bound
and (5) with the stated probability by Markov's inequality.

## 2. Merger tests

Use the two tests of RAYS §2 with $t$ there replaced by R,
applied in (3). Take a fixed admissible $\delta$.

For the larger family use $G=\lceil R^{.56}\rceil$ and
$H=\lceil\exp(2 R^{.56})\rceil$. Require failure at no more
than $\delta R/20$ dates with $q_t\ge R/4$ in $[R,2R]$.
Require this on a geometric list starting at $\lceil L/2\rceil$
with successive factor $1+\delta/10$, rounded up, ending at
the first R above $3M$. The cost is $O_\delta(L^{-1/4})$ by
(3) and the second RAYS test. Every $s\in[L,3M]$ has some
R on the list with $1.2R\le s\le1.8R$.

For the smaller family use $G=\lceil\epsilon\sqrt R\rceil$,
$H=\lceil\exp(2\epsilon\sqrt R)\rceil$. For $L\le t\le 3M$
apply it with the power of two R such that $R\le t<2R$.
Call a date bad if it fails with $q_t\ge R/4$. Require
$$
                \sum_{t\ {\rm bad}}\frac1t\le m/100 .           \tag{6}
$$
The first RAYS test and (3) bound the expected sum by
$O_\delta(\epsilon m)$ since $R\ge L/2$. The cost of (6) is
therefore $O_\delta(\epsilon)$.

Call a path good when it satisfies (4), (5) and both merger
requirements. These are requirements on one path alone and
hold uniformly in the chosen power j.

## 3. Comparing two good paths

If two good paths give the same cell for some $j,j'\le J$,
take large positive integer lifts Y and $Y'$ of Z and $Z'$
through $N-j,N-j'$ trits, so
$$
                   |3^j(Y-y)-3^{j'}(Y'-y')|<2^{-N}.
$$
As in RAYS §4 adjust by multiples of $3^N$ in the scaled
coordinates. Through all dates needed (less than $N/2$)
the ordinary inverse states $x_t=(Y-B_{W_t})/A_{W_t}$ and
$x'_t$ are positive integers. With
$D(t)=j+q_t-j'-q'_t$, at any such t we have
$$
           x'_t=3^{D(t)}(x_t-V_t)+V'_t+e_t,\qquad
                                       |e_t|\le 2^{t-N}.
$$
Swap paths if necessary so that the comparison uses the
nonnegative grade shift $g=|D(t)|$. This gives an integral
offset of modulus at most $(1+3^g)t^6+1$ in the tested
family. The effective count difference after u inward steps
is $D(t-u)$ up to sign. Merger by h makes the two inverse
words agree through $t-h$, forces $j=j'$ and $Y=Y'$,
and gives the same $\lfloor y\rfloor$ by the cell mesh.

Suppose the answers differ. A zero at any $s\in[L,3M]$
would give merger in the larger family. In fact take R as
in §2 and $t\in[s+h/3,s+2h/3]$ with both paths passing.
Such t exists by the failure allowance and the count
cutoff in (4). The shift is at most $J+2t^{.55}\le R^{.56}$,
its offset fits, and $t-h>b$. Thus there are no zeros.
Since D has increments of modulus at most one, interchange
the paths to arrange $D(t)>0$ on $[L,3M]$.

For every $k\in[L,M]$ choose $t=L_{k-j}$ on the first
path. By (4), $k\le t\le3k$, and all these dates are distinct.
At that date $j+q_t=k$ and hence
$$
                L'_{k-j'}-L_{k-j}\ge D(t)>0 .
$$
Indeed the second path still needs $D(t)$ ones. When neither
path is bad at t we must have $D(t)>\epsilon\sqrt{k/2}$.
Otherwise the smaller test includes the offset and forces
merger, since $R\ge t/2$ and $\epsilon\sqrt R\gg\log R$.
The total weight $\sum 1/k$ of the discarded k is at most
$6m/100$ by (6). Thus
$$
  \sum_{k=L}^M k^{-3/2}(L'_{k-j'}-L_{k-j})
                \ge (1-6/100)\epsilon m/\sqrt2.
$$
By (5) the same sum is at most
$\epsilon m/4+O(J/\sqrt L)$, a contradiction. Assign to
each cell the unique good answer if present, and any default
otherwise. The exceptional costs give (1).

## 4. Removing the unknown valuation

At an odd integer root y the condition $Z\equiv y\bmod3^r$
is exactly that reversing through $L_r$ gives an ordinary
integer. Indeed the tail term is divisible by $3^r$ and
$V_{L_r}=(y-B_{W_{L_r}})/A_{W_{L_r}}$ has odd numerator at
denominator $3^r$. Under $\mathbf P_1$ this state has weights
$2f(x)/3^r$ on $X_{3^r}$ by JOINT (3), so
$$
                  \mathbf P_1(v\ge r)=3^{-r}
$$
since $\sum_{x>0\ {\rm odd}}2f(x)=1$.
Take $J=\lceil\log(2+N)\rceil$. When $v\le J$, the cell
at $j=J-v$ is determined from $U\bmod3^N$, since
$3^j(y-Z)=-3^J U$ in the ternary integers. A successful
estimate in (1) gives v and y exactly here. The probability
$3^{-J-1}$ of omission and (1) give (2), since adding
$J^2$ to $1+b$ changes the logarithmic factor by at most
a constant factor. This does not use any independence of v
from the tests, owing to the simultaneous formulation of (1).
