# At the exact threshold, a tie in slope retains the additive term

**PROPOSED, conditional on [Entrance](ENTRANCE.md) and [Profile](PROFILE.md).** The bulk profile there does not directly describe its value at a particular integer tied to the endpoint. We calculate the joint distribution of the incoming mass at a random threshold and the mass it joins when that threshold decreases by one. An entropy identity shows that the rare large transfers do not hide any part of the average information loss. See [Weighted flips](WEIGHTED.md) for what these observations can detect about the ultimate basin.

## 1. The incoming and receiving weights

Use $e_r,w_r,S(r),m_r$ from [Flow](FLOW.md). Put
$$
 X_r=r w_r,\qquad
 Y_r^*=\begin{cases}r e_r(S(r))&S(r)<\infty,\\0&S(r)=\infty.\end{cases}
$$
The star distinguishes the receiving weight from the landing **state** $Y_r(x)$. Both use ordinary trajectories. For $p>1$ and $x,y\ge0$ put
$$
 J_p(x,y)=(x+y)^p-x^p-y^p,\qquad
 J_1(x,y)=(x+y)\log(x+y)-x\log x-y\log y
$$
with $0\log0=0$. The logarithms are natural, so $J_1$ measures entropy in nats. The functions are homogeneous of degrees $p$ and one, respectively. In particular $J_2(X_r,Y_r^*)=r^2 J_r$ in the notation of Flow.

Write $K$ for the limiting table of [Profile (1)–(4)](PROFILE.md). Extend the definition to the left endpoint with the same **strict** suffix test, so
$$
             L(z)=K(1,z)=\tfrac12 K(2,2z).
$$
This follows already at finite depth by removing the last step, necessarily a halving. Use a uniform ternary integer $Z$ and an independent binary stream of fair bits. Read the binary stream as a parity word up to its first multiplier below one. This is finite almost surely, since the mean log multiplier per bit is $-\nu<0$. The last step is a halving. Denote the preceding word by $w$.

If $w$ is empty put $Y^*=0$. Otherwise its multiplier $a=a_w$ satisfies $1<a<2$. Its endpoint as an affine map is $F_w(z)=a z+B_w$. Use the following receiving profile on the cylinder where $w$ is legal,
$$
    R_w(v)=K(a,v)+a\sum_{u} L(I_u v).                              \tag{1}
$$
Here $u$ runs over words legal at $v$, with the same length and odd count as $w$, whose nonempty prefixes have multiplier above one and whose additive term $B_u$ is strictly **less** than $B_w$. Define
$$
                   X=\frac{L(Z)}{\nu},\qquad
       Y^*=\frac{R_w(F_w Z)}{a\nu}\quad(w\ne\varnothing).
$$

**Result.** For $r$ uniform on the integers in $[M,2M)$ as $M\to\infty$,
$$
                    (X_r,Y_r^*)\Longrightarrow(X,Y^*).             \tag{2}
$$
Put $I_p=\tfrac12\int_1^2\int (K(s,z)/(\nu s))^p\,dm(z)\,ds$, with $m$ Haar probability on $\mathbb Z_3$. Then
$$
 \begin{aligned}
 \mathbb E J_p(X,Y^*)&=(p-1)I_p &&(p>1),\\
 \mathbb E J_1(X,Y^*)&=1. &&
 \end{aligned}                                                    \tag{3}
$$
For $1\le p<1/(1-\eta)$, $\eta=.08873$, the empirical expectations in (2) converge to the values in (3), and the corresponding nonnegative random variables are uniformly integrable. The formula for the limiting model at $p=2$ alone gives **no** empirical second-moment convergence. This distinction is important for the merger sum in Flow.

## 2. Which words survive at a tie?

For any allowed nonempty $w$ use the table (1) of Profile with the suffix condition on a nonempty suffix $u$ replaced by
$$
                        (a_u,B_u)<(a_w,B_w)
$$
in lexicographic order. Its limit is (1). To check this, start with the table at $s=a$, which omits all ties. A tied suffix has the very same length and grade as $w$ by unique factorization. Its proper suffix multipliers have to be below $a$, exactly the requirement that all nonempty proper prefixes of this tying word have multiplier above one. Any bits preceding the tying word have to pass the suffix test with threshold one. This gives each extra summand in (1) by removal of the tied suffix. The equality of additive terms at the same clocks would force identical words, since the input residue modulo $2^{|w|}$ would be the same. In particular one must exclude the word $w$ itself.

