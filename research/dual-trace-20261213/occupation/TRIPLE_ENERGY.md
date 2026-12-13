# A smaller Fourier exponent for the joint count vector

**Proposed written strengthening.** With the notation of
[THREE_STARTS §§1–2](THREE_STARTS.md), for each fixed
$p>1+\sqrt3$ there is $c_p>0$ such that
$$
                 \boxed{\displaystyle
     \sum_{a\ne0\bmod 2^n} M_n(a)^p\ll_p n^{-c_p}.}                \tag{1}
$$
This also gives the three-input conclusion of THREE_STARTS with
$p=3$. The argument is elementary. In particular we avoid the
progression and real-return estimates by an application of
the outer-letter pairing argument of [ENDPOINT §3](ENDPOINT.md).

The key issue is the middle block. Its character has R more binary
digits in the denominator than the length of the block, with
$R\asymp n^{\sqrt3-1}$. This can make a direct transfer from
uniform measure exponentially expensive. We use the ordinary
integer size of the numerator for a moment estimate, remove the
largest index in each possible off-diagonal relation, and use
orthogonality on both sides of the block to bound the removed part.

## 1. Blocks and the two parts of the estimate

Write $\alpha=\sqrt3-1$, $R=\lfloor n^\alpha\rfloor$,
$m=\lfloor(n-R)/2\rfloor$, $t=n-R-m$. First consider frequencies
$a$ with $v=v_2(a)<R/2$. The remaining subgroup is treated in §6.
The first m chronological letters have count l, the next t have
count q, and $s=l+q$. Restrict to
$$
         |l-m/2|,\ |q-t/2|\le\sqrt n\log n .
$$
The omitted contribution to $M_n(a)$ is $O_A(n^{-A})$ pointwise
for every A by binomial tails. Retain the full vector $M_n$ for
square-norm bounds. All subsequent s lie in one interval J of
length $O(\sqrt n\log n)$.

Use the integer numerator $C_t$ of the middle word, so
$Y_t=-3^{-q}C_t$ modulo every power of two. In chronological
order $C_t$ is given by $2^t x_t=3^q x_0+C_t$. Set
$$
 \vartheta_s=\frac{[3^{-s}a]_{2^{t+R}}}{2^{t+R}}\pmod1,\qquad
 L_{s,l}=\left|\mathbb E\,\mathbf1_{Q_t=s-l}
                                  e(-\vartheta_s C_t)\right|
$$
on the retained pairs, with other entries zero. Here $Q_t$ in
the expectation counts the ones in the middle word. The matrix
acts on the vector of absolute first-block amplitudes
$|A^n_{m,l}(a)|$. After this multiplication the remaining R
letters contribute the sum norms $M_R(3^{-s}a)$, as follows from
the prefix formula in (5) of THREE_STARTS.

We will specify exceptional rows $s\in E(a)\subseteq J$. For every
small fixed $\eta>0$ we obtain
$$
 \begin{split}
   M_n(a)&\ll_\eta n^{-1/2+\eta} R^{-1/4}+V(a),\\
   \sum_{a:\ v_2(a)<R/2} V(a)^2&\ll \sqrt R(\log n)^2 .
 \end{split}                                                       \tag{2}
$$
Here V is the contribution of exceptional rows **after combining
the first two blocks at fixed s**, with absolute values then taken,
as made precise in §5. All constants and the selection of rows may
depend on $\eta$.

## 2. A moment estimate away from rational approximations

We establish for the matrix with the exceptional rows deleted
$$
                 \|L_{J\setminus E(a)}\|_{\rm HS}
                                 \ll_\eta n^\eta t^{-1/4}.          \tag{3}
