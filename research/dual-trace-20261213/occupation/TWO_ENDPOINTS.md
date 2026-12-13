# The number of endpoint digits that two related starts can retain

**Proposed written theorem.** We use the notation of
[TWO_STARTS](TWO_STARTS.md), with a fixed signed rational
$\alpha=a/d\notin 3^{\mathbb Z}$ and a,d odd. For Haar X
and $Y=\alpha3^e X+b$ write $I_n,J_n$ for the odd departure
counts and $X_n,Y_n$ for the states at date n. Put
$$
 \begin{split}
  P_n&=\mathcal L(I_n,J_n),\qquad U_m=\operatorname{Unif}(\mathbb Z/2^m),\\
  \Delta_{n,m}&=d_{\rm TV}\big(
     \mathcal L(I_n,J_n,X_n\bmod2^m,Y_n\bmod2^m),\quad
                                   P_n\otimes U_m\otimes U_m\big).
 \end{split}
$$
Equivalently, retain the **next m parities of each arm** after
the two counts. All inputs need only be sampled modulo $2^{n+m}$.
The following bound holds uniformly in the binary translation b.
For each fixed $C>0$ and $|e|\le C\sqrt n$ we have, for all
sufficiently large n and $m\ge m_0(\alpha,C)$,
$$
       \boxed{\displaystyle
           \Delta_{n,m}\asymp_{\alpha,C}\min(1,m/\sqrt n).}         \tag{1}
$$
The upper bound holds for every $m\ge1$. Moreover
$\Delta_{n,m}\to1$ when $m/\sqrt n\to\infty$.
By TWO_STARTS (1), the law with all four coordinates independent
and the true marginals is also a valid approximation in total
variation if and only if $m=o(\sqrt n)$.

This sharpens TWO_STARTS §6. The change in the proof is to use
the square sum of each character transform on **one residue
class at a time**. The sum over the endpoint frequencies then
has no exponential cost in m. We also need
[TWO_LOCAL (1)](TWO_LOCAL.md). Both inputs are proposed
written proofs using the Subspace Theorem.

## 1. A count-resolved estimate

For each i,j let $E_{n,m}(i,j)$ be the sum norm of the
difference of the two endpoint measures, restricted to this
count pair on both sides. It includes the probability of the
count pair, so $2\Delta_{n,m}=\sum_{i,j}E_{n,m}(i,j)$.
For each $A>0$ there is a $c_A>0$ such that, with
$g=e+j-i$, we have
$$
       E_{n,m}(i,j)\ll_{A,\alpha}
            (n+1)^{-1}(1+|g|)^{-A}
       \qquad\big(m\le c_A |g|,\quad n\ge 400(1+|e|)\big).         \tag{2}
$$
The constants in this proof may be ineffective.

