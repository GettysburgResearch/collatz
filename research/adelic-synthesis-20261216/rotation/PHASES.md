# Near-maximal exact rigidity within a vanishing distance of rank one

**Proposed written argument.** The integer statements below are
elementary. Results on the complex phases use the complex Schanuel
bound as an external input. The construction works on **every positive
launch** of the shortcut map, including one followed immediately by
a very long division by two. It works separately on ordinary odd
tracks above their starting height, using their original binary angle.

Fix $0<\varepsilon<1$. Write $e(z)=\exp(2\pi i z)$, use natural
logs except where a base is specified, and let $Y\to\infty$.
Use either observation below.

* **Every launch.** Start the shortcut map on a positive integer
  $x_0$, use $e_t=x_t\bmod 2$, $2x_{t+1}=3^{e_t}x_t+e_t$.
  Put $y_t=2x_t+1$, $Y=y_0$, $z_t=e(\log_3 y_t)$.
* **Future minimum.** Use ordinary odd states $y_t$ with
  $2^{a_t}y_{t+1}=3y_t+1$ and $a_t\ge1$. Require $y_t\ge Y=y_0$
  through the indicated dates. Put $z_t=e(\log_2 y_t)$.

For some $c_\varepsilon>0$ put
$$
             m=\left\lfloor\sqrt{c_\varepsilon\log Y/
                                       \sqrt{\log\log Y}}\right\rfloor,
              \qquad n=m^2.
$$
All statements apply once Y is sufficiently large.

1. The columns $(v_p(y_t))_{p>3}$ at dates $0\le t\le n$
   have rational rank at least $(1-\varepsilon)n$.
2. With the Schanuel input, **every square minor** of the Hankel
   array $(z_{i+j})_{0\le i,j\le\lfloor n/2\rfloor}$ is nonzero.
   For a primitive odd cycle of any length p, even without a
   size condition, the whole cyclic phase array
   $(e(\log_2 y_{i+j\bmod p}))_{0\le i,j<p}$ is nonsingular.
3. Still with that input, take the $m\times m$ array of distinct dates
   $Z_{ij}=z_{1+mi+j}$, $0\le i,j<m$. Every complex matrix of
   rank $r\le m$ agrees with Z on at most
   $$
                      r(2m-r)+\varepsilon m^2                       \tag{1}
   $$
   entries, even with an arbitrary choice of the agreement set.
4. Yet both local arrays have a complex rank-one approximation of
   maximum entrywise error $Y^{-1+o(1)}$ or better, elementarily.

Thus exact rank and even exact entrywise rigidity need not obstruct
a very accurate rank-one fit on the same integer data. The fit scale
is different from the absolute integer-height test in [Power](POWER.md).

## 1. A binary divisibility argument on both clocks

The shortcut substitution has the same additive term on both branches:
$$
                       2y_{t+1}=3^{e_t}y_t+1 .
$$
Indeed $2e_t+2=3^{e_t}+1$. Write $A_t=t$, $Q_t=\sum_{j<t}e_j$
in this case. For the future minimum instead put $A_t=\sum_{j<t}a_j$
and $Q_t=t$. In either case
$$
       y_t=3^{Q_t}2^{-A_t}Y R_t,\qquad R_t=1+r_t/Y,
       \qquad r_t=\sum_{j<t} 2^{A_j}3^{-Q_{j+1}}.                 \tag{2}
$$
In particular $3^n r_t$ is an integer, $v_2(r_h-r_i)=A_i$
for $i<h$ by the first summand, and $A_i\ge i$.
The shortcut bound $0\le r_t\le2^n$ holds without a floor assumption.
For the odd map $R_t=\prod_{j<t}(1+1/(3y_j))$ gives
$0\le r_t\le n$ for large Y. In both versions
$A_t=O(n+1)$, using $2^{A_t}\le 3^t R_t$ in the odd case.

Here is the needed half of the divisibility argument of
[Jets](../JETS.md), with an exponential allowance for the
size of $r_t$. Fix $P>4$ and $U=\lfloor(\log Y)^P\rfloor$.
Choose $D>0$ with $D^2(\log 2)/2>P+3$,
$k=\lceil D\sqrt{\log\log Y}\rceil$, and
$c_\varepsilon\le1/(4D)$, with P chosen in §2.
There is no nonzero integral vector $(w_1,\ldots,w_n)$ with
$|w_i|\le U$ and $\prod_{i=1}^n R_i^{w_i}=1$.

Indeed add $w_0=-\sum_{i=1}^n w_i$, harmless since $R_0=1$.
Then
$$
                        \sum_i w_i r_i^j=0\qquad(0\le j\le k).
$$
For the induction use $\sum_i w_i\log(1+r_i/Y)=0$ and the
alternating remainder through degree j. After lower moments vanish
the j-th moment has absolute value at most
$2nU(2^n)^{j+1}/Y<3^{-nj}$, while it belongs to $3^{-nj}\mathbb Z$.
The strict inequality follows from
$nk\log6\le(\log6/4+o(1))\log Y$ and
$n+\log(nU)=o(\log Y)$.

