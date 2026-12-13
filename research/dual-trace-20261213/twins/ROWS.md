# What the twin estimate forces inside a short interval

**Proposed deduction.** We use the actual asymptotic of
[Lichtman, Theorem 1 and the following paragraph](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf)
as a **source-qualified** input. Fix an odd prime power $q=p^a>(600ep)^2$.
Write $w(F)=n\,1_{\{F\ {\rm irreducible}\}}$ on monic F of degree n.
For uniform such F the input is
$$
 R(h)=\mathbb E_F w(F)w(F+h)= S_q(h)+O_q(q^{-cn}),
 \qquad 0\ne h,\quad\deg h<n .                               \tag{1}
$$
The constant c is positive and may be decreased. Also
$\mathbb E w=1+O(q^{-n/2})$ and $R(0)=n\mathbb E w$ by the elementary
irreducible count.

Let $V=\{g:\deg g<m\}$, $M=q^m$, with
$100\log_q(2n)\le m=o(n)$. Split $F=H+g$ into the high coefficients
H and $g\in V$. Call H a row. The input variables H and g are independent
uniform. For **any** function of the row with $|f|\le1$ put
$$
 R_f(h)=\mathbb E_{H,g} f(H)w(H+g)w(H+g+h).
$$
Then
$$
 \boxed{\ \mathbb E_{h\in V}|R_f(h)-(\mathbb E_H f)R(h)|^2
                  \ll_q q^{-m/15}.\ }                        \tag{2}
$$
The estimate is uniform in f chosen *before* h. It does not permit
an arbitrary different f for each h. For the single prime weight
the row density satisfies
$$
 \mathbb E_H|\mathbb E_g w(H+g)-1|^2\ll_q (n+m+1)/M+q^{-cn}.
                                                                    \tag{3}
$$

## 1. Diagonalizing the shifts

For a character $\chi$ of the additive group V write
$C_\chi(H)=\mathbb E_g w(H+g)\overline{\chi(g)}$.
With normalized Fourier transforms the coefficient of $R_f$ at
$\chi$ is $\mathbb E_H f(H)|C_\chi(H)|^2$. This identity is exact.
Write $b_\chi=\mathbb E_H |C_\chi(H)|^2$, so
$\sum_\chi b_\chi=R(0)\le n$.

Put
$$
 C=\prod_P(1-(|P|-1)^{-2})>0,\qquad
 a(d)=\mu^2(d)\prod_{P\mid d}(|P|-2)^{-1}
$$
for monic d, including 1. Then $S_q(h)=C\sum_{d\mid h}a(d)$ for
$h\ne0$. We have $\sum_{\deg d\le j} a(d)\ll_q j+1$ by bounding by
the Euler product through degree j and using at most $q^i/i$
irreducibles of degree i. In particular
$\sum_{\deg d\ge j}a(d)/|d|\ll_q (j+1)q^{-j}$.
Expanding (1) and averaging over multiples of d in V yields
$$
 b_\chi=C\sum_{\substack{\deg d<m\\\chi|_{V\cap(d)}=1}}
               \frac{a(d)}{|d|}
                 +O_q((n+m+1)/M+q^{-cn}).                   \tag{4}
$$
Indeed removal of zero from every subgroup costs at most
$C\sum_{\deg d<m}a(d)/M$ and the actual zero term is $R(0)/M$.
For the trivial character, the full Euler product is 1, since
$1+1/(|P|(|P|-2))=(1-(|P|-1)^{-2})^{-1}$. This proves (3).

## 2. Small conductors and a saturation identity

Let $D=\lfloor m/10\rfloor$. Call a character small if it factors
through reduction modulo some squarefree d of degree at most D.
Otherwise (4) bounds $b_\chi$ by
$O_q((m+1)q^{-D}+(n+m+1)/M+q^{-cn})$.
For a small character take its primitive conductor l, the product
of those primes of d on which its local character is nontrivial.
This is unique since the reduction to any two such moduli jointly
is surjective onto the compatible pairs by the Chinese remainder
theorem and $\deg[d,d']\le 2D\le m$. When $\deg e<m-D$,
$\chi|_{V\cap(e)}=1$ is equivalent to $l\mid e$ by the same argument.
The Euler product in (4) now gives
$$
 b_\chi=\varphi(l)^{-2}+O_q(E),
 \qquad E=(n+m+1)q^{-(m-D)}+q^{-cn}.                          \tag{5}
$$
Indeed including P in l forces selection of that local term of
the product, of relative weight $(|P|-1)^{-2}$.
Here $\varphi(l)$ counts units modulo l.

Knowing a second moment need not determine the magnitude in each
row. The vanishing of w on nonunits provides the matching lower
bound. For each squarefree d of degree at most D put
$$
 A_H(r)=|d|\mathbb E_g w(H+g)1_{H+g\equiv r\bmod d},
 \qquad U_d(r)=\frac{|d|}{\varphi(d)}1_{(r,d)=1}.
$$
Both vanish off the units. The Fourier coefficient of $A_H$
at a character of the quotient has modulus $|C_\chi(H)|$
for the associated small character. The corresponding coefficient
of $U_d$ has modulus $1/\varphi(l)$ by summing separately over each
local field's nonzero elements. By Parseval, (5), and the support,
$$
 \begin{aligned}
 \mathbb E_{H,r}|A_H(r)-U_d(r)|^2
 &=\sum_{\chi\bmod d} b_\chi
       -\frac{|d|}{\varphi(d)}(2\mathbb E w-1)\\
 &\ll_q |d| E .                                             \tag{6}
 \end{aligned}
$$
Here $c$ may be taken below $1/2$. In particular
$\sum_{l\mid d}\varphi(l)/\varphi(l)^2=|d|/\varphi(d)$.
No hypothesis about distribution of irreducibles in a short
arithmetic progression has been added.

## 3. Uniform covariance

Sum (6) over d and use Parseval and the reverse triangle inequality.
For small characters the sum of
$\mathbb E_H(|C_\chi(H)|-1/\varphi(l))^2$
is $O_q(q^{2D}E)$. Thus Cauchy–Schwarz bounds the sum over these
characters of the absolute covariances
$\big|\mathbb E_H[(f-\mathbb E f)|C_\chi|^2]\big|$
(where the integrand is $(f-\mathbb E f)|C_\chi|^2$) by
$O_q((q^{2D}E(n+q^{2D}E))^{1/2})$. Indeed subtract the constant
$1/\varphi(l)^2$ inside each covariance and factor the difference
of squares. For all other characters the sum of squared absolute
covariances is at most $4n\max_{\chi\ {\rm not\ small}} b_\chi$,
interpreted as zero for an empty set. Parseval in h gives (2)
since $n\le q^{m/100}$ and $m=o(n)$.

The point of the second description (6) is that the multiplicity
of the small local modes has been paid for by exact missing
residues. A bound by the largest nontrivial $b_\chi$ alone would
leave an error of constant order even as m grows.
