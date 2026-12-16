# Removing the floor from the growing-rank comparison

**PROPOSED.** The conclusion of [Seam (1)](../dual/SEAM.md) holds
for arbitrary positive ordinary launches in its stated binary-length
range. No lower bound on later heights or distinctness is required.
The ingredients are the structural argument of
[Seam §§2–6](../dual/SEAM.md), a short recurrence estimate below
and the fixed-dimensional p-adic Subspace Theorem in
[Compression §1](../bridge/COMPRESSION.md). Only the last ingredient
is external. The conclusion is a lower bound on the rank of fitted
tensors. It does not imply that any trajectory descends.

## 1. Statement

Use $N=3n-3$, $x_0=X\to\infty$ and the positive ordinary shortcut map
$$
  2x_{t+1}=3^{u_t}x_t+u_t,\qquad u_t=x_t\bmod2,\qquad
  A(i,j,k)=x_{i+j+k}\quad(0\le i,j,k<n).
$$
Write $H=\log X$. For any fixed $\gamma>0$ assume
$$
                 \gamma N\le H\le(\log2-\gamma)N .               \tag{1}
$$
This includes $N/\log_2 X\to c$ for any finite $c>1$.
Take a finite list of prime powers, one depth $a_p\ge1$ per prime,
with $W=\sum_p a_p\log p\ge\eta N$ for fixed $\eta>0$.
At each prime allow any fit of slice rank at most $r\ge1$ in the
models of [Budget §1](../../BUDGET.md), with its own failed cells.
Let $\epsilon$ be the mean failed fraction weighted by $a_p\log p$.
Then
$$
                \boxed{\quad r\gg_{\gamma,\eta}
                           \min\{N^{1/4},\epsilon^{-1/16}\}.\quad} \tag{2}
$$
At zero error omit the second term. The binary-length margin matters.
For instance $X=2^m-1$ has a prefix of m ones on which the height
word $2^m(3/2)^t-1$ has slice rank at most two.

## 2. The two cases from the local argument

Suppose (2) fails along a sequence with the ratio tending to zero.
As in Seam take $R\to\infty$ with $r\le R$, $R^4=o(N)$ and
$R^{16}\epsilon=o(1)$. Put $m=\lfloor\kappa N/R^2\rfloor$ with
the small fixed $\kappa$ of that proof. Before any floor assumption
is used, Seam gives one globally indexed periodic word v, its
rational periodic affine trajectory b of height at most $R\log6$
at every phase, and a bounded number of intervals of total length
$O_\eta(m)=o(N)$ containing all differences between u and v.
All $b_t$ have odd denominator. We retain one further piece of
information from the construction.

If no bit differs on $[3m,N-3m)$, set $s=3m$ and $j=N-6m$.
Subtracting through j common branches yields
$$
                  2^j(x_{s+j}-b_{s+j})=3^a(x_s-b_s)
$$
for an integer $a\ge0$. The signed numerator of $x_s-b_s$ over
the denominator of $b_s$ is divisible by $2^j$. Its absolute value
is at most $6^R(2^s X+1)=\exp(H+o(N))$, strictly below $2^j$
by (1). Equality $x_s=b_s$ is impossible since
$x_s\ge 2^{-s}X>6^R$ by the lower margin in (1).

Otherwise a central wrong bit lies inside a local interval with
the agreement buffers of Seam §4. On that cube the reconstructed
recurrence Z differs from b as a two-sided sequence. Indeed if
$Z=b$, the first split and later return would require a common
value of negative binary order by [Return §1](../dual/RETURN.md),
whereas b is 2-integral. Thus there exists a nowhere zero
two-sided sequence L of shift dimension $1\le e\le R$ satisfying
$$
                  2L_{t+1}=3^{v_t}L_t .                         \tag{3}
$$
Take $Z-b$ divided by its value at one date. The dimension bound
uses $b=(S^P-3^q/2^P)Z/(1-3^q/2^P)$ where P is a period of v,
q its number of ones, and S the forward shift. In particular the
whole homogeneous sequence uses the same v as the other cubes.
No upper bound on P is needed.

## 3. A bounded discrepancy for the odd counts

Let $\nu=q/P$, $\alpha=3^\nu/2$. For every starting date s and
integer $j\ge0$ the sequence (3) satisfies
$$
 \left|\sum_{s\le t<s+j}v_t-\nu j\right|
       \le \log_3\left(e\,6^e\binom{j+e}{e}\right).              \tag{4}
