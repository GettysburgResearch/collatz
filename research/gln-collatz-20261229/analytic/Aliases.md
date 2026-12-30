# Which terms can carry the moving-grid sine

**Explore · PROPOSED.** I checked the normalization and arguments
of [Moving (17)–(20)][moving] in the local PR 267 snapshot
`beaa2a6a7b103600704be6e207a8f095b6d21c86` (published tree
`37db2dc2c3f57e4b7e55644de5dcddb2f95ee01e`), using
[Quarters §2][quarters] and [Shape §2][shape] at the same head.
Sections 2–4 below extend that calculation. They isolate a
sparser arithmetic progression of frequencies with the **same**
missing upper bound. There is no conclusion here that the
conjecture holds. The stationary variant is **SOURCE-QUALIFIED**
by [PR 229, Density (1) and §2][density].

## 1. Setup and independent checks

Write $e(t)=\exp(2\pi i t)$. Use independent positive gaps with
$\Pr(G_i=g)=2^{-g}$, $s_i=G_1+\cdots+G_i$, and
$$
   Z_m=\sum_{i=1}^m3^{i-1}2^{-s_i},\qquad X_m=Z_m+3^m2^{-s_m}V.
$$
$Y_m$ is an integer representative of $Z_m$ modulo $3^m$, with
two inverted. The independent input V has density f, either
$v^{-2}\mathbf1_{v\ge1}$ or the stationary real density in
[density]. In both cases f is bounded on $[0,\infty)$, vanishes
on the negative half-line and is $O(v^{-2})$ at infinity.
At positive odd integers use its strictly positive right limit.

For $m=3n$, $l=4n$ put
$$
   \eta=2^l/3^m,\qquad \epsilon=(8/27)^n/8,\qquad
   U=\{\eta(X_m-Y_m)\}.
$$
Braces denote fractional part. Use either the function
$\psi=\mathbf1_{(0,1)}$ or $\psi(t)=6t(1-t)\mathbf1_{(0,1)}(t)$.
Define for continuous F on the circle
$$
   H_n(r,F)=\frac1\epsilon\mathbb E
         F(X_m)\psi(\{U-r\}/\epsilon),\qquad A_n=H_n(0,1).
$$
In this notation Moving observes $H_n(0,F)$.

Here are checks on the argument of Moving used in this note.

* A site in the real variable has right width
  $d=\epsilon/\eta=2^{-n}/8$ and the grid spacing is $1/\eta$.
  For $r=0$, removing l outer fair bits with j ones gives a
  full **integer** grid test inside, at trit precision $k=m-j$.
  The width becomes $d'=\epsilon 3^k$. On undoing the inner
  gap word of total length s the width at V is
  $\epsilon 2^s$. The factor $2^{-s}$ from the word probability
  cancels this Jacobian after normalizing by $1/\epsilon$.
  The last inner gap can be partial. The admissible range at
  a positive odd launch v is $0\le i<g_{k-1}(v)$ as in §3.
* The negative grid sites matter away from the center. An
  inverse launch $v<0$ can contribute only for $|v|<\epsilon 2^s$.
  The integral of the normalized bump against f is bounded by
  $\|\psi\|_\infty/(\epsilon 2^s)$ there. For $s\le32n$
  summing over at most $32n$ choices of the last gap costs
  $O(n^2)$ by the harmonic sum. Larger s costs at most
  $O(\epsilon^{-1} 2^k(3/4)^{32n})$ by the gap moment at $4/3$.
  This is exponentially small even for $k=3n$.
* For $|j-2n|\le n^{2/3}$ the width $d'=(8/9)^{n+o(n)}$
  rules out negative sites. The inner multiplier at a fixed odd
  launch reaching 1 eventually decays at rate $3/4$ in odd time.
  On a failure it is at least $v^{-1}(27/28)^k$ since its odd
  states are at least nine. These bounds give the two pointwise
  limits of the integrals. Summing only $i=0$ gives the stated
  lower bound on $A_n$. The random walk $3n-j_n$ in Moving §3
  has mean-one increments. Its expected visit bound holds
  uniformly by stopping at the first hit, since the return
  probabilities to zero are summable by a binomial tail.
  The averaging majorant follows from
  $\sum_{k\le3N}g_{k-1}(v)\le6N+\log_2 v$.
