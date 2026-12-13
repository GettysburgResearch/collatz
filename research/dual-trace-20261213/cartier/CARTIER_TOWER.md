# A unipotent curve tower for ordinary Collatz

**PROPOSED written results.** The row recursions and recurrence tests in [Cartier.lean](Cartier.lean) are checked in Lean 4.36 with Std. The geometry and dimension estimates below are written arguments. No conclusion on Collatz is claimed.

The two comparisons here involve actual finite-dimensional spaces in characteristic two. One reads a Cartier orbit of holomorphic differentials as a binary word calculation. The other extracts a second operator from Galois action and compares a joint rank to the number of positive components. The tower has one branch point, explicit ramification, and a polynomial upper bound on the index of nilpotence of Cartier. That upper bound alone does not give the needed **lower** bound on selected Cartier lifetimes.

Write
$$
 T(2v)=v,\qquad T(2v+1)=3v+2,\qquad
 Q_t(x)=\#\{0\le a<t:T^ax\text{ is odd}\},\qquad \lambda=\log_2 3.
$$

## Statements accessible from the power series

Define in $\mathbb F_2[[X]]$
$$
 y_0=1,\qquad
 y_j=\sum_{0\le d_1<\cdots<d_j}
    X^{\sum_{i=1}^j2^{d_i}3^{j-i}},\qquad
 \omega_{j,x}=X^{3^j x}y_j\,dX/X\quad(x\in\mathbb Z_{>0}).