$$
In particular the discrepancy is $O(R\log(N+2))=o(N)$ for $j\le N$.

To prove (4), $L_{t+P}=\alpha^P L_t$, so all roots of its minimal
shift polynomial have modulus $\alpha$. Write
$$
     z_j=\frac{L_{s+j}}{L_s\alpha^j}
           =3^{\sum_{s\le t<s+j}v_t-\nu j}.
$$
The characteristic roots $\lambda_1,\ldots,\lambda_e$ of this
normalized recurrence have modulus one. The first e terms have
absolute value at most $3^e$. Its formal power series is
$$
      \sum_{j\ge0} z_j T^j
        =\frac{B(T)}{\prod_{i=1}^e(1-\lambda_iT)},\qquad \deg B<e .
$$
Each coefficient of B is bounded by $6^e$, since the denominator
has coefficient absolute sum at most $2^e$. The reciprocal denominator
has degree-j coefficient bounded by $\binom{j+e-1}{e-1}$ by counting
weak compositions. This proves $z_j\le e\,6^e\binom{j+e}{e}$.
Apply the same argument backwards from $s+j$, with reciprocal roots
and initial terms $L_{s+j-i}\alpha^i/L_{s+j}\le3^i$, to bound
$1/z_j$ as well. This proof is uniform in s and in the separation
of the roots.

## 4. A shorter prefix has both exponential margins

Put $Q_t=\sum_{i<t}u_i$. Since the exceptional intervals have
total length $o(N)$, (4) gives
$$
                      Q_t=\nu t+o(N) \quad(0\le t\le N)           \tag{5}
$$
uniformly. Positivity and the elementary upper multipliers 2 on
odd departures, $1/2$ on even departures, imply
$$
     1\le x_N\le 2^{2Q_N-N}X,\qquad
     Q_N\ge\frac{N-H/\log2}{2}\ge\frac{\gamma N}{2\log2}.
$$
Thus for all sufficiently large N, $\nu\ge\delta$ where
$\delta=\gamma/(4\log2)>0$. Choose a fixed $\theta>0$ small enough
that
$$
 (1+\theta)(1-\gamma/\log2)<1,\qquad
 (1+\theta)(1-\delta\log3/\log2)<1 .
$$
Restrict to $T=\lfloor(1+\theta)H/\log2\rfloor$ departures.
This is a proper prefix and $T\asymp N$. With $R_t=2^t/3^{Q_t}$,
(5) gives two strict bounds, for some fixed $\sigma>0$,
$$
      T\log2-H\ge\sigma N,\qquad
      \max_{0\le t\le T} R_t/X\le \exp(-\sigma N).                \tag{6}
$$
Indeed $\log R_t\le t(\log2-\delta\log3)+o(N)$, and
$\log2-\delta\log3>0$ for the nonempty range of (1).

On this shorter prefix use b as the rational reference on each
regular piece, and $0\mapsto C/2^j$ for each arbitrary piece of
length j. Clipping at T preserves the bounded number of pieces
and total endpoint log height $O_\eta(m+R)=o(N)$. The telescoping
identity [Compression (6)](../bridge/COMPRESSION.md) yields
$D\ge1$ and a bounded number of integer coefficients $b_i'$ with
$\log D+\sum_i\log\max(1,|b_i'|)=o(N)$ and
$$
      \left|D X+\sum_i b_i' R_{t_i}\right|_2\le2^{-T},
                              \qquad 0\le t_i\le T.
$$
The proof of the dichotomy [Compression (4)](../bridge/COMPRESSION.md)
uses no floor. Its first alternative is impossible by the second bound
in (6), since $|b_i'R_{t_i}|/(DX)\le\exp(-\sigma N+o(N))$.
The log quantity in its second alternative is at most $H+o(N)$,
which is $\le T\log2-\sigma N+o(N)$ by (6). Taking a sufficiently
small fixed tolerance there gives the contradiction. This proves (2).

## Scope

The proof works even if the trajectory drops below X or enters
a cycle inside the tested segment. It uses a *hypothetical* low-rank
fit to obtain (5). It gives no discrepancy bound for an unrestricted
ordinary word. In particular it gives no supply of such fits on a
trajectory that avoids descent.