* In the real observation the exterior multiplier times the
  inner bound is at most $(27/32)^{n+o(n)}(v+1)$. Multiplication
  by $e^{0.05n}$ preserves exponential decay. The square-root
  moment for the intercept tail applies under sampling without
  replacement of the exterior bits. The approximation is
  relative to $1+A_n$. The signed sine conclusion follows
  because the limiting real sine is strictly positive. I
  replayed the source checks `check_real.py` and
  `check_quarters.py`. They returned the depth-320 imaginary
  numerator 36575178004539494 at scale $10^{18}$ and 313
  quarter-word matches through bit 15, respectively.
* For the stationary infinite series X and its simultaneous
  trit representatives $Y_j$, set
  $\phi(b/3^j)=\mathbb E e(b(X-Y_j)/3^j)$.
  The integer translation in the odd branch cancels between
  real and trit coordinates under doubling, giving
  $2\phi(2t)=\phi(t)+\phi(3t)$. The periodic bump
  $\epsilon^{-1}\psi(\{u\}/\epsilon)$ has Fourier coefficient
  $\widehat\psi(a\epsilon)$ for the negative exponential in the
  defining integral. Its expansion therefore has frequency
  **plus** a, producing the offset $1+a\eta$ in Moving (20).
  Absolute convergence holds for the quadratic bump by two
  integrations by parts.

The checks use the written stationary density properties only
in the stationary version. They do not review the derivation
of that density.

## 2. A shift uniform in a growing dyadic grid

Let h be any sequence of nonnegative integers with
$$
                   h=o(\sqrt{n/\log(n+1)}).
$$
For both input laws and both windows above,
$$
   \boxed{\displaystyle
   \max_{0\le b<2^h}
     |H_n(b/2^h,F)-H_n(0,F)|=o(1+A_n).}                          \tag{A4}
$$
The shift is on the **observed circle U**. This differs from
holding the fractional part of the real site fixed before
multiplying by $\eta$.

For the stationary law and the quadratic bump put
$$
  B_n(c)=\sum_{a\equiv c\ (2^h)}
       \widehat\psi(a\epsilon)\,\phi(1+a\eta),\qquad 0\le c<2^h .
$$
In particular
$$
 \begin{split}
   B_n(0)&=A_n\,\mathbb E e(X)+o(1+A_n),\\
   \sum_{1\le c<2^h}|B_n(c)|^2&=o((1+A_n)^2).                    \tag{A5}
 \end{split}
$$
Indeed $H_n(b/2^h,e)=\sum_c e(-bc/2^h) B_n(c)$ by §1.
Average over b and use finite Parseval after subtracting the
constant $H_n(0,e)$. Apply (17) of Moving to that constant.
It follows that **only the terms with $2^h\mid a$ are needed**
in the sine test (20). In particular
$\liminf_n\Im B_n(0)\le0$ would imply convergence. Conversely
under convergence the mean of $A_n$ tends to zero by (17), so
that lower-limit condition holds.

## 3. The exterior count changes by at most h

Remove $L=l+h$ exterior bits, read from the outside of the affine
composition of $x\mapsto (3^e x+e)/2$ for bits e. If the m-th
one occurs by date L, the multiplier of V in U is at least
$2^{-h}$. The periodized density is $O(2^h)$ uniformly over
the word and shift, by boundedness and the inverse-square tail.
This case costs $o(1)$ after a binomial tail bound.

Otherwise let j be the number of ones removed and $k=m-j>0$.
Inside we test at integers w congruent to the inner residue
modulo $3^k$, with width
$$
                   d'=2^h\epsilon 3^k.
$$
There is one more congruence. If y is the real site and
$2^L y=B+3^j w$ for exterior integer intercept numerator B, then
$$
             2^L y\equiv 3^m b\pmod{2^h}.
$$
This follows by multiplying the shifted site
$Y_m+(p+b/2^h)/\eta$ by $2^L$. Conversely the inner trit
condition and this binary congruence suffice by coprimality.
Thus the innermost h exterior bits, read from the inside going
out, must be exactly the shortcut parities of $w-3^k b$.
Indeed the congruence asks for integrality after these h
affine branches on that input, the remaining odd factors being
invertible modulo $2^h$. The first step is forced by parity
and induction gives the rest. Use shortcut parity on signed
integers for this purpose, including zero. Write
$q=Q_h(w-3^k b)$. There remain l unconstrained exterior bits
with $j-q$ ones.