The split at the first maximum used in Profile (7) applies also to this modified table. A strictly contracted extension of a tying suffix has strictly smaller multiplier. Thus replacing the strict record row by $\Lambda$ as in Profile §3 gives the same series proof and $L^1(m)$ convergence. Equivalently take limits after removing the finitely many tied suffixes. Evaluation on $F_w Z$ costs at most a fixed factor $3^{q(w)}$ for each fixed $w$, since that variable is Haar conditional on its cylinder.

At real threshold $r$, suppose the first drop is achieved by $w$ followed by a halving. The corresponding pre-halving endpoint is $v=a_w r+B_w$. For a fixed-length inverse word, the requirement that its suffix $u$ start above $r$ is
$$
                         a_u r+B_u<a_w r+B_w .
$$
For all sufficiently large $r$ this is precisely the lexicographic test, including its strictness. Using only the real ratio $v/r\to a_w$ would miss the second term in (1). For the incoming weight, $v=2r$ and no suffix multiplier is exactly two.

**An actual tie.** The two starts $r=21433890607292059$ and $r+4$ stay strictly above themselves through 53 shortcuts with 34 odd departures apiece. Both reach $39685686757782878$ at that date, then halve below $r$. The multipliers at every positive date through 53 are greater than one. The integer affine constants at that date are $104486555760859405$ and $37777828962193129$ respectively. Their difference is $4\cdot3^{34}$. Thus the word from the larger start has the smaller additive term. At threshold $r$ its history is allowed in the receiving mass, while the history from $r$ itself is excluded. All these facts persist when adding any nonnegative multiple of $3\cdot2^{54}$ to both starts. Both are units on that progression, so the extra term has positive mass. This shows why the boundary convention in (1) can affect a limiting law.

## 3. Why the moving endpoint can be used

Fix a nonempty $w$ from §1 and let $r$ vary in its parity cylinder, including the final halving. For all large $r$ this indeed specifies the first descent because the multipliers before the final step exceed one and the last is strictly below one. Each fixed cylinder has its usual binary frequency and is asymptotically uniform in every fixed number of trits by coprimality. The empty word corresponds to even $r$, for which $Y_r^*=0$. The probability of taking more than $l$ steps before crossing the multiplier threshold is exponentially small in $l$ in the fair model by the binomial tail. Thus it suffices to justify the approximation on each **fixed** cylinder, for $v(r)=2r$ or $v(r)=a_w r+B_w$.