$$
Use a fixed large moment $2h$. Choose a fixed spacing b with
$3^b>4h$. Split J into its classes modulo b. A nondiagonal sum
of h frequencies minus h others in one class, after combining
equal terms, has the form $P\vartheta_{s_*}$ modulo one where
$$
             s_*=\max\{s:c_s\ne0\},\qquad
   P=\sum_{s\le s_*}c_s3^{s_*-s},\qquad
   1\le |P|\le 2h3^{|J|},\qquad v_3(P)\le\log_3(2h).
$$
Indeed $\sum|c_s|\le2h$ and reduction modulo $3^b$ gives the
last assertion and nonvanishing. Call s a rational row when
for some such integer P one has $\|P\vartheta_s\|\le 2^{-t}$.
For the moment we remove **all** rational rows.

On the remaining part of any class take
$F(z)=\sum_s d_s e(-\vartheta_s z)$ with $\sum_s|d_s|^2=1$.
For any interval of $2^t$ consecutive integers,
$$
                     2^{-t}\sum_z |F(z)|^{2h}\ll_h 1.             \tag{4}
$$
For clarity majorize its indicator by
$C(\sin(\pi u)/(\pi u))^2$ at $u=(z-z_0)/2^{t+1}$ with $z_0$
the midpoint. The discrete Fourier transform of this sequence
is supported within $2^{-t-1}$ of the integers and bounded by
$O(2^t)$, by the triangular Fourier transform of the squared sinc
and periodization. Thus only diagonal multisets contribute,
with the sum of absolute coefficient products at most $h!$.
The triangle inequality combines the fixed number of classes b.

At fixed q the values of $C_t$ are distinct modulo $2^t$, by
the parity bijection. Also $C_t/2^t$ has uniformly bounded half
moment. This follows by the affine recursion and
$\mathbb E(3^{w}/2)^{1/2}<1$ for a fair bit w. Discard
$C_t>n^{40}2^t$ at absolute probability cost $O(n^{-20})$.
On the remainder compare the conditional moment given q with
(4) over $O(n^{40})$ intervals, at density cost
$1/p_t(q)$ on each. Thus for fixed q, duality bounds the square
root of the sum over s of squared entries with $l=s-q$ by
$$
    C_h p_t(q)\big(n^{40}/p_t(q)\big)^{1/(2h)}
                                      +O(\sqrt{|J|}\,n^{-20}).
$$
Summing squares over q gives (3) on these rows on choosing h
large, as in (6) of THREE_STARTS. The retained-pair restriction
can only decrease this sum of squares.

## 3. Which rational rows are needed

For each rational row fix one representation, in lowest terms in
its rational part,
$$
       \vartheta_s=\frac{a_0}{2^k3^j D}+\delta\pmod1,\qquad
       (D,6)=1,\qquad |\delta|\le 2^{-t},                          \tag{5}
$$
with $3^j\le2h$ and $k+\log D=O_h(\sqrt n\log n)$. This follows
by taking the nearest integer to $P\vartheta_s$ and dividing
by P. Put $s\in E(a)$ just when $k=0$ and $D=1$ in (5).

We show that on any remaining rational row the individual
entries of L are $O_h(t^{-1})$. They therefore still satisfy
(3), since there are $O(n(\log n)^2)$ entries in the retained
rectangle. Write $r=\lfloor t/2\rfloor$. Split the t letters
into the inner r and outer $t-r$, with outer count g. Then
$$
                     C_t=2^r C_{t-r}+3^g C_r.
$$
Except with exponentially small probability
$.45(t-r)\le g\le.55(t-r)$. Given the outer word in this range
the factor $e(-\delta 3^g C_r)$ may be replaced by 1 with
exponentially small mean absolute error, by the half moment
and $2^{-t}3^{.55(t-r)}2^r\le\exp(-ct)$. The remaining inner
phase has denominator $2^kD$, since $g\ge j$, and primitive
numerator A. It suffices to show uniformly in i
$$
     \left|\mathbb E\,\mathbf1_{Q_r=i}e(A C_r/(2^kD))\right|
                                      \ll t^{-1}.                 \tag{6}
