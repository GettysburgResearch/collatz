# A square-root log-modulus obstruction at shifted arrivals

**PROPOSED theorem.** We use exact local fits and a deliberately shifted ordinary anchor. This reaches total log precision $O(r\sqrt N)$, strictly below the linear scale for the ranks considered here. The proof uses [Compression](COMPRESSION.md), hence the classical p-adic Subspace Theorem. The lifting, Smith propagation and two-discrepancy calculation are elementary. The shift matters. A resonance for an unshifted state is given at the end.

## 1. Statement

Let $N=3n-3$, $X=x_0\to\infty$ and $N/\log_2 X\to c>1$ finite. Use shortcut states $x_t\ge X$ for $0\le t\le N$, with actual bits $u_t$. Put $A(i,j,k)=x_{i+j+k}$ on the side-$n$ cube. There are positive constants $K,C$ depending only on $c$, with $K$ integral, such that the following holds for every sufficiently large such segment.

For $1\le r\le N^{1/4}$ set
$$
                            L=30^{Kr}.
$$
Pick **any** date $j$ in $[0,N]$. At each prime $p>3$ select at most one precision $p^{a_p}$ dividing $x_j-L$. Suppose that at each selected precision the entire cube has an exact fit of slice rank $\le r$ in the models of [Budget §1](../../BUDGET.md). Put $M=\prod p^{a_p}$. Then
$$
                 \boxed{\qquad \log M\le C r\sqrt N.\qquad}       \tag{1}
$$
Equivalently one may take the deepest successful layer at each prime. This includes powers of small fixed primes and does not require the individual moduli to be large. The conclusion applies to a single actual date. In the range $r\le N^{1/4}$ the shift $L=X^{o(1)}$.

By [Budget §2](../../BUDGET.md) the full $(2n-1)$-by-$n$ sum-row matrix factors through at most $r$ coordinates at every selected precision. Hence every consecutive Hankel matrix with $r+1$ columns and sufficiently short row interval does as well, wherever it fits. We will also use that for any polynomial $F$ of degree $d\le r$ with coefficients in $\mathbb Z[1/6]$, every consecutive $(r+1)$-square Hankel matrix of $f=F(S)x$ factors through at most $r$ coordinates modulo each $p^{a_p}$. Indeed in the sum-row matrix take $r+1$ consecutive rows and $r+d+1$ consecutive columns, then apply the filter to the columns. The starting sum can be any integer from zero to $N-2r-d$ by varying the two offsets. Here $S$ denotes the forward shift.

We argue assuming $\log M>C r\sqrt N$, choosing $K$ first and then $C$ sufficiently large. All constants below are independent of $r,N$ unless indicated.

## 2. One rational lift near the anchor

Set $m=1000(r+1)^2$. Choose a length-$m$ interval of departures $[a,a+m)$ centered as nearly as possible on $j$, clamping $a$ to $[0,N-m]$. Start a rational trajectory at $Y_j=L$ and apply the actual affine branches in both directions on this interval. Then $Y_t\equiv x_t\pmod M$ and $Y_t\in\mathbb Z[1/6]$. The log height of every $Y_t$ is $O(m+Kr)$, and its denominator divides $6^m$.

Every $(r+1)$-square minor of the Hankel matrix of $Y$ on this window with columns $0,\ldots,r$ and rows $0,\ldots,m-r$ vanishes modulo $M$. The window fits by $m=o(n)$. Clearing the entries by $6^m$ gives integer minors of log absolute value at most $O(r^3+Kr^2)$ when nonzero. Since $r^3\le r\sqrt N$, they vanish rationally by choice of $C$. Thus [Lifting §§2–4](LIFTING.md), or the same trimmed recurrence and symmetric-square continuation over the rationals, gives a two-sided rational recurrence $Z$ of order $d\le r$ agreeing with $Y$ on
$$
                         I=[a+r,a+m-r].
$$
In detail, a kernel vector trimmed to its two nonzero ends extends an interval containing $I$ to an invertible recurrence. There are more than $(r+1)(r+2)/2$ consecutive departures satisfying the quadratic branch identity. The identity extends everywhere and a periodic choice $v_t$ of its branches exists by [Continuation §1](../../powers/CONTINUATION.md). The zero recurrence would give the same identity with $v=0$.

Write $b_t$ for the rational periodic reference of these bits and $w=Z-b$. At every phase $h(b_t)\le r\log6$ and $b_t$ is 2-integral by [Lifting (2)](LIFTING.md). Let $s$ be the point of $I$ nearest to $j$, so $|s-j|\le r$. Transport $b_s$ back to date $j$ by the actual affine path on this short interval, using inverse branches if appropriate. The result $\beta$ has height
$$
                 h(\beta)\le r\log 24 ,
$$
because each branch or its inverse multiplies a numerator-denominator bound by at most four. We have
$$
                 w_s=2^{e_2}3^{e_3}(L-\beta),
            \qquad |e_2|,|e_3|\le r.                            \tag{2}
$$
In particular $w$ is nowhere zero for large fixed $K$ and $d\ge1$. The extension $Z$ has terms in $\mathbb Z[1/6]$ since it follows the selected affine branches from a known point of $I$.