We first prove a window bound replacing (7) of TWO_STARTS.
Take $G$ large, $h=\lfloor G/16\rfloor$, $L_0=10G$,
$W_G=L_0+h$, and $G/2\le |e|\le 3G$. We claim that
$$
                 \Delta_{W_G,m}\ll_{A,\alpha} G^{-A}
                              \quad(1\le m\le c_A' G)              \tag{3}
$$
for sufficiently small $c_A'>0$. Interchange the arms for
negative e as in that proof. Retain prefix count pairs and
numerators at $L_0$ as in TWO_STARTS §3. The cost of omitting
the rest is $O_A(G^{-A})$. At fixed retained counts let
$s\in[4h,100h]$ be the new level and $\mu$ the subprobability
measure of the incoming offset D modulo
$M=2^{h+m}$, including the prefix probabilities.
Since $M\le |a|3^s\le 2^{L_0}$, the proof of TWO_STARTS (8)
gives
$$
    \sum_{u\bmod M}|\widehat\mu(u)|^2\ll G^{2B},\qquad
    \widehat\mu(u)=\sum_{D\bmod M}\mu(D)e_0(uD/M),                  \tag{4}
$$
for a fixed B depending on A, with $e_0(t)=\exp(2\pi\mathrm i t)$.

For a suffix count l and a frequency u write
$$
      A_l(u)=\mathbb E\,\mathbf1_{Q_h=l}
                          e_0(-3^{-l}u C_h/M)
$$
with $C_h$ the suffix numerator of an independent word. Two
facts will be used. First for **every** $v\bmod2^m$,
$$
                \sum_{u\equiv v\bmod2^m}|A_l(u)|^2=p_h(l).         \tag{5}
$$
Indeed as u runs over these $2^h$ lifts, the intercepts
$-3^{-l}C_h$ of the different words at count l are distinct
modulo $2^h$, and each word has weight $2^{-h}$. Use
orthogonality on the lifts. The same bound holds after
multiplication by any fixed odd binary unit and a corresponding
permutation of the residue classes.

Second, for any fixed K, taking $c_A'$ small enough in terms
of K, for all l and q we have
$$
    \sup_{u\not\equiv0\bmod2^m}
                   |A_l(-\alpha3^s u)A_q(u)|\ll_{K,\alpha} h^{-K}. \tag{6}
$$
To check this, divide the common power of two from the frequencies
and modulus. The remaining modulus is $2^{h+b'}$ where
$1\le b'\le m$ and the frequencies are odd. Apply the proof
of TWO_STARTS (5), using that modulus. The only change is that
the remaining length R in (6) there includes $b'$ extra
digits. The number of geometric blocks is fixed in terms of K.
Taking $m/h$ sufficiently small preserves $R<t/2$ on every
selected block of length t. Thus the same Subspace Theorem
argument applies, and gives (6).

## 2. Summing the endpoint frequencies

At fixed incoming counts and slope $a'=\alpha3^s$ take
suffix counts l and q and final endpoint residues v,w
modulo $2^m$. By the parity bijection each word and endpoint
residue determine one incoming residue modulo M. Fourier
inversion for their incoming difference gives joint mass
$$
 2^{-2m}\sum_{u\bmod M}\widehat\mu(-u)
        A_l(-a'u) A_q(u)
       e_0\left(\frac{u}{2^m}
                   (3^{-q}w-a'3^{-l}v)\right).                    \tag{7}
$$
For instance before inversion the two incoming residues x,y
have joint mass $M^{-1}\mu(y-a'x)$, and for the first word
$x=-3^{-l}C_h+2^h3^{-l}v$. This gives the normalization in (7).
The part $u\equiv0\bmod2^m$ is exactly the joint count mass
times $2^{-2m}$, by summing over the endpoints.

Test the rest of (7) against any function bounded by one on
the endpoint pair. Its normalized average against the displayed
character is a coefficient $b_{u\bmod2^m}$. By Parseval,
$\sum_{r\bmod2^m}|b_r|^2\le1$, since the characters at distinct
r are distinct in the second coordinate. Applying Cauchy–Schwarz
first in u with (4), then grouping by its residue, bounds the
absolute error by
$$
 C G^B \left(
  \sum_{r\ne0\bmod2^m}|b_r|^2
   \sum_{u\equiv r\bmod2^m}|A_l(-a'u)A_q(u)|^2
             \right)^{1/2}
           \ll_{K,\alpha}G^B h^{-K/2}.                            \tag{8}
$$
The inner sum uses (6) for one copy of the product and
Cauchy–Schwarz with (5) for the other. This proves the desired
sum-norm bound at these prefix and suffix counts. There are
$O(G^4)$ choices of the four counts. Taking K large in terms of
A and B proves (3).

## 3. Returning to a long trajectory

Use bands $G\le |g|<2G$ with G dyadic. Suppose first that
$W_G\le n/2$ and $n\ge400(1+|e|)$. Condition on the history
through $k=n-W_G$. For initial level of magnitude in
$[G/2,3G]$ at this date, apply (3). For other levels, arrival
in the target band requires a change of at least $G/2$ in
$W_G$ dates, costing $O(\exp(-cG))$ by the martingale bound.
The same cost applies to the comparator with uniform endpoints
since it keeps the actual counts. In both cases only a starting
level of magnitude at most $14G$ can contribute.

For a fixed final pair i,j only $O(G^2)$ prefix count pairs
are possible, each of probability $O_\alpha(1/n)$ by TWO_LOCAL.
Thus (3) with a suitably higher power proves (2).
To get the total error on the band, use instead the bound
$O_\alpha(G/\sqrt n)$ on the probability that $|g_k|\le14G$
from TWO_STARTS (11). This gives
$$
           \sum_{i,j:\ G\le |g|<2G} E_{n,m}(i,j)
              \ll_{A,\alpha} G^{-A}/\sqrt n
                \qquad (m\le c_A'' G).                            \tag{9}
$$
All window restrictions in this argument, including the
restriction on final counts, are applied after forming the
joint-law error. Thus the uniform endpoint term being
subtracted uses exactly the same count mass.

If $W_G>n/2$, then $G\gg n$, and the entire band has
probability $O(\exp(-c n))$ by the martingale bound from
$|e|\le n/400$. This proves (2) and (9) there too, since
$|g|\le n+|e|$. Increasing the constants handles bounded G.
Finally use the gap bound of TWO_STARTS (11) for
$|g|\le C_1 m$, with $C_1$ a sufficiently large fixed
constant, and sum (9) for the remaining bands. This proves
the upper bound in (1).

## 4. A support obstruction

Set $\gamma=\log_2 3$. Take an ordinary integer representative
of b modulo $2^{n+m}$. Given counts i,j put $g=e+j-i$,
$g_+=\max(g,0)$ and $g_-=\max(-g,0)$. If $R_n,R'_n$ denote
the two numerators divided by $2^n$, then
$$
 d3^{g_-}Y_n-a3^{g_+}X_n
       \equiv d3^{j+g_-}b/2^n+d3^{g_-}R'_n-a3^{g_+}R_n
                                              \pmod{2^m}.          \tag{10}
$$
The right side is an ordinary integer by the branch identity,
as in TWO_PROFILE (7). This follows by using the chosen
representative of b to define Y in the binary integers, which
does not affect the required finite observations. When both
normalized numerators are at most B, the residue on the left
is therefore within a known interval of
$O_\alpha(1+3^{|g|}B)$ consecutive residues. Under independent
uniform endpoints given the same counts the left side is
uniform, since its two coefficients are odd.

We record the localized tail estimate for $B\ge2$, $G\ge1$,
$|e|\le C\sqrt n$ and n sufficiently large,
$$
     \Pr\{|g|\le G,\ \max(R_n,R'_n)>B\}
        \ll_{\alpha,C} \frac{G+1}{\sqrt n} B^{-c}
                                              +\exp(-c n).         \tag{11}
$$
Indeed in either arm, writing $q_k$ for the count in the
last k letters, the normalized numerator is bounded by
$\sum_{1\le k\le n} 2^{-k}3^{q_k}$ by the affine recursion.
For sufficiently large B, if it exceeds B then some
$k\ge c_0\log B$ satisfies $q_k>.55k$, taking $c_0>0$
small. The earlier terms cost $O((3/2)^{c_0\log B})$ and
the later ones otherwise have a summable geometric bound.
For $k\le n/2$ the earlier gap must satisfy
$|g_{n-k}|\le G+k$, of probability $O_{\alpha,C}((G+k)/\sqrt n)$.
Given that history the chosen arm's final k bits are fair,
so the extra cost is $O(\exp(-c' k))$. Larger k can be
charged just by the binomial tail. Summation proves (11),
using the usual gap bound for bounded B.

Take first $m\le\sqrt n$, and
$G=\lfloor m/(2\gamma)\rfloor$ sufficiently large.
The actual mass of $G/2\le g\le G$ is at least
$c_{\alpha,C} G/\sqrt n$. Indeed take
$|i-n/2|\le\sqrt n$ and $j=i-e+g$. Both marginal binomial
probabilities are bounded below by $c_C/\sqrt n$ by Stirling.
For these atoms the error in TWO_LOCAL (1) is at most
$O_{\alpha,C}(n^{-3/2}+1/(n G))$, so each contributes at
least $c'_C/n$ for G and n large enough.

Choose B fixed and sufficiently large so that (11) removes
at most one quarter of this band's mass. In the band, for
all sufficiently large m, the interval in (10) has length
at most $2^m/4$. Test the event that the counts belong to
the band and the endpoint combination lies in that interval.
Its probability under the comparator is at most one quarter
of the band's mass. This gives the required lower bound in
(1). For $m>\sqrt n$ project the observation onto
$\lfloor\sqrt n\rfloor$ endpoint bits and use monotonicity
of total variation.

If $m/\sqrt n\to\infty$, instead take
$G=\lfloor m/(2\gamma)\rfloor$ and the full band $|g|\le G$.
It has probability tending to one by the martingale bound.
Take $B=2^{m/4}$, using the unconditional half moment to
discard large numerators. The interval in (10) now has
relative size $O_\alpha(2^{-m/4})$ and the same test proves
the limit one.

These are estimates for average absolute errors on the
endpoint grid. They do not estimate the relative error of
a single event of probability $2^{-m}$ when m is large.
