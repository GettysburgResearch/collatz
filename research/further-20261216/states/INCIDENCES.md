# Power classes in an arbitrary dense sample of a single orbit

**PROPOSED, source-qualified written theorem.** The estimates here use the three external arithmetic inputs specified below. The application to Collatz is not formalized. The lower bounds apply to simple paths and one period of a cycle. They allow the possibility of an exceptional orbit with many power classes.

Use odd time. Let $x_0,\ldots,x_{N-1}$ be **distinct** positive odd integers with
$$
 2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1,\qquad
 \sum_{i<N-1} a_i\le C N.
$$
Fix $C\ge1$ and $0<\delta\le1$. Mark any set $I$ of at least $\delta N$ dates. There is no requirement that the marks include consecutive dates. There is no upper bound on the initial height. Write $[x]_k$ for the class modulo positive rational $k$th powers, identified with the unique positive integer representative whose prime exponents lie in $[0,k-1]$.

## Claim PC1

Simultaneously for all integers $k\ge2$,
$$
 \boxed{\quad
   \#\{[x_i]_k:i\in I\}\gg_{C,\delta} N^{\gamma_k},\qquad
   \gamma_2=4/7,\quad \gamma_3=3/5,\quad
   \gamma_k=2/3\quad(k\ge4).
 \quad}                                                        \tag{1}
$$
The constants can be enormous. In particular, among $N$ odd states the number covered by **any** $o(N^{4/7})$ square classes is $o(N)$. These classes may be chosen after seeing the entire segment.

The total-clock hypothesis holds eventually for a fixed nonperiodic positive trajectory, since $\sum a_i\le 2(N-1)+\log_2 x_0$. On one least period of any positive odd cycle one can include the return edge in the bound $\sum a_i\le2N$, regardless of spread. These estimates follow by multiplying $2^{a_i}x_{i+1}\le4x_i$.

[Cosets and rank](CODES.md) gives consequences for sparse prime coordinates. [Elliptic twists](TWISTS.md) gives a different use of the further theorems, including an absolute multiplicity bound for individual local product classes.

## Exact external inputs