All trajectories of $v$ are of the form $b+\lambda w$. Both $b$ and $w$ belong to the shift span of $Z$, by the full-period projection in [Lifting §4](LIFTING.md). The monic minimal polynomial $F$ of $Z$ therefore annihilates every such trajectory. Its coefficients are in $\mathbb Z[1/6]$ and its constant term is a unit there. Indeed if $P$ is a period of $v$ and $q$ its number of ones, $F$ divides
$$
                       (T^P-1)(T^P-3^q/2^P).
$$
After scaling the roots by two it becomes a monic integral divisor of $(T^P-2^P)(T^P-3^q)$, proving both claims.

## 3. Propagating full prime-power agreement with bounded boundary loss

Put $f=F(S)x$ on $0\le t\le N-d$. It vanishes modulo $M$ on
$J=[a+r,a+m-r-d]$ by the initial agreement. We give the detail needed to avoid dividing by a possibly nonunit Hankel determinant.

Fix $p^a\Vert M$, calling its exponent $a_p$ below to avoid confusion with the window offset. For every $1\le b'\le a_p$ with $2b'r\le N-d$ we have
$$
 f_t\equiv0\pmod {p^{b'}}\qquad
 t\in\operatorname{hull}\big(J\cup[b'r,N-d-b'r]\big).            \tag{3}
$$
Use induction from depth zero. To the right of $J$, let $t$ be the first failure of the new precision within that hull. The $2r+1$ entries centered on $t$ all belong to the preceding hull and thus vanish at the preceding depth. The $r$ entries before $t$ vanish at the new depth. The Hankel square on these entries, divided by $p^{b'-1}$, is invertible modulo $p$ by its nonzero antidiagonal and zeros above it. Therefore the original square has all $r+1$ Smith orders exactly $b'-1$, contradicting factorization through $r$ coordinates at precision $p^{a_p}$ by [Profile §3](../../PROFILE.md). On the left use the last failing date and reverse the argument. The seed interval has more than $2r$ entries, so the opposite margin is always available. This proves (3).

Take
$$
       b'=\min\left(a_p,\left\lceil
                   10(r+1)\log3/\log p\right\rceil\right).
$$
Then $b'r\le20(r+1)^2$. Both end coefficients of $F$ are units modulo $p$, so (3) and the initial agreement propagate $x\equiv Z\pmod {p^{b'}}$ at least on $[20(r+1)^2,N-20(r+1)^2]$. At every actual bit discrepancy $u_t\ne v_t$ with both dates there,
$$
                           p^{b'}\mid 2x_t+1 .                    \tag{4}
$$
If $b'=a_p$ this suffices. Otherwise these discrepancies have mutual spacing at least $10(r+1)-1$, because for two at distance $h$ the odd nonzero integer $-3^q+2C+2^h$ from the intervening path has magnitude at most $3^{h+1}$ and is divisible by $p^{b'}$.

Consider a discrepancy at $t$ in the core of departures
$$
            \mathcal I=[40(r+1)^2,\ N-40(r+1)^2).
$$
In the latter case it is isolated with more than enough buffer. The $(r+1)$-square Hankel matrix of $f$ centered on $t+1-d$ has zero entries before the antidiagonal. Its antidiagonal is
$$
                      \Delta=(u_t-v_t)(2x_t+1)/2.
$$
All later entries are multiples of $\Delta$ in $\mathbb Z[1/6]$. To see this, start a $v$-trajectory at the actual input at $t$, and extend in both directions. The actual trajectory equals it in the left buffer, differs by $\Delta$ at $t+1$, and the difference then propagates homogeneously in the right buffer. The reference is killed by $F$ and $F$ is monic. The matrix is consequently $\Delta$ times an integral-at-$p$ matrix with determinant $\pm1$. Its factorization through $r$ coordinates forces $p^{a_p}\mid 2x_t+1$.

Thus **every** core discrepancy satisfies $M\mid2x_t+1$. There is an initial agreement inside the core since $m=1000(r+1)^2$. At each departure there the actual and selected branches act identically on $x_t$ modulo $M$, even at a discrepancy. The branches are invertible modulo $M$, hence
$$
           x_t\equiv Z_t\pmod M \quad\text{throughout the core},
       \qquad M\mid 2Z_t+1 \quad (u_t\ne v_t).                    \tag{5}
$$
Divisibility in the last expression is in $\mathbb Z[1/6]$.

## 4. Two distant discrepancies and a bounded clock error

