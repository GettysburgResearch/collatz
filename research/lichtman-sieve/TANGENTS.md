# A periodic trace whose right limits encode odd starts

**Proposed theorem, with the real density hypothesis below.**
There is a linear periodic trace of any bounded mark on the positive
odd integers. At every odd N its averaged right tangent has an
exact ternary expansion when the mark takes values in $\{0,1\}$.
The d-th digit is the mark at the endpoint of the signed input
$-N/3^d$. Every ordinary mark occurs in these digits in every open
arc. We obtain a regularity criterion for Collatz. Its required
regularity remains open.

Only the dilation by three in (7) below needs an invariant mark.
In particular we can use finite tests throughout the construction.

## 1. The two traces

Use the signed clearing map $A_d$ of [Signed mesh](SIGNED_MESH.md),
with $A_d(0)=0$. Write $o(m)$ for signed odd part with $o(0)=0$.
Given a bounded real mark b on positive odd integers, extend it by
zero on nonpositive integers and put
$$
 b_d(m)=b(A_d(o(m))) \qquad (m\in\mathbb Z,\ d\ge0).
$$
For every integer m,
$$
 b_d(2m)=b_d(m),\qquad b_{d+1}(2m-3^d)=b_d(m).                   \tag{1}
$$
Indeed the argument on the left of the second identity is odd, and
the first clearing step adds $3^d$ and takes odd part, including at
$m=0$.

Let $\rho$ be the specified stationary real density in
[PR 229, Density](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md).
Here are all the analytic inputs we assume.

* $\rho=0$ on $x\le0$, and $\rho(x)\asymp(1+x)^{-2}$ for $x>0$.
  It is left continuous and is continuous except possibly at zero
  and positive noninteger dyadic rationals.
* Pointwise, $\rho(x)=\rho(2x)+\rho((2x-1)/3)/3$.
* The binary approximation (12) in
  [PR 229, Meshes](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Meshes.md)
  holds. For $\lfloor 2^i x\rfloor$ of binary weight at least $i/3$
  and $x\ge0$, we have
  $$\rho(x)=P_i(x)+O_A(i^{-A}),\qquad
    P_i(x)=2^i\int_{x-2^{-i}}^x\rho(v)\,dv$$
  for all $A>0$ and integers $i\ge1$.

These are unreviewed written inputs. We do not need the
equidistribution statement (M) of Signed mesh.

Define real-variable traces
$$
\begin{aligned}
 U(t)&=\sum_{p>0\ {\rm odd}} b(p)\rho(p+t),\\
 V_d(t)&=3^{-d}\sum_{m\in\mathbb Z} b_d(m)\rho((m+t)/3^d),\\
 V(t)&=\sum_{d\ge0}(V_d(t)-V_d(0)).
\end{aligned}
$$
The centered series converges absolutely and uniformly on compact
sets, even with absolute values inside the sum over m after
differencing. In fact for $|t|\le K$,
$$
 3^{-d}\sum_{m\in\mathbb Z}
     |\rho((m+t)/3^d)-\rho(m/3^d)|\ll_{A,K}(1+d)^{-A}.             \tag{2}
$$
To see this, restrict $m/3^d$ to $[-1,d^C+1]$ at cost $O(d^{-C})$
for large d. Take $i=\lfloor d/2\rfloor$ and use the binary
approximation at each of the two grids, also exact on negative
arguments. On each unit interval an exponentially small fraction
of the $2^i$ cells have fewer than $i/3$ low ones, by the binomial
tail bound. Each cell holds at most $1+3^d2^{-i}$ points per grid.
The bounded functions on these exceptional cells cost an
exponentially small normalized error. Elsewhere use the
approximation with exponent $A+C+2$. The total variation of $P_i$
is at most $2^{i+1}$ and each point lies in at most $2K+2$ of the
intervals joining paired grid points. Hence the $P_i$ differences
cost $O_K(2^i3^{-d})$. Taking $C>A$ gives (2).

Write $V_d^0,V_d^1$ for the contributions of even and odd m.
By (1) and the density equation,
$$
             V_d(t)=V_d^0(2t)+V_{d+1}^1(2t).
$$
At zero this identifies all $V_d^1(0)=U(0)$. Subtract the zero
case and sum in d. The last odd-mesh difference vanishes by (2).
Consequently $V(2t)-V(t)=U(2t)-U(0)$. Each $V_d$ is continuous
at zero since nonzero rationals of denominator $3^d$ are
continuity points and $b_d(0)=0$. Termwise continuity is justified
by the inverse-square bound. Thus
$$
                V(t)=\sum_{j\ge0}(U(2^{-j}t)-U(0)),               \tag{3}
