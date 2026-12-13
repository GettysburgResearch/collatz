# Rational multipliers and the centered 64 to 81 model

**PROPOSED written theorem.** Consider integers $a>b\ge2$,
coprime, and the recurrence
$$
                     b X_{i+1}=a X_i+d_i                         \tag{1}
$$
with ordinary integer states, possibly signed, and $d_i$
in a fixed finite set of integers. Let $p_N(n)$ be the
number of different contiguous n-words in $d_0,\dots,d_{N-1}$.
Put $\gamma=\log_b a>1$ in this note.

We apply [HEIGHT_COST](HEIGHT_COST.md) with its classical
Subspace Theorem and S-unit inputs. This is a separate
extension of the [centered factor-complexity packet](../../integrated/factor-complexity/README.md).
We do not assume the source-dependent reconstruction claims
there. The proof concerns (1) directly.

## 1. Bounds

If the trajectory is unbounded, its infinite digit tape has
$$
                            p(n)/n\longrightarrow\infty.          \tag{2}
$$
For any fixed $0<\rho<1$ and any sequence $n/N\to\rho$,
$$
        \liminf_{N\to\infty}\frac{p_N(n)}{N}
            \ge \frac{(\gamma-1)(1-\rho)}{\gamma(2\gamma-1)}.     \tag{3}
$$
Thus the coefficient remains positive even as $\rho$ decreases
to zero **after** the large N limit. The theorem concerns
the actual input digits in (1). There is no distributional
assumption and uniqueness of the next digit from X is not
required.

### Centered binary itineraries

Take a binary tape v and an integer solution of
$$
                64 X_{i+1}=81 X_i+v_i-v_{i+1}.                    \tag{4}
$$
If v is nonconstant, the solution must be unbounded. Indeed
$X_0=0$ would force $X_i=0$ and $v_i=v_{i+1}$ at every step,
by integrality. For $|X_0|\ge1$ we have
$|X_{i+1}|\ge(81|X_i|-1)/64>|X_i|$.
A length-n factor of the difference tape is determined by
the corresponding length-$(n+1)$ factor of v. Thus (2) and
(3) hold for v as well, shifting lengths and observation
sizes by one. In (3) the coefficient before $1-\rho$ is
about $0.048$.

This also gives a direct necessary condition for stabilization.
For a prescribed v, solving (4) for the first k dates selects
one residue of $X_0$ modulo $64^k$ by coprimality, and those
residues are compatible. In detail,
$$
      81^k X_0+\sum_{j<k}64^j81^{k-1-j}(v_j-v_{j+1})
                              \equiv0\pmod{64^k}.
$$
Reducing to each shorter length and cancelling the extra
power of 81 shows that (4) yields integer states at all
dates through k. Thus eventual constancy of the least residue
representatives, equivalently eventual zero appended base-64
digits, gives a single ordinary integer satisfying every
one of these congruences. For **nonconstant** v this is
impossible whenever $\liminf p_v(n)/n$ is finite. The two
constant tapes remain exceptions, both realized by zero.
The conclusion strengthens the asymptotic exclusion range in
the centered model. It makes no identification of the model
with arbitrary Collatz trajectories.

### The rational multiplier three halves

For any real $\xi\ne0$ put $X_i=\lfloor\xi(3/2)^i\rfloor$ and
$d_i=2X_{i+1}-3X_i$. The solution is unbounded and
$d_i=3\{\xi(3/2)^i\}-2\{\xi(3/2)^{i+1}\}$ is an integer in
$\{-1,0,1,2\}$. Thus (2)–(3) hold with $\gamma=\log_2 3$.
In particular if all fractional parts belong to $[0,1/2)$,
as in Mahler's Z-number problem for positive $\xi$, the tape
is binary and must have these complexity properties.
This does not decide existence.

## 2. The finite height bound

We prove, for fixed $B,D\ge0$, uniformly over finite paths
satisfying $|X_0|\le b^{Bn}$ and $p_N(n)\le D n$ with $N\ge n$,
$$
      \max_{i\le N-n} n^{-1}\log_b(1+|X_i|)
         \le\gamma\max(B,\gamma D)+\gamma(\gamma-1)D+o(1).         \tag{5}
$$
We detail the changes to [HEIGHT_COST](HEIGHT_COST.md).

First use S consisting of the real place and all prime
divisors of ab. Use base-b logs for all local weights in
HEIGHT_COST §§1–2, retaining $|p|_p=p^{-1}$. The primitive
relation bound (3) there has the identical proof. The only
inputs involving places are that the sum of the weights
of each monomial over S is zero and that the Subspace Theorem
applies to the fixed bases of linear forms at those places.
Real log evaluation of a nonzero Laurent polynomial still
follows by the same one-column replacement at infinity.