For fixed j and an inner word and site, the exterior probability
is therefore $2^{-h}\pi_l(j-q)$, where
$\pi_l(c)=2^{-l}\binom lc$ is zero outside its row.
The inner probability normalized by $1/\epsilon$ supplies
$2^h$ times the integral from §1, now with width
$2^h\epsilon 2^s$ at V. The two powers of two cancel.
In particular the dependence on b for $F=1$ is **entirely**
in the factor
$$
                           \pi_l(j-q),\qquad 0\le q\le h.         \tag{A6}
$$
This is an exact statement off the early-completion case.
The [finite check](check_aliases.py) tests the congruence and
the count in (A6) by enumerating exterior words.

The sum of normalized inner integrals at each j is $O((1+n)^2)$
uniformly in the shift. The proof is as in §1 with
$\epsilon$ replaced by $2^h\epsilon$. For clarity, at a positive
site w, reversing all gaps gives a positive odd v. Set
$S(v)=(3v+1)/2^{v_2(3v+1)}$ and $g_i(v)=v_2(3S^i v+1)$.
The pairs (word, site) are indexed by
$w=2^i S^k v$ with $0\le i<g_{k-1}(v)$. All but the last
forward gap are forced by oddness of the next inverse ancestor.
The last gap can stop i halvings early. Every such integral is
$O(v^{-2})$ and $g_{k-1}(v)\le2k+\log_2 v$.
The negative and capped tails have the same bounds as in §1,
since $2^h\epsilon<1$.

## 4. Comparing the binomial coefficients

Discard $|j-2n|>10\sqrt{n\log(n+1)}$. Uniformly for $0\le q\le h$
the binomial factor in (A6) on this discarded range is
$O((n+1)^{-10})$ by Hoeffding's inequality, so the polynomial
cost above is harmless. In the retained range
$$
        \frac{\pi_l(j-q)}{\pi_l(j)}
         =\prod_{i=0}^{q-1}\frac{j-i}{l-j+i+1}=1+o(1)
$$
uniformly, since the log error is
$O(h\sqrt{\log(n+1)/n}+h^2/n)$. All other terms in the
formula for $F=1$ are nonnegative and independent of b.
Comparison to $b=0$ gives (A4) for 1.

For general F, in the retained range $d'=(8/9)^{n+o(n)}<1$
so the sites are positive. The last h bits are fixed from
the inside while the outermost l bits are uniform given
$j-q=2n+o(n)$ ones. Their multiplier times the bound for
the remaining input is at most
$(9/16)^{n+o(n)}(3/2)^{k+h}(v+1)$, up to a vanishing real
window of width d. As in Moving §4 one discards
$v>\exp(0.05n)$ at $o(1)$ cost, then replaces F by F at the
outermost l-bit intercept with error $o(1+A_n)$ uniformly.
That intercept tends in law to X of §1, here always meaning
the stationary real series. Indeed every fixed outside
prefix tends to fair independent bits. For the remainder
the expectation of the product of the first j' square-root
multipliers is bounded by the j'-th power of their population
mean, tending at the base to $(1+\sqrt3)/(2\sqrt2)<1$.
Summing this geometric bound handles the intercept tail.
This proves (A4).

The progression $2^h\mid a$ still has exponentially many
indices at the smoothing scale, and it includes $a=0$.
An estimate on the complement alone cannot settle (20).

[moving]: https://github.com/GettysburgResearch/collatz/blob/37db2dc2c3f57e4b7e55644de5dcddb2f95ee01e/research/gln-collatz-20261229/cutoff/Moving.md
[quarters]: https://github.com/GettysburgResearch/collatz/blob/37db2dc2c3f57e4b7e55644de5dcddb2f95ee01e/research/gln-collatz-20261229/cutoff/Quarters.md
[shape]: https://github.com/GettysburgResearch/collatz/blob/37db2dc2c3f57e4b7e55644de5dcddb2f95ee01e/research/gln-collatz-20261229/cutoff/Shape.md
[density]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