$$
locally uniformly by telescoping. The right side now uses only
the original positive marks.

For $t>0$ put
$$
 J(t)=V(t)+\sum_{j\ge1}U(2^jt),\qquad
 \Omega(\log_2 t)=J(t)+U(0)\log_2 t.                             \tag{4}
$$
The second series converges uniformly on compact subintervals of
$t>0$ by $U(t)\ll_b(1+t)^{-1}$. Then $J(2t)=J(t)-U(0)$, so
$\Omega$ is a bounded one-periodic function. It is left continuous,
and is continuous off the phases $\log_2 N$ of positive odd integers
N modulo one. Indeed for nondyadic t none of the arguments of
$\rho$ in these sums is dyadic.

## 2. Reading the digits

At an odd positive integer N the positive-scale terms
$U(2^j t)$ in (4) are continuous in t. In $V_d$ all the summands
are continuous there except possibly $m=-N$. It follows that
$$
\begin{aligned}
 &\Omega(\log_2(N+2^{-L}v))-\Omega(\log_2 N)\\
 &\qquad =
       \sum_{d\ge1}3^{-d}b_d(-N)\rho(v/3^d)+o(1)
             \qquad(L\to\infty,\ 1/2\le v\le1).                  \tag{5}
\end{aligned}
$$
Here L is integral and the error is uniform in v. For each finite
number of d use continuity and the identity
$\rho(x/2)=\rho(x)$ for $0<x\le1$. Remove the tails by (2)
and boundedness of $\rho$. The d zero term has mark zero.

Let $C_\rho=\int_{1/2}^1\rho(v)\,dv/v>0$. The same integral
with $\rho(v/3^d)$ equals $C_\rho$ by periodicity on the log scale
below one. Thus integrating (5) against $dv/(v C_\rho)$ gives
the exact limit
$$
                  a_b(N)=\sum_{d\ge1}3^{-d} b_d(-N).              \tag{6}
$$
For Boolean marks there is no ternary ambiguity. The d-th digit
is $b_d(-N)$ since the scaled tail after d is at most $1/2$.
For nonnegative marks continuity at this phase is equivalent to
$a_b(N)=0$. Even one nonzero coefficient gives a strictly positive
lower right oscillation by the lower bound for $\rho$.

If $b(Sy)=b(y)$ on positive odd integers, then it holds on the
signed odd inputs and zero as well. The shift lemma in
[SignedMesh.lean](SignedMesh.lean) yields
$$
             a_b(3N)=\tfrac13 a_b(N).                            \tag{7}
$$
The first digit vanishes since $S(-N)<0$. For the remaining
digits use $A_{d+1}(-3N)=S(A_d(-N))$.

## 3. A recovery formula on every open arc

Given a positive odd y, write $N_d=3^d-2^d(y+1)$. This is
positive and odd for every sufficiently large d. For
$p_j=2^j(y+1)-3^j$ we have $p_0=y$, all $p_j$ odd, and
$p_{j+1}+3^j=2p_j$. Thus clearing the signed input $p_d=-N_d$
returns y exactly. The d-th digit in (6) at $N_d$ recovers $b(y)$.
Moreover
$$
            \log_2 N_d=d\log_2 3+o(1)\pmod1.
$$
Irrational rotation therefore places the recovering phases in
every open arc for arbitrarily large d.

Take $b(y)=\mathbf1_{\{\forall j,\ S^j y\ne1\}}$. Positive Collatz
is equivalent to $\Omega$ being continuous throughout some nonempty
open arc. In fact it is equivalent to $\Omega$ having bounded
variation on some such arc. To see the latter for general
nonnegative b, suppose $b(y)>0$, choose $N_d$ as above in the
interior, and for $g\ge1$ put
$$
                    M_g=2^gN_d+3^d .
$$
These odd positive integers clear to y at depth $d+1$ by taking
one step to $-N_d$. Their distinct phases decrease to the chosen
phase for large g, and each has right oscillation bounded below
by a constant times $3^{-d-1}b(y)$, independent of g. For each
finite set of these phases take short disjoint intervals realizing
half that lower bound. Variation on the arc must be infinite.

This last construction rules out a bound on total variation by
summing the inverse-square envelope in (3). A single marked
ordinary integer already forces unbounded variation. We have no
independent bound of this kind for the specified invariant mark.
