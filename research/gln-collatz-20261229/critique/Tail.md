# Use the invariant law before the last inverse stages

**Explore · PROPOSED.** The positivity and invariance in
[Torsion (7)–(8)][t] improve the necessary lower bound beyond
[Inverse](Inverse.md). We prove that for either Pareto experiment
of Torsion with a nonempty detected family, every joint limiting
array satisfies
$$
 \boxed{\quad
 \liminf_{L\to\infty}\frac1L\#
 \{6\le l\le L:\ \|\Delta_l J_l\|_1\ge 2^{-(4/25) l^2}\}>0.
 \quad}                                                         \tag{C19}
$$
Here $4/25=0.16$. The interpretation is the same as in
[Shape §1](../cutoff/Shape.md). Deducing a vanishing upper from
the original real and ternary sampling law is OPEN. No stationary
density estimate is needed for the Pareto statement.

The key is to detect an entropy deficit *after* the first
$f\simeq L/5$ exterior bits. Random words of that length already
supply essentially all the first $f$ bits of entropy. Their
odd count is close to $f/2$. Align them with a generally **shorter**
true word having that exact number of odd bits. The true word
can be discarded at a cost of only $f+o(L)$ bits for an ordinary
integer offset. The rest is encoded by a shorter parity string
under the given invariant law.

## 1. A bound for just the remaining inverse factors

Use $E_l,P_i$ as in Inverse. For integers $2\le f\le l-4$, put
$n=l-f$. Then
$$
      \|P_f^{-1}\cdots P_{l-1}^{-1}\|_{E_l,\,1\to1}
                     \le 2^{n^2/4+O(l\log l)}.                   \tag{C20}
$$
The implied constant is absolute. Indeed repeat (C15)–(C18)
for stages $f,\ldots,l-1$. The first $n-2$ distances satisfy
(C17). For $b\ge f-2$, at most $b+3-f$ of their least absolute
values are smaller than $2^b$. Thus the $j$-th smallest is at
least $2^{f+j-4}$ for $j\ge2$. The sum of the exponents for
$j=2,\ldots,n-2$ is $(n-3)(f-2)+(n-3)(n-4)/2$. Consequently
the base-two logarithm of the path bound is at most
$$
 n(l-2)-\frac{n(n-1)}4-(n-3)(f-2)-\frac{(n-3)(n-4)}2
                       +O(l\log l),
$$
which gives (C20).

## 2. A positive law and an integer offset

Let $K=\kappa(\mathbb Z_2)>0$ in Torsion and draw $X$ from
$\kappa/K$. This law is invariant for the shortcut
$T(2u)=u$, $T(2u+1)=3u+2$ on $\mathbb Z_2$. Denote its parity
bits by $E_s=T^s X\bmod2$ and $Q_i=\sum_{s<i}E_s$. By the
pointwise ergodic theorem $Q_i/i\to A$ almost surely,
where $\mathbb E A=\Pr(E_0=1)$. No ergodicity is assumed.
In fact
$$
                           w=\Pr(A\ge.63)>0.
$$
For this, sharpen the bound on the total mass in Torsion (7)
by using the strict drops through 256 in [Motion](Motion.md).
All ordinary starts in the detected family and all their states
exceed 256. Thus on the first $k$ odd blocks of an ordinary
launch $v$ the total gap length is at most
$\log_2 v+k\log_2(3+1/256)$. The same summation with triangular
weights gives $K\le W\log_2(3+1/256)$, while the odd mass is
$W$. Hence $\mathbb E A\ge1/\log_2(3+1/256)>.63$.

For each $f\ge2$ form the positive probability measure
$$
 \eta_f=2^{1-f}P_{f-1}\cdots P_1\Omega_*(\kappa/K)
$$
on odd binary integers. Its sample $Y$ uses $f$ exterior bits
$b_s$ from inside out, with $b_0=1-E_0$ and the rest fresh
independent fair bits. For a bit string $b$ of length $f$ put
$j=\sum_{s<f}b_s$ and
$$
 B(b)=\sum_{s<f} b_s 2^s 3^{\sum_{s<u<f}b_u}.
$$
The exterior operations and the true dynamics give
$$
      Y=3^j X+B(b),\qquad
      2^i T^i X=3^{Q_i}X+B(E_0,\ldots,E_{i-1}).                  \tag{C21}
$$
These equalities are in $\mathbb Z_2$, with the $B$ terms
ordinary nonnegative integers. The true bits need not behave
like independent fair bits.

Write $H_l(\eta)$ for entropy in bits of reduction modulo $2^l$.
We claim
$$
                           H_f(\eta_f)\ge f-o(f).                \tag{C22}