In HEIGHT_COST §3 allow a signed nonzero integer z and put
$S_b=\{p:p\mid b\}$. The conclusion there becomes
$$
                   -\sum_{p\in S_b}\beta_p(Z)
                               \le\beta_\infty(z)+H .             \tag{6}
$$
Indeed use the coefficient of z at **every** prime in $S_b$
and the coefficient of Z at every remaining place. When
z is independent of the dictionary, its coefficient in Z
is one. Otherwise exchange it into the dictionary as in §3
there, using the common leading real monomial in numerator
and denominator of that coefficient. Summing the bounds on
$\sigma_v(Z)$ in the primitive relation gives
$\sum_{p\in S_b}(\beta_p(z)-\beta_p(Z))\le H+h(z)$ in both
cases. The remaining finite-place weights of z are nonpositive
by integrality, proving (6).

Take the road decomposition and subdivisions of HEIGHT_COST
§4 with a small fixed $\theta>0$. The graph proof works for
a fixed finite alphabet. At most one vertex has no outgoing
edge, so the sum of the positive excesses of outdegrees above
one is at most $1+p_N(k+1)-p_N(k)$. The same holds for
indegrees. Thus the number of distinguished vertices and
roads remains bounded. The different roads have total length
at most $(D+\theta)n$, as there.

For a word w of length l its affine action is now
$$
     b^l X'=a^l X+C_w,\qquad
     C_w=\sum_{j<l}a^{l-1-j}b^j d_j,\qquad |C_w|\ll a^l .
$$
Use $C_w/a^l$ as correction label for a subdivided road
and $C_w/(b^l-a^l)$ as fixed point for a short word whose
power is retained. Clear only the short fixed-point
denominators, by $D_n$ of size $b^{o(n)}$. All dictionary
labels are integral outside S, have real weights at most
zero, and their total h cost is at most $\gamma(D+\theta)$
in the limit by the same count of lengths.

Finally use the last upward crossing argument of HEIGHT_COST
§5 for $\log_b(1+|X|)$. If $|d_i|\le M$, then for
$A\ge\max(1,M/(a-b))$ we have
$$
                    |X_{i+1}|+A\le(a/b)(|X_i|+A).
$$
Thus increases per step of $\log_b(|X|+A)$ are at most
$\gamma-1$, while subdivided pieces have length at most
$\theta n$. For clarity, put $H_0=\gamma(D+\theta)$,
$m=\max(B,H_0)+(2+\gamma)\theta$ and
$K_0=m+H_0+(1+\gamma)\theta$. A fixed violation of (5)
for sufficiently small $\theta$ permits a start at a
piece boundary just after the last date below log level mn
on the way to a maximum through $N-n$. The start log is
between mn and $(m+(\gamma-1)\theta)n+O(1)$. There is
room to stop at a piece boundary between $K_0 n$ and
$(K_0+\theta)n$ steps later, since
$$
           m+(\gamma-1)\theta+(\gamma-1)(K_0+\theta)
               \longrightarrow
                 \gamma\max(B,\gamma D)+\gamma(\gamma-1)D
$$
as $\theta\downarrow0$.

Use $z=D_n X$ at the start and $Z=D_n V_* X'$ at the end,
where $V_*=(b/a)^{\text{length}}$. Every prefix multiplier
has real weight at most zero. Thus the correction $Z-z$,
if nonzero, has real weight at most zero and satisfies the
gap condition HEIGHT_COST (5). Apply (6), obtaining
$$
                 K_0\le-\sum_{p\in S_b}\beta_p(Z)
                      \le m+(\gamma-1)\theta+H_0 .
$$
The lower bound uses $X'$ integral and
$\sum_{p\mid b}v_p(b)\log_b p=1$. This contradiction proves
(5).

## 3. Passage to infinite words

If $p(n)/n$ had finite lower limit, take D larger than that
limit and n sufficiently large with $p(n)\le D n$. Applying
(5) at this n to every finite observation would bound the
whole trajectory, proving (2).

In fact any unbounded solution of (1) has
$\log_b(1+|X_i|)=(\gamma-1)i+O(1)$. Indeed
$(b/a)^i X_i$ tends to a limit by summing a geometric tail
of bounded digits. If the limit were zero the tail bound
would give $X_i=O(1)$. Now whenever $n/N\to\rho>0$,
$p_N(n)/n$ stays bounded. On any subsequence with ratio
tending to d, apply (5) with $D>d$ and B arbitrarily small.
The growth through date $N-n$ gives
$(\gamma-1)(1-\rho)\le\gamma(2\gamma-1)d\rho$, proving (3).