$$
With $d_j<n$ these supports are the carry exponents of the [complete modulus trace](https://github.com/GettysburgResearch/collatz/blob/cbf7843dc5a6412dd26eca9495b1327db9d40f33/research/astra-global-rigidity-20261128/cycles/COMPLETE_MODULUS_TRACE.md) and [aggregate transfer](https://github.com/GettysburgResearch/collatz/blob/3d700eaf6aac6617cab81b59cbeb8f75c5d38aaf/research/astra-collision-factor-bridge-20261128/factoring/AGGREGATE_PROFILE_TRANSFER.md). Each exponent recovers $d_1$ by its 2-adic valuation. Subtract its first summand and continue. In particular no repeated term on one level cancels. The split $d_1>0$ versus $d_1=0$ gives
$$
 y_j^2+y_j=X^{3^{j-1}}y_{j-1}^2,\quad y_j(0)=0\qquad(j\ge1).            \tag{1}
$$
For background on characteristic two in this project see also the [finite support test](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_c/CHARACTERISTIC_TWO_SUPPORT_TEST.md).

Use the even section $C(\sum a_m X^m\,dX/X)=\sum a_{2m}X^m\,dX/X$. Write $L\omega_{j,x}=\omega_{j-1,x}$, taking negative levels to be zero. Sections below construct $C$ and $L$ geometrically and prove independence of the indicated forms. Directly from (1),
$$
 C\omega_{j,x}=\omega_{j-(x\bmod 2),T(x)},\qquad
 C^t\omega_{j,x}=\omega_{j-Q_t(x),T^t(x)}.                           \tag{2}
$$
Indeed an even $x$ selects $y_j^2$ and an odd $x$ selects $X^{3^{j-1}} y_{j-1}^2$ for $j\ge1$. An odd $x$ at level zero is killed. In particular $C,L$ commute on this span.

**Lifetime criterion.** Let $\ell_j(x)=\max\{t:C^t\omega_{j,x}\ne0\}$. Then

* Upon hitting 1, $\ell_j(x)=2j+O_x(1)$.
* Upon entering another cycle, of primitive shortcut period $n$ with $q$ odd departures, $\ell_j(x)=(n/q)j+O_x(1)$ with $\lambda<n/q\le\log_2(10/3)<7/4$.
* On a nonrepeating orbit, $\ell_j(x)-\lambda j\to-\infty$.

Consequently it would suffice to prove $C^{\lceil 7j/4\rceil}\omega_{j,x}\ne0$ for each fixed $x$ and arbitrarily large $j$. The same test with exponent $\lceil\lambda j\rceil$ for every $x$ is equivalent to eventual periodicity of all positive trajectories.

**Joint rank criterion.** Fix $r\ge1$, and for $h\ge1$ form the dimension over $\mathbb F_2$
$$
 d_r(h)=\dim\operatorname{span}\left\{C^{h+a}L^b\omega_{2h,x}:
       a,b\ge0,\ a+b<h,\ 1\le x\le r\right\}.                   \tag{3}
$$
This can be taken in the space of holomorphic differentials of the single curve at level $2h+\lceil\log_3(r+1)\rceil+2$. Let $e_r$ count distinct nonperiodic components meeting $[1,r]$ and $p_r$ be the sum of the primitive periods of the other components meeting that interval, counted once per cycle. Two positive integers are in the same component if their forward orbits meet, possibly at different times. Then
$$
 \begin{aligned}
 d_r(h)&=e_r h(h+1)/2+O_r(h),\\
 d_r(h)&=p_r h+O_r(1)\qquad(e_r=0).
 \end{aligned}                                                     \tag{4}
$$
In particular, Collatz is equivalent to $\liminf_{h\to\infty}d_r(h)/h<3$ for every fixed $r$. When it holds that limit exists and equals two. To force eventual periodicity alone it suffices to show $\liminf d_r(h)/h^2<1/2$ for every $r$.

### Proof of the lifetime criterion

An orbit has infinitely many odd departures since it stays positive and cannot halve forever. By (2) $\ell_j$ is the zero-based date of odd departure number $j+1$. For periodic tails the two formulas follow by counting laps, using $1\to2\to1$. On an $n$-cycle, telescoping gives
$$
 n=\sum_{\text{odd }v\text{ on cycle}}\log_2(3+1/v).
$$
In another cycle each odd $v$ is at least three.

For a simple orbit there is a uniform bound on $\sum_{a\ge0}1/T^a x$. Here is a short version of the [octave estimate](../README.md). On $[2^m,2^{m+1})$, length-$m$ parity vectors run through all binary vectors exactly once. Each length-$i$ residue class modulo $2^i$ splits evenly into the two possible next parities because changing a launch by $2^i$ changes its $i$-th iterate by the odd integer $3^{Q_i}$. The number with more than $3m/5$ odd departures is at most $3^m/2^{3m/5}$ by summing $2^{Q_m}$ over the octave. For the remaining launches their $m$-th images are bounded above by $2\cdot3^{3m/5}+(3/2)^m$ from the affine recursion. On the simple orbit these images are distinct. All three bounds are $O(2^m\rho^m)$ for some absolute $\rho<1$. Sum over $m$. At $t=\ell_j$ we now have
$$
 t=\lambda j+\log_2 x-\log_2 T^t x+
       \sum_{0\le a<t,\ T^a x\ {\rm odd}}\log_2(1+1/(3T^a x)).
$$
The sum is uniformly bounded and $T^t x\to\infty$, as required.

## The curve tower and its ramification

Let $K_N=\mathbb F_2(X,y_1,\ldots,y_N)$ and take its smooth projective model. At each step the Artin–Schreier extension (1) has degree two, and is unramified over all finite places. At infinity there is exactly one place $P_N$, rational and totally ramified over the line. Thus the models are geometrically integral, with
$$
 \begin{aligned}
  h_j&=(3^j-1)/4,\qquad v_{P_N}(y_j)=-2^N h_j\quad(0\le j\le N),\\
  D_N&=v_{P_N}(dX/X)=\frac{3\cdot 6^N-5\cdot2^N-8}{10},\\
  g_N&=\frac{3\cdot6^N-15\cdot 2^N+12}{20}.
 \end{aligned}                                                     \tag{5}
$$
Here $v$ is normalized to take values in $\mathbb Z$ and a local uniformizer differential has valuation zero.

**Proof.** Start with $D_0=-1$. Over finite places (1) is integral with derivative one in the unknown. For the $j$-th extension work at $P_{j-1}$ with a parameter $t$. Its right side $f$ has pole order
$$
 M_j=2^{j-1}(3^{j-1}+2h_{j-1})=(6^j-2^j)/4 .
$$
Since $df=f\,dX/X$, the largest odd pole exponent of $f$ is
$$
 b_j=M_j-D_{j-1}-1>M_j/2
$$
by substitution from (5). Indeed differentiation kills the even Laurent terms and lowers odd exponents by one. All higher pole terms have even exponent, and subtracting $u^2+u$ for a suitable polar polynomial $u$ in $t^{-1}$ removes them without touching order $b_j$. Write $z=y_j+u$ and $f'=f+u^2+u$. The equation $z^2+z=f'$ with odd pole $b_j$ forces ramification index two by valuations, also proving degree two. The residue degree remains one. From the original equation, $y_j$ has new pole order $M_j=2^j h_j$.

The element $s=t^{(b_j+1)/2}z$ is a uniformizer upstairs. In differentiating it, the two coefficients of $dt$ have upstairs valuations $-1$ (or the coefficient vanishes) and $-b_j-1$, respectively. For the latter use $dz=df'$ and the odd leading pole. Thus $v_s(dt)=b_j+1$ and
$$
 D_j=2D_{j-1}+b_j+1=D_{j-1}+M_j.
$$
This gives (5) by summing. At finite places the divisor of $dX/X$ consists of the simple poles over zero, of total degree $2^N$. Its degree is $2g_N-2$, proving the genus formula.

In particular $\omega_{j,x}$ is holomorphic on this model exactly when
$$
                         3^j x+h_j\le D_N/2^N                       \tag{6}
$$
for $N\ge j$. The level specified after (3) suffices for every $j\le2h$ and $x\le r$. Over all pairs $j,x$ the $\omega_{j,x}$ are linearly independent over $\mathbb F_2$ in the union of the differential spaces. At the largest $j>0$ in a putative relation, $y_j$ is absent from $K_{j-1}$, so its polynomial coefficient vanishes identically. Repeat and use distinct monomials at level zero. The field inclusions are separable, so pulling differentials up preserves these tests.

### A polynomial bound on Cartier nilpotence on the entire curve

In these fields $X$ is separating. The ordinary Cartier operator on differentials satisfies
$$
 C((u^2+Xv^2)\,dX/X)=u\,dX/X.
$$
This follows from the usual formula $C((a^2+Xb^2)\,dX)=b\,dX$ with $a=v,b=u/X$. It preserves regularity by the local series formula, and commutes with separable pullbacks. In the local expansion at the distinguished point above zero picked by (1) it gives exactly the even section. For background see [Bridy, §3](https://arxiv.org/abs/1604.08241) and [Booher–Cais](https://arxiv.org/abs/1807.10313).

For $N\ge1$ put $B_N=1+\lfloor\log_2(N3^N)\rfloor$ and $P=N(N+1)/2$. On all holomorphic differentials of level $N$ we have
$$
                              C^{(P+1)B_N}=0.                      \tag{7}
$$

To see this write such a differential as $F\,dX/X$. The function $F$ is integral at finite places, vanishes over zero, and has pole at infinity of order at most $D_N$. It has an expansion as a sum of
$$
                         f_I(X)\prod_{i\in I}y_i,\qquad
                         I\subseteq\{1,\ldots,N\}.
$$
At each quadratic step $F=F_0+y_j F_1$ the two coefficients are extracted by $F_1=\operatorname{Tr} F$ and $F_0=\operatorname{Tr}((1+y_j)F)$. Integrality and vanishing over zero descend under both operations. At infinity divide the pole order by the pole order of $X$. The unique place is invariant under the quadratic involution, so this normalized bound increases by at most $h_j$ for $F_0$, and does not increase for $F_1$. Thus $f_I$ are polynomials divisible by $X$, of degree at most
$$
            D_N/2^N+\sum_{i=1}^N h_i < 3^N.
$$

Apply (1) to a term $X^k\prod y_i\,dX/X$, permitting a multiset of factors during iteration. In each factor choose $y_i^2$ or $X^{3^{i-1}}y_{i-1}^2$. For the submultiset $S$ of latter choices, the term survives only if $k+\sum_{i\in S}3^{i-1}$ is even. Replace $k$ by half this sum including $k$, and each selected index $i$ by $i-1$, dropping zeros. Along any surviving term $1\le k\le N3^N$ holds inductively. There are at most $P$ nonempty choices of $S$ because the sum of the indices falls. Between them each empty choice halves a positive integer, so each of the at most $P+1$ runs of empty choices has length at most $B_N-1$. This proves (7), regardless of possible cancellation between terms.

## The independent level operator

Fix $N\ge1$. The matrix
$$
 A_{ij}=y_{j-i}(X^{3^i})\quad (0\le i\le j\le N)
$$
is upper unitriangular, with zero entries below the diagonal. Writing $A^{[2]}$ for entrywise squares and $E_{ij}$ for matrix units gives
$$
 A=A^{[2]}\left(I+\sum_{i=0}^{N-1} X^{3^i} E_{i,i+1}\right).       \tag{8}
$$
The field $H_N$ generated by its entries over $\mathbb F_2(X)$ is Galois with full unitriangular group $U_{N+1}(\mathbb F_2)$. Indeed each new superdiagonal is separable by (8), and any conjugate $A'$ has $A'A^{-1}$ fixed by entrywise squaring. All conjugates are in $H_N$. The set of left multipliers is a subgroup (composition reverses products). Its projection to the first superdiagonal is surjective. Otherwise some nonempty sum of first superdiagonal entries would be fixed and hence rational, making the corresponding sum of distinct $X^{3^i}$ of the form $v^2+v$ in $\mathbb F_2(X)$. This is impossible by the odd leading pole. Finally filter by distance from the diagonal. Commutators of lifts of $I+E_{ij}$ and $I+E_{jk}$ give $I+E_{ik}$ modulo diagonals of distance greater than $k-i$, for $i<j<k$. Induction generates every successive quotient, proving surjectivity.

Take the compatible automorphism $\sigma$ with multiplier $I+E_{01}$ in all $H_N$. The substitution $[3]^*:X\mapsto X^3$ embeds the tower into the union of the $H_N$ and takes $dX/X$ to itself. Therefore
$$
 (\sigma-1)y_j=y_{j-1}(X^3)\quad(j\ge1),\qquad
 (\sigma-1)\omega_{j,x}=[3]^*\omega_{j-1,x}.
$$
The latter holds also for $j=0$ with the zero convention. Consequently the operator
$$
                   L=([3]^*)^{-1}(\sigma-1)                       \tag{9}
$$
is defined on the distinguished span without using any iteration of $T$. Only the image of the embedding is inverted. This also explains its commutation with Cartier.

## The module and the joint rank

Use the row family $\Omega_x=(\omega_{j,x})_{j\ge0}$ in the product of copies of the union of differential spaces, with $C,L$ acting coordinatewise. Then
$$
 \mathcal M=\sum_{x\ge1}\mathbb F_2[L]\Omega_x,\qquad
                 C\Omega_x=L^{x\bmod2}\Omega_{T x}.              \tag{10}
$$
This is free over $\mathbb F_2[L]$ on the displayed generators. Evaluate a finite relation at the smallest row where a term survives and use distinct $X^x\,dX/X$.

Over $\mathbb F_2[C,L]$ the annihilator of $\Omega_x$ is zero exactly on nonrepeating orbits. Otherwise, with minimal preperiod $s$ and primitive period $n$ containing $q$ odd departures, it is
$$
                      \big(C^s(C^n+L^q)\big).                    \tag{11}
$$
The polynomial kills by (10). Divide any other annihilator by it as a monic polynomial in $C$. The remainder must vanish by freeness and distinct states up through date $s+n-1$. The same argument without division gives the first assertion.

For another formulation put $R=\mathbb F_2[C^{\pm1},L^{\pm1}]$. After tensoring $\mathcal M$ over $\mathbb F_2[C,L]$ with $R$, each component contributes one cyclic $R$-module. It is free on a nonrepeating component and is $R/(C^n+L^q)$ on a periodic one. Indeed the summands are independent before localization, generators within one summand become unit multiples by (10), and (11) localizes by clearing monomials. Thus after also extending the $L$ coefficients to $\mathbb F_2(L)$, the dimension over this field is two exactly in the Collatz case.

**Proof of (4).** At row $2h$ all the terms of (3) are nonzero since $Q_{h+a}+b\le h+a+b<2h$. They are labeled by the distinct pairs
$$
                (T^{h+a}x, Q_{h+a}(x)+b)
$$
after identifying repetitions. Independence shows that it suffices to count these pairs. Different components give disjoint sets. For a single nonrepeating orbit the map from the integer triangle $a,b\ge0$, $a+b<h$ is injective. Any other launch in the same component eventually runs through the same tail with a fixed integer offset in time and another in odd count. Its triangle is a translate by fixed integers when written using that same tail. The union of finitely many such translates adds only $O_r(h)$ points.

For a periodic component and a fixed launch, take $h$ beyond its preperiod. Each cycle state is represented by a first $a$ between zero and $n-1$ when $h\ge n$. The corresponding odd count interval has $h-a$ points. Repeating this state by increasing $a$ by $n$ raises the lower endpoint by $q$ and lowers the upper endpoint by $n-q$, giving nested intervals. Changing the launch in this component changes the first endpoints by $O_r(1)$, since $Q_t(x)=qt/n+O_r(1)$. The union therefore has $nh+O_r(1)$ pairs. This proves (4). The component of 1 contributes two, and every other periodic component contributes at least one. This proves the rank criterion.

## What is missing

Equation (7) establishes nilpotence even on spaces much larger than the distinguished span. Its direction permits all the lifetimes above. Likewise the full genus grows exponentially, so a dimension bound using just (5) cannot exclude a quadratic joint rank. A proof along this route must constrain the particular subspaces (3), or prove nonvanishing at proportional depth in (2), without assuming ordinary eventual periodicity.

[Cartier.lean](Cartier.lean) models coefficients by support, using the disjoint parity split in (1). It proves (2) on families, an exact collision test, the return criterion, and
$$
               (\exists t,\ C^{t+2}\Omega_x=L C^t\Omega_x)
              \quad\Longleftrightarrow\quad (\exists t,\ T^t x=1).
$$
Run `lean -DwarningAsError=true Cartier.lean` with Lean 4.36.0.