Let $\gamma=(\log2)\min(1,c-1)/c>0$ and choose $\delta=\gamma/(40\log3)$. There must be two discrepancies in the core at dates $t,u$ with $|t-u|\ge\delta N$. Otherwise cover the two margins and all core errors by at most three intervals of total length $\le\delta N+O(r^2+1)$. Use arbitrary references $0\mapsto C/2^h$ on them and $b$ on the at most two remaining intervals. The total endpoint log height is at most $\delta N\log3+o(N)$, contradicting the explicit bound $(K'+1)L'+K'\log2\ge\gamma N-o(N)$ in [Compression §2](COMPRESSION.md) for $K'\le5$ pieces of total height $L'$.

Write $T_z=z-s$ and $Q_z$ for the signed sum of $v$ on the interval from $s$ to $z$. Thus $w_z/w_s=3^{Q_z}/2^{T_z}$. For $\rho=q/P$ we claim
$$
                         |Q_z-\rho T_z|\le r                      \tag{6}
$$
even if $P$ is huge. Indeed the sequence $a_z=2^{T_z}w_z/w_s=3^{Q_z}$ has shift dimension $f_0\le d$ and satisfies $a_{z+P}=3^q a_z$. Pass to the field $\overline{\mathbb Q}_3$ and divide $a_z$ by $(3^{1/P})^{qT_z}$ using any fixed $P$-th root. The normalized sequence is periodic of shift dimension at most $f_0$. Its monic minimal polynomial divides $T^P-1$, so its coefficients are 3-integral and its constant coefficient is a unit. The minimum 3-order in a window of $f_0$ consecutive normalized terms is independent of the window, by propagating that minimum in both directions. Those orders are precisely $Q_z-\rho T_z$, with successive differences of magnitude at most one. The order at $s$ is zero, proving (6).

## 5. A short product cannot equal one

For $z=t,u$ put
$$
       \lambda_z=-1/2-b_z,\qquad
       D_z=\frac{w_s}{\lambda_z}\frac{3^{Q_z}}{2^{T_z}}.
$$
The nonzero $\lambda_z$ have heights at most $r\log6+\log3$ by 2-integrality and the bound for $b_z$. By (5),
$D_z-1=(Z_z+1/2)/\lambda_z$. Reducing the depth $a_p$ by the maximum of $0,v_p(\lambda_t),v_p(\lambda_u)$ at each prime, down to zero if necessary, leaves a modulus $M'$ with
$$
              \log M'\ge\log M-2(r\log6+\log3),
                   \qquad D_t\equiv D_u\equiv1\pmod {M'} .      \tag{7}
$$
The latter rationals are units at every prime retained in $M'$.

By pigeonholing $iT_t+jT_u$, $0\le i,j\le\lceil\sqrt N\rceil$, there are integers $A,B$ not both zero with
$$
 R=\max(|A|,|B|)\le\lceil\sqrt N\rceil,\qquad
       |AT_t+BT_u|\le 3\sqrt N,\qquad |A+B|\ge\delta R/2.
$$
For the middle bound use successive sorted differences in an interval of length at most $2N\lceil\sqrt N\rceil$. For the last, subtract either $(A+B)T_t$ or $(A+B)T_u$ and use $|T_t-T_u|\ge\delta N$. Equation (6) implies $|AQ_t+BQ_u|\le 3\sqrt N+2rR$. Consequently $h(D_t^A D_u^B)=O_K(r\sqrt N)$ by (2).

For a nonzero rational $z$ write $\|z\|_*=|z|\,|z|_2\,|z|_3$. This is the ratio of the absolute numerator and denominator after removing all twos and threes. In particular $|\log\|z\|_*|\le h(z)$. We have
$$
                     \log\|w_s\|_*\ge Kr\log5 .                  \tag{8}
$$
Indeed by (2) it suffices to treat $L-\beta$. If $\beta=0$ there is equality. Otherwise the 2- and 3-orders of $L$ are larger than those of $\beta$ for large fixed $K$. Hence $|L-\beta|\ge L/2$ and $\log\|L-\beta\|_*\ge Kr\log30-\log2-2r\log24$, enough for (8).

It follows that
$$
  \big|\log\|D_t^A D_u^B\|_*\big|\ge
           (\delta R/2) Kr\log5 - 2R(r\log6+\log3)>0
$$
on choosing $K$ sufficiently large depending only on $c$. The rational $D_t^A D_u^B$ is not one. By (7) its difference from one has nonzero numerator divisible by $M'$. Its height bound proves $\log M'\le O_K(r\sqrt N)$, contradicting the assumed size for large $C$. This proves (1).

## 6. Why the shift is deliberate

Already a periodic branch model that never drops below its initial multiplicative floor can have an exact resonance at the unshifted anchor. Take the word
$$
                  111101111011011001001011
$$
of length $24$ with $16$ ones. Write $b_z=-C_z/(3^{16}-2^{24})$ for its fixed reference. At $z=0,13$ the numerators $C_z$ are $89188433,414482701$. At $z=13$ we have
$$
       2C_{13}-(3^{16}-2^{24})=3^2 C_0,
         \qquad q_{13}=10.
$$
With $s=0$ and synthetic input zero, $w_s=-b_0$, so $D_{13}=3^8/2^{12}$ is a rational power of the period multiplier $3^{16}/2^{24}$. The same resonance persists at that phase in later periods. For instance $D_{37}=D_{13}^3$. This defeats the unconditional step excluding exact equality of short products at the unshifted anchor. It is no example of an ordinary escape or of an actual rank fit.

The construction does not imply that the indicated local descriptions exist, or that primes of $x_j-L$ are prime divisors of the unshifted state. Its contribution is a smaller precision scale for the new anchors, together with the independent clock estimate (6).