$$

If $D=1$ then $k>0$. Use $C_r\equiv-3^i X\pmod{2^k}$ at count
i on a uniform input X. Given $X\bmod2^k$ the count probability
is $p_{r-k}(i-Q_k(X))$. Pair each residue with the one differing
by $2^{k-1}$. The two characters are opposite and their first k
counts differ by exactly one. This costs at most the maximum
first difference of $p_{r-k}$, which is $O(1/(r-k))=O(1/t)$.
For instance Fourier inversion bounds the difference by the
integral of $2|\sin(\pi z)||\cos(\pi z)|^{r-k}$ over one period.

For $D>1$ use the mixed-pair argument of
[ENDPOINT §3](ENDPOINT.md). Read pairs of letters from the
outside, starting with the last two chronological bits. If
$S_i$ counts the ones among the preceding i pairs, flipping
the order of the i-th pair (indexed from zero) when it is
mixed changes the phase by
$$
            \pm 3^{S_i}2^{r-2i-2-k} A/D\pmod1 .
$$
This follows from the two numerators of mixed two-letter
words, which differ by 1. For $0\le i\le r/10$ the exponent
of 2 is nonnegative. Denote the centered residue without
the sign by $z_i$. Then $|z_i|\ge1/D$, since $(6A,D)=1$.
Call i hot when $|z_i|\ge1/32$. If i and $i+1$ are both
cold, $4 z_{i+1}=3^{S_{i+1}-S_i} z_i$ as real numbers since
they agree modulo one and $13/32<1$.

Set $b=\lceil r^{.7}\rceil$. With probability
$1-O(r\exp(-c b))$ every b consecutive pairs in the tested
range have at most $1.1b$ ones by binomial tails. On this
event $b+1$ consecutive cold indices are impossible, since
the ratio of the last absolute residue to the first would
be at most $(3^{1.1}/4)^b<1/D$. Thus $\gg r^{.3}$ sites
are hot. Conditional on all pair counts, ordering the
mixed pairs independently bounds the absolute character
expectation by the product of $|\cos(\pi z_i)|$ over tested
mixed pairs. The same bound holds with a fixed total
count indicator by conditioning also on a possible single
unpaired letter. Each hot site is determined before exposing
its own pair, so the corresponding factor, taken as one on
unmixed pairs, has conditional expectation at most
$\rho=(1+\cos(\pi/32))/2<1$. Dividing by $\rho$ at each hot
site gives a product with expectation at most one by iteration.
Hence (6) holds with exponential saving in $r^{.3}$ when $D>1$.
This completes (3).

## 4. The nonexceptional rows

The absolute first-block amplitudes have Euclidean norm
$O(m^{-1/4})$ by the binomial maximum atom. By (3) the resulting
vector on $s\notin E(a)$ has Euclidean norm at most
$C_\eta n^{-1/2+\eta}$. We gain a further factor from the R
letters still available. Write $a=2^v u$ with u odd.
In the last R letters the final v do not affect any character,
so their counts act by convolution with $p_v$, contractive
on the sum norm. Drop them for this bound.

Take $K=\lceil\log_2(100\sqrt n\log n)\rceil$ and
$w=R-v-K\asymp R$. Split the remaining tail into w letters
and K letters. At tail count r in the w letters the new matrix
is
$$
              |A_{w,r}^{w+K}(3^{-s}u)|,\qquad
              \text{row }s+r,\quad\text{column }s .
$$
We may restrict $|r-w/2|\le\sqrt n\log n$, with negligible
pointwise error. The proof of (6) in THREE_STARTS applies
unchanged. Indeed the s interval has length $O(\sqrt n\log n)=o(w)$,
and $2^K$ is polynomial in n. Its Hilbert–Schmidt norm is at
most $C_\eta n^\eta R^{-1/4}$. On the resulting interval of
$s+r$, the remaining factors $M_K(3^{-s-r}u)$ have Euclidean
norm $O(K^{1/4})$ by the order of three and (4) of THREE_STARTS.
This proves the first term of (2), using smaller power losses
in the intermediate estimates.