Suppose the support is $s_0<\cdots<s_l$. Vandermonde interpolation
at distinct $r_i$ forces $l\ge k+1$. Test the moments against
$\prod_{j=1}^k(T-r_{s_j})$. The first value has binary order
$kA_{s_0}$, and all surviving later values have order
$\sum_{j=1}^k A_{s_j}$. Hence
$$
             2^{\sum_{j=1}^k(A_{s_j}-A_{s_0})}\mid w_{s_0}.
$$
Its divisor is at least $2^{k(k+1)/2}>nU$, a contradiction.
Only the binary order was needed, so repeated values of $Q_t$
cause no problem.

## 2. Many independent directions

The full valuation columns of the $R_i$ for $1\le i\le n$ have
entries of magnitude $O(\log Y)$ by (2) and elementary height
bounds. If their rational rank is d, project onto d independent
rows. All $U^n$ combinations with coefficients in $[0,U)$ are
distinct by §1 and unique factorization. Therefore
$$
            U^n\le (1+O(nU\log Y))^d,\qquad
            d/n\ge P/(P+2)-o(1).
$$
Choose P large enough for this lower limit to exceed
$1-\varepsilon/2$. After removing the rows at two and three
the rank drops by at most two. What remains consists of differences
between the valuation columns for $y_i$ and $y_0$. The unshifted
columns at $0,\ldots,n$ have at least the remaining rank. Dropping
the first date costs at most one more, leaving at least
$(1-\varepsilon)n$ even on the distinct-date array.

## 3. What is used from the OpenAI result

At [openai/math, revision d8a83e9][O] the actual Lean declaration
`OAI.NumberTheory.Transcendence.schanuel` takes a finite tuple of
complex numbers linearly independent over the rationals. It bounds
the transcendence degree over the rationals of the field generated by
the tuple and its exponentials below by the tuple length. It invokes
[Conjecture.holds in the proof source][P]. We checked the source
statement and invocation without rebuilding that formalization.
The following application is conditional on that precise input.

For a prime base b and any finite set of other primes S, put
$W=2\pi i$, $L=\log b$, $L_p=\log p$ for $p\in S$.
The list
$$
          W,L,(L_p)_{p\in S},(W L_p/L)_{p\in S}
$$
is rationally linearly independent. Separate real and imaginary
parts and use unique factorization for the real logarithms.
Its exponentials are algebraic except possibly for
$\chi_p=e(\log_b p)$. All the last arguments themselves are
rational functions of $W,L,L_p$. Schanuel therefore forces
$W,L,(L_p),(\chi_p)$ to be algebraically independent over the
algebraic numbers, since this generating list has precisely
the required length. In particular distinct Laurent monomials
in the $\chi_p$ are linearly independent over the algebraic
numbers. Algebraic independence of a sublist of monomials is
equivalent to rational linear independence of the exponent vectors,
by expanding any proposed polynomial relation.

Apply this to all prime factors except b in the given table.
By §2 the field generated by the entries of Z has transcendence
degree at least $(1-\varepsilon)m^2$. The entries of any rank-r
matrix generate a field of transcendence degree at most $r(2m-r)$,
by choosing r independent rows and columns with invertible
intersection and expressing the remaining entries rationally.
Each changed cell can increase that bound by at most one, proving (1).

## 4. Nonzero Hankel minors

Take increasing row and column index sets $i_a,j_a$ of equal
size from the local Hankel array. In the expansion of the
determinant the increasing matching uniquely maximizes
$\sum_a(i_a+j_{\pi(a)})^2$ by strict rearrangement. Its multiset
of dates thus differs from that of every other term. If its
phase monomial coincided with another, let $w_t$ count the
difference of date multiplicities. Then $\sum w_t=\sum t w_t=0$
and $|w_t|\le n$.

By unique factorization, $\prod y_t^{w_t}$ would be a power
of the base b. For the shortcut the factor $2^{-A_t}$ in (2)
cancels in this product, and the $3^{Q_t}$ are already powers
of b. For the odd clock the factor $3^{Q_t}$ cancels and
the $2^{-A_t}$ are powers of b. Hence $\prod R_t^{w_t}$ would
be a power of b. Its logarithm is $O(n^2 2^n/Y)=o(1)$,
so it would equal one. This is impossible by §1, because the
difference is nonzero and its sum is zero. The increasing term
therefore cannot cancel, by §3.

On a primitive odd cycle the distinct odd heights give distinct
monomials for $b=2$ directly. Every discrete Fourier coefficient
is a nonzero linear combination over the algebraic numbers. The
cyclic Hankel array is a circulant up to reversal of columns,
so all modes being nonzero proves nonsingularity.

Finally (2) gives $z_t=e(\log_3 Y)e(-t\log_3 2)e(\log_3 R_t)$
on shortcut dates, and
$z_t=e(\log_2 Y)e(t\log_2 3)e(\log_2 R_t)$ on odd dates.
Deleting the last factor costs $O(2^n/Y)$ uniformly and leaves a
single exponential in t. It gives a rank-one matrix on both local
grids. This verifies the claimed limitation of the exact result.

[O]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/Transcendence/Schanuel.lean#L10-L15
[P]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/Transcendence/Schanuel/Proof.lean