Use the exact sum of [Entrance (7)](ENTRANCE.md#5-entropy-and-limiting-laws) at the threshold $r$, with $\beta_0=22/35$. For a fixed cutoff $l$, keep the terms with remaining length $j<l$. After multiplication by $r$ their contribution differs by $o(1)$ from the corresponding truncated series for $X$ or $Y^*$, evaluated at the trits of $r$. Indeed for each such word $u$ the cut state $z=I_u v(r)$ satisfies $1/z=a_u/(v(r)-B_u)$, and $\lambda_z=\Lambda(z)+O(1/z)$ by Profile §4. The eligibility tests stabilize as in §2. Uniform approximation of $\Lambda$ by finite-trit rows now suffices, even though $r$ is an ordinary integer.

It remains to bound long remaining words. This is not a consequence of sum-norm convergence for a single fixed threshold. We use the following argument to avoid counting a long path too often as the cutoff varies.

* Discard the $r$ for which $v(r)$ stays at least $M$ for the next $k=\lfloor\log_2 M\rfloor$ steps. There are $o(M)$ of them. Indeed $M\le v(r)\le4M$, and multiplication of the real step corrections through $k$ gives $3^{Q_k}2^{-k}\ge \frac14(1+1/(3M))^{-k}$. The parity bijection on complete periods of length $2^k$ and a binomial tail bound the count by $O(M^{1-\epsilon})$. The map $r\mapsto v(r)$ is injective on this fixed cylinder.
* For remaining $r$, each possible cut state $z>M$ contributes at most $k$ times across the thresholds. After the earliest such pre-halving endpoint its trajectory goes strictly below $M$ within $k$ steps, precluding every further contribution after that. At fixed $j$ the contribution is unique by injectivity.
* For $2^b\le z<2^{b+1}$ and $j\ge b$, the prefix bias $Q_b(z)\ge\beta_0 b$ bounds the total sum of $1/z$ over these cut states by $O(2^{-\epsilon b})$ per octave, before the multiplicity $k$. Summing gives $o(1)$ even with that factor. For $l\le j<b$, fix $j$ first. Then $M<z\le4M\,2^{\gamma_0 j}$ with $\gamma_0=1-\beta_0\log_2 3$, and the first $j$ parities give a cost $O(e^{-c j})$ per octave. The number of such octaves is $O(1+j)$. Sum using multiplicity one at each fixed $j$.

Since $u(z)\ll1/z$ and $r/M\le2$, this bounds the mean contribution of the omitted terms on the retained set by $O(e^{-c' l})+o(1)$. It proves convergence in probability of the truncation error as first $M$ and then $l$ grow. The discarded set was estimated only in **count**, so this reasoning by itself does not prove convergence of the means. Combining the two endpoints on each fixed cylinder gives (2). The proof also shows that $X_r,Y_r^*$ can be approximated in probability by functions of $r$ modulo fixed powers of two and three, with the same approximants for the limiting variables.

## 4. Accounting for every jump in the real coordinate

The series in Profile §3 writes $K(s,z)$ for almost every $z$ as a constant plus a sum of increasing step functions of $s$, with summable jump sizes. For $1<a<2$ a jump is possible only at a multiplier $a=a_w$ as in §1. It has size
$$
                 K(a+,v)-K(a,v)=a\sum_w L(I_w v),                \tag{4}
$$
summing over all words at this multiplier with every nonempty prefix multiplier above one and legal at $v$. To justify (4) directly, the tied-suffix argument of §2 works with all ties included. In the series representation this means replacing the strict bound $<a$ by $\le a$. The resulting series is the right limit by dominated convergence on the nonnegative summable terms. One can take all countably many multiplier tests simultaneously.

For $p>1$, all powers are integrable by Profile (4). For a fixed $v$ the increments of $K^p$ are still purely atomic, since on its finite range taking the power is Lipschitz. Split each jump into its contributions in increasing order of $B_w$. By (1), the height just before that contribution is $R_w(v)$. Write $F(s)=\int K(s,v)^p\,dm(v)$. Integration by parts and $F(2)=2^p F(1)$ give
$$
     2\nu^p(p-1) I_p
     =\sum_{1<a<2} a^{1-p}\big(F(a+)-F(a)\big)-F(1).              \tag{5}
$$
There is no multiplier equal to one or two for a nonempty word. After the change of variable $v=F_w(Z)$ on the legal cylinder for $w$, its term in the sum is
$$
     a^{1-p}3^{-q(w)}
       \mathbb E\big[(R_w(v)+aL(Z))^p-R_w(v)^p\big].
$$
Here $v=F_w(Z)$ in the expectation. The coefficient times $a^p/2$ is $2^{-|w|-1}$, precisely the probability of $w$ followed by the halving. The nonempty words have total probability $1/2$. Thus the $F(1)$ subtraction in (5) removes exactly the self-powers $L(Z)^p$ for those words. This proves (3) at $p>1$.

As $p\downarrow1$, $J_p(x,y)/(p-1)$ tends to $J_1(x,y)$. For $1<p\le p_0$ these quotients are bounded by $J_1+J_{p_0}/(p_0-1)$ up to a fixed constant. For example use $p\int_0^x\int_0^y(u+v)^{p-2}\,du\,dv$ and split at $u+v=1$. To avoid assuming integrability of $J_1$, first apply Fatou to (3), using $I_1=1$ from Profile. Then dominated convergence applies and gives the second line of (3).

## 5. Matching the integer averages

At finite thresholds put $C_r(p)=\sum_{y\le r}e_r(y)^p$ over finite sites. Just as in Flow (5), for $p>1$ we have
$$
 \sum_{r>M}J_p(w_r,e_r(S(r))\mathbf1_{S(r)<\infty})
       = C_M(p)+\sum_{r>M}m_r^p .
$$
In the stated empirical range $C_M(p)\sim I_p M^{1-p}$ by Profile (6), and the second term is at most $g_M^p=O(M^{-\eta p})=o(M^{1-p})$. Partial summation against $r^p$ on $[M,2M)$ gives
$$
             \frac1M\sum_{M\le r<2M} J_p(X_r,Y_r^*)
                          \longrightarrow (p-1)I_p .
$$
In detail, the successive differences of $r^p$ are $p r^{p-1}(1+o(1))$ and the two endpoint terms together are $-I_p M+o(M)$ before division. Matching this limit with (3) and using (2) proves uniform integrability at these powers. Finally $J_1(x,y)\le C_p J_p(x,y)^{1/p}$ by homogeneity and continuity on $x+y=1$, since near $x=0$ the ratio is $O(x^{1-1/p}\log(1/x))$, and likewise at $y=0$. This proves uniform integrability and convergence at one too.

[check_tangent.py](check_tangent.py) verifies the tie ordering and jump-weight identity at finite depths. The tests of finite words do not establish the moving-cutoff limit.