We use the following implications of the [readable edition at 91ea0fd9](https://github.com/AndrewVSutherland/alpoge-anon-claude/tree/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14). [Sutherland's verification report](https://math.mit.edu/~drew/alpoge-anon-claude/index.html) lists separate checked solutions to the published challenges. The statement files alone are not proofs. I inspected the statements and did not rerun the large Lean projects. Here $\operatorname{ack}$ denotes the Ackermann function in those statements.

1. [AbcInequalityRationals, NaturalInequalityAt](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/AbcInequalityRationals.lean) bounds $c$ by a constant times $\operatorname{rad}(abc)^{1+\epsilon}$ for coprime positive $a,b$ with $a+b=c$. The sequence $\epsilon=1/(n+1)$ suffices. We derive the fixed-polynomial consequence in full.
2. [UniformMordellCountSharp, Count](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/UniformMordellCountSharp.lean) bounds the number of rational points on a smooth proper geometrically integral genus $g\ge2$ curve over $\mathbb Q$ by $\operatorname{ack}(11,g+6)$. We use smooth completions, checking genus below.
3. [FourTermEquation, OffLines](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/FourTermEquation.lean) is used only to make the implied constant independent of unbounded $k$. Its specialization is given in §4. For **each fixed** $k$ only inputs 1 and 2 are needed.

For background on the local radical problem see [PR 235, MARKS](https://github.com/GettysburgResearch/collatz/blob/0d1e6079cc6b1f26e60fcf65512e3a5a75982846/research/orbit-arithmetic-20261212/marks/MARKS.md) and [rStation 376, Square classes and forced descent on a single Collatz orbit](https://rstation.ai/problems/collatz/papers/376). The fixed-pattern argument below requires no uniformity in polynomial degree or coefficients in the radical bound. The main step here is the incidence calculation in §§3–4. No priority claim is made.

## 1. How much of a typical state can be a perfect power?

Let $L_1,\ldots,L_m\in\mathbb Z[X]$ be fixed linear polynomials with distinct rational roots. For positive integers $X$ tending to infinity,
$$
 \log\operatorname{rad}\left(\left|\prod_iL_i(X)\right|\right)
                   \ge (m-2)\log X-O_L(1).                     \tag{2}
$$
Here and below $\log$ may be taken natural. In fact one can replace $m-2$ by $m-1-\epsilon$ for any fixed positive $\epsilon$.

For $m\ge2$, affinely map the extreme roots to 0 and 1. While a marked value $c\in(0,1)$ remains, write $c=a/(a+b)$ with $a,b$ positive integers and compose with
$$
      z\longmapsto \frac{z^a(1-z)^b}{c^a(1-c)^b}.
$$
This maps $[0,1]$ into itself, sends the two endpoints to zero and $c$ to one. It has no finite critical values outside $\{0,1\}$. At least one interior value disappears, and the compositions retain this critical-value property. The resulting rational-coefficient polynomial $f$ of degree $d$ maps all the roots to 0 or 1. The squarefree part of $f(f-1)$ has degree $d+1$. Indeed the loss in counting distinct roots is precisely the total multiplicity $d-1$ of the zeros of $f'$.

Clear denominators by $M>0$ so $F=Mf$ has integral coefficients. Apply rational abc to $F(X)+(M-F(X))=M$ after dividing by the gcd, which divides $M$, and moving terms to make a positive sum. The largest coprime term has size $\gg_f X^d$ for all large $X$. Taking the abc exponent sufficiently close to one gives
$$
             \operatorname{rad}(|F(X)(M-F(X))|)
                       \gg_{f,\epsilon} X^{d-\epsilon}.
$$
Outside a fixed set of primes, every prime counted here divides the value of one of the $L_i$ or that of a fixed residual polynomial of degree $d+1-m$. This follows by factoring the squarefree part over $\mathbb Q$ and clearing denominators once. Bounding that residual value by $O_f(X^{d+1-m})$ proves the assertion. The case $m=1$ is immediate.

Fix $\sigma=1/20$. Call a date good if
$$
               x_i/\operatorname{rad}(x_i)\le x_i^{\sigma/2}.
$$
The bad dates are $o_{C}(N)$ uniformly over the paths in the theorem. To see this, partition into blocks of a fixed $m$ states, omitting at most $m-1$ leftover dates. Discard blocks whose internal clock exceeds a fixed $L$. This loses at most $mCN/L$ dates. Inside a retained block starting at $X$, the states have the forms
$$
   x_j=2^{-s_j}(3^j X+B_j),\qquad
   s_j=\sum_{i<j}a_i,\qquad
   B_j=\sum_{i<j}3^{j-1-i}2^{s_i}
$$
with indices restarted at zero. The roots are distinct since $B_j/3^j$ strictly increases. There are finitely many such words for fixed $m,L$. All logs of states are $\log X+O_L(1)$, and the numerator product and state product differ only at two. Thus (2) yields
$$
           \sum_{j<m}\log(x_j/\operatorname{rad}(x_j))
                  \le 2\log X+O_{m,L}(1).
$$
For sufficiently large $X$, at most $6/\sigma$ dates in the block can be bad. The bounded starting values occur in only a bounded number of blocks by distinctness. The upper density of bad dates is at most $6/(m\sigma)+mC/L$. First take $m$ large and then $L$ large.

If $x=D u^k$ with $D=[x]_k$, a good date satisfies
$$
   u^k\le (x/\operatorname{rad}(x))^2\le x^\sigma.             \tag{3}
$$
For each exponent $e\ge1$, $k\lfloor e/k\rfloor\le 2(e-1)$ when $k\ge2$. This is simultaneous in $k$.

## 2. Fixing one affine relation

Pair successive good marked dates disjointly, the first with the second, the third with the fourth, and so on. There are $\gg_\delta N$ pairs. Their total intervening clock is at most $CN$. At least a fixed fraction have clock at most some $L_0=L_0(C,\delta)$, and one of the finitely many nonempty words with this budget occurs $\gg_{C,\delta}N$ times. Write its exact transport as
$$
                         c y=a x+b,\qquad a,b,c>0.                 \tag{4}
$$
Here $a$ is a power of three, $c$ a power of two, and $b$ the positive carry. All three are bounded solely in terms of $C,\delta$. We can discard pairs with either state below any fixed threshold depending on $C,\delta$, at bounded cost.

For fixed $k$ draw one edge with left vertex $D$ and right vertex $E$ for each remaining pair
$$
        x=D u^k,\qquad y=E v^k,\qquad D=[x]_k,\ E=[y]_k.
$$
The two sides are separate copies of the class set. Each occurrence of an edge retains its own multipliers $u,v$.

## 3. A common neighbor forces an exact identity

Suppose $D_1$ and $D_i$ have a common neighbor $E_j$, with multipliers $(u_{1j},v_{1j})$ and $(u_{ij},v_{ij})$. Eliminating $E_j$ gives
$$
 \begin{split}
 D_i&=\lambda_{ij}^{k}D_1+
        \frac ba\left(\frac{\lambda_{ij}^{k}}{u_{1j}^{k}}-
                            \frac{1}{u_{ij}^{k}}\right),\qquad
 \lambda_{ij}=\frac{u_{1j}v_{ij}}{u_{ij}v_{1j}}>0.            \tag{5}
 \end{split}
$$
The slope and the constant in (5) are independent of $j$ for this pair of left vertices.

Indeed set $D=D_1$. From (3) we have $x_{1j}\le D^{1/(1-\sigma)}$, $E_j\le y_{1j}\ll x_{1j}$, and $x_{ij}\ll y_{ij}\le E_j^{1/(1-\sigma)}$. Since $(1-\sigma)^{-2}<2$, all four states are at most $D^2$ once the fixed threshold in §2 is large enough. Thus $u^k,v^k\le H=D^{2\sigma}$. Every slope in (5) has reduced denominator at most $H^2$. The constant has absolute value at most $(b/a)H$ by writing the parenthesis as
$$
                    \frac{v_{ij}^k-v_{1j}^k}{u_{ij}^k v_{1j}^k}.
$$
If two slopes were different they would be separated by at least $H^{-4}$. Subtracting the equations would give $D\le 2(b/a)H^5$, impossible for large $D$ because $10\sigma<1$. Equality of slopes now gives equality of constants.

The graph is simple. For two parallel edges apply the same comparison with $D_i=D_1$ and compare (5) to the identity equation. It gives slope one and constant zero, implying $v_{ij}=v_{1j}$ and $u_{ij}=u_{1j}$. This repeats a state, which is excluded.

Now let $s$ distinct left vertices have a common set of right neighbors. Write $\lambda_i$ for the positive value of $\lambda_{ij}$, taking $\lambda_1=1$. Put
$$
             d_i=\frac ab\left(\frac{D_i}{\lambda_i^k}-D_1\right),
                  \qquad t_j=1/u_{1j}.
$$
The $d_i$ are distinct because $D_i$ represent distinct classes, and $d_1=0$. The $t_j$ are distinct by distinctness of the source states. Equation (5) gives
$$
               t_j^k-d_i=\left(\frac{1}{\lambda_i u_{ij}}\right)^k
                   \qquad (1\le i\le s).                        \tag{6}
$$
This is the point at which a fixed curve contains many rational points. No projective model of the whole Collatz map is needed.

## 4. Bounding the common neighbors

* For $k=2$ take $s=4$. Every $t_j$ gives a rational point on
  $$
                 Y^2=(T^2-d_2)(T^2-d_3)(T^2-d_4).
  $$
  The six roots are simple. The degree-two map to the $T$-line branches at those six points, with no branching at infinity. The smooth completion is geometrically integral of genus two.
* For $k=3$ take $s=3$. Use $Y^3=(T^3-d_2)(T^3-d_3)$. The six simple roots give total ramification contribution 12 and infinity is unramified. The smooth completion has genus four. In both cases a simple zero of the right side ensures geometric irreducibility and the displayed points belong to the smooth affine chart.
* For $k\ge4$ take $s=2$. Use $T^k-Y^k=d_2 Z^k$ in the projective plane. This is smooth since $d_2\ne0$, hence geometrically integral by Bézout, and has genus $(k-1)(k-2)/2$.

Uniform Mordell count bounds the number of distinct $t_j$ in each case for fixed $k$. For uniformity as $k\to\infty$, suppose that two distinct positive solutions $t,y$ and $t',y'$ in the third case have $Z=1$. Then
$$
                       t^k-y^k-(t')^k+(y')^k=0.
$$
No pair of terms cancels, by $d_2\ne0$, positivity and distinct $t,t'$. For $k\ge7$, $k\ne8$, the four-term input over $\mathbb Q$ gives
$$
                   k h(t:y:t':y')\le\operatorname{ack}(13,30).
$$
Indeed the inverse coefficient tuple has projective height zero, the finite-place support of the coefficients $\pm1$ is empty, the field discriminant is one and the parameter in HeightLe is 29. The projective log height on the left before multiplication is at least $\log 2$, since the primitive integer coordinates are positive and not all equal. Thus only finitely many exponents can have two neighbors. Including the omitted small exponents, there is an absolute finite upper bound $M$ for the number of common neighbors at the indicated values of $s$.

## 5. Counting the edges

Let $Q$ be the number of classes on all marked dates. Each side has at most $Q$ vertices. If the right degrees are $e_j$, then
$$
   \sum_j \binom{e_j}{s}\le M\binom Qs.
$$
For $e_j\ge s$ use $\binom{e_j}{s}\ge(e_j/s)^s/s!$ and Hölder. This gives
$$
           N\ll_{C,\delta}\sum_j e_j
               \le (s-1)Q+sM^{1/s}Q^{2-1/s},
$$
proving (1).

**Open step.** The physical orbit supplies additional edges between different occurrences. The argument keeps only one family of disjoint pairs. A contradiction would require an upper bound incompatible with these lower bounds, or another use of the intervening physical trajectories. Having many prime or power classes alone is consistent with non-descent.