$$
Use one infinite fair sequence for the random bits. Almost
surely $j=f/2+o(f)$ and $\log_2(1+B(b))\le f+o(f)$.
Indeed the strong law gives the fair count approximation on
all prefixes up to $f$ with uniform additive error $o(f)$,
and the exponent in each summand is at most
$s+(f-s)(\log_2 3)/2+o(f)\le f+o(f)$. For fixed $j$ the list of
bits is determined by $B(b)$, since its parity gives $b_0$,
then removing $b_0 3^{j-b_0}$ and dividing by two recovers
the analogous integer on the remaining bits. Given $X,j$ and
$Y\bmod2^f$, $B(b)$ is known modulo $2^f$. On the event
$1+B(b)\le2^{(1+\epsilon)f}$ there are at most $1+2^{\epsilon f}$
possibilities. This event has probability tending to one.
On its complement use at most $2^f$ possibilities. The entropy
cost of the event indicator and $j$ is $O(\log f)$.
Since the $f-1$ random bits have entropy $f-1$ conditional
on $X$, this proves (C22) on letting $\epsilon\downarrow0$.

## 3. The larger level has a deficit

Take $f=\lfloor L/5\rfloor$. We show
$$
                 H_L(\eta_f)\le (1-w/10000)L+o(L).              \tag{C23}
$$
On $A\ge.63$ choose $i$ as the first index with $Q_i=j$.
Then almost surely
$$
 i=\frac{f}{2A}+o(L),\qquad
 C_i:=B(E_0,\ldots,E_{i-1})\le2^{f+o(L)} .
$$
For the second bound, the true prefix counts have uniform
additive error $o(L)$ on all indices up to $i$. The summands
in $C_i$ have binary logarithms bounded by
$s+(i-s)A\log_2 3+o(L)$, at most
$\max(i, j\log_2 3)+o(L)< f+o(L)$.
Thus $Y=2^i T^i X+B(b)-C_i$ exactly. To specify $Y\bmod2^L$
it suffices to give

- the integer $i\le L$,
- a signed integer offset of magnitude at most $2^{f+o(L)}$,
- the $L-i$ true parity bits from date $i$ through date $L-1$.

The last item determines $T^i X\bmod 2^{L-i}$ by the parity
bijection. Its fraction of ones is $A+o(1)$ by subtracting
the two prefix counts. By the binomial entropy bound, the
combined number of bits needed is at most
$$
      \big[1/5+(1-1/(10A)) H_2(A)\big] L+o(L) .
$$
One may also specify the number of ones with $O(\log L)$ bits.
The bracket is decreasing for $A\ge.63$. Indeed
$H_2'(A)\le\log_2(37/63)<-3/4$ on the interior, while
$1/(10A^2)<.26$. At $.63$ the bracket is below $.9999$,
using $H_2(.63)<.9508$.

For precision the almost sure error bounds can all be made
uniform on events inside $\{A\ge.63\}$ of probability tending
to $w$, with deterministic $o(L)$ bounds. For example apply
the ordinary convergence-in-probability criterion with
successively smaller fixed tolerances on successive tails.
The counting argument gives the stated entropy upper there.
Code the one event bit and use $L$ bits elsewhere. This proves
(C23). In particular there is no conditioning on a fixed
limiting frequency of probability zero.

## 4. Combine the estimates

Let $u_l=\|\Delta_l\pi_l\eta_f\|_1$ for this fixed $f$ and
$f<l\le L$. The conditional binary entropy inequality of
Shape §1 gives
$$
   0\le1-(H_l(\eta_f)-H_{l-1}(\eta_f))\le u_l\le1.
$$
Summing (C22) and (C23) in this difference yields
$\sum_{l=f+1}^L u_l\ge wL/10000-o(L)$. In particular
$u_l\ge w/20000$ on a positive proportion of the levels, even
after deleting $f+1,f+2,f+3$. At each retained level,
$$
 u_l\le \frac{2^{1-f}}K
             2^{(l-f)^2/4+O(l\log l)}\|\Delta_l J_l\|_1
$$
by (C20) and the exact factorization in Torsion. Since
$f\ge l/5-1$, the quadratic cost is at most $(4/25)l^2+O(l)$.
To remove the lower-order losses in (C19), choose instead
$f=\lfloor(1/5+10^{-5})L\rfloor$ throughout §§3–4.
The entropy bracket becomes
$c+(1-c/(2A))H_2(A)$ with $c=1/5+10^{-5}$. It is still
decreasing in $A$, and still below $.9999$ at $.63$
by the same numerical bound. The quadratic coefficient is
now strictly less than $4/25$. This proves (C19).

For the constants in §3 one may directly check
$63^4>8\cdot37^4$ and
$100^{10000}<2^{9508}63^{6300}37^{3700}$.
The slight change of $f$ is made *before* taking the entropy
difference. The observed $J_l$ itself is unchanged. The critical
loss remaining is that (C19) still allows very rapid decay
at every level.

[t]: https://github.com/GettysburgResearch/collatz/blob/bf01a2792f1f0bf771f190e1cf0d4162f955a7d9/research/gln-collatz-20261229/cutoff/Torsion.md