## 5. The exceptional rows in square mean

For fixed s, membership in $E(a)$ depends only on a modulo
$2^{t+R}$, by our choice of representation in (5), which we make
once for each phase. Given a residue $y=3^{-s}a\bmod2^R$, only
$O_h(1)$ residues of a modulo $2^{t+R}$ can have $s\in E(a)$.
Indeed $[3^{-s}a]_{2^{t+R}}$ must lie within distance $2^R$
modulo $2^{t+R}$ of one of the boundedly many points
$2^{t+R}a_0/3^j$ with $3^j\le2h$. Within each such arc it is
fixed modulo $2^R$.

Let $U_s(a)$ be the exact complex contribution of the first
$m+t$ letters at total count s, with the retained l and q
and character denominator $2^n$. For each fixed $a_0\bmod2^{t+R}$,
$$
     \sum_{a\equiv a_0\bmod2^{t+R}} |U_s(a)|^2
        =\sum_{l:\ (s,l)\ {\rm retained}} p_m(l) L_{s,l}^2
        \ll t^{-1}.                                             \tag{7}
$$
In this equality L denotes the individual absolute entry before
any rows were deleted. To verify it, keep the complex middle
amplitude for each first word, which depends only on $a_0$ and
its count l. Varying a through the $2^m$ lifts multiplies the
first-word phases by distinct characters, since $Y_m$ is a
bijection modulo $2^m$. Parseval gives the equality. The
inequality uses $L_{s,l}\le p_t(s-l)\ll t^{-1/2}$.

Without releasing the final v letters, the exceptional contribution
is bounded by
$$
                      V(a)=\sum_{s\in E(a)}
                             |U_s(a)| M_R(3^{-s}a).
$$
This keeps the full denominator $2^R$ in the last term. Thus
Cauchy–Schwarz, the bounded multiplicity just proved, (7), and
(4) of THREE_STARTS give
$$
 \sum_{a:\ v_2(a)<R/2} V(a)^2
       \ll_h |J|^2 t^{-1}\sum_{y\bmod2^R} M_R(y)^2
       \ll_h \sqrt R(\log n)^2.
$$
The sum covers all the indicated orders at once. This verifies (2).

## 6. The exponent

Throughout $v<R/2$ the unconditional estimate of THREE_STARTS §2
and count contraction give $M_n(a)\ll_\eta n^{-1/2+\eta}$.
Where V accounts for at least half of $M_n$ up to the fixed
constant in (2), use this bound and the second line of (2).
Elsewhere use the first term of (2) and the global square sum.
The result for $p>2$, allowing arbitrarily small power losses, is
$$
 \sum_{a:\ v_2(a)<R/2} M_n(a)^p
 \ll_{p,\eta}
    n^\eta\left(n^{\alpha/2-(p-2)/2}
        +n^{1/2-(1/2+\alpha/4)(p-2)}\right).
$$
Both exponents are negative precisely when $p>2+\alpha$,
since $\alpha(1+\alpha/2)=1$.

For $R/2\le v<n/2$ the square sum is
$O(\sqrt{n/R}\log n)$ by the subgroup estimate of THREE_STARTS
(4) and central count restriction, while the maximum is still
$O_\eta(n^{-1/2+\eta})$. For $n/2\le v<n$ the corresponding
bounds are $O(\log n)$ and $O_\eta(n^{-1/4+\eta})$, using
THREE_STARTS (3) for $n-v\le\sqrt n$ and the primitive bound
otherwise. This proves (1).

Two starts with a fixed sum remain different from the three-input
law. For instance the signed zero constraint forces the two
itineraries to agree at every tested step. The spectral bound
(1) does not imply independence for that test.
