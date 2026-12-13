# A Fourier estimate retaining the total number of ones

**Proposed written theorem.** Let $C_k$ be the numerator of the
fair real and ternary affine series truncated after k letters in
outermost-first order, and $Q_k$ their count. Thus $C_k/2^k$ is
the image of zero. Use the paired characters
$\chi_{\xi,\eta}(x,z)=e(\xi x-\{\eta z\}_3)$ on
$\mathbb R\times\mathbb Z_3$ as in [TWO_COPIES](TWO_COPIES.md).
Set
$$
 \begin{split}
  B_k(\xi,\eta)&=\sum_i\left|\mathbb E\mathbf1_{Q_k=i}
                          \chi_{\xi,\eta}(C_k/2^k,C_k/2^k)\right|,\\
  m&=\log_3\operatorname{ord}(\eta),\qquad
  L=\log_2(2+|\xi|),\qquad H=L+\gamma m,\qquad
  \gamma=\log_2 3,\qquad \omega=2-\gamma .
 \end{split}
$$
Thus $B_k$ permits an arbitrary complex test bounded by one on
the count. There exist absolute $\delta>0$ and $C_0$ such that
for $k\ge C_0 H$,
$$
 \begin{split}
     B_k(\xi,\eta)&\ll H^{-1/4-\delta},\\
     B_k(\xi,\eta)&\ll_A H^{-A}
               \quad\text{if } |L-\omega m|>\sqrt H\log^2(2H).
 \end{split}                                                       \tag{1}
$$
We can and will take $\delta<1/100$.
The first line strengthens the point estimate for the stationary
law by keeping the count. The second uses
[WHITE_EPOCHS](../labels/WHITE_EPOCHS.md) and the real-frequency
prefix estimate of
[PR 229, Profile §4 (11)](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Profile.md),
including its dependence on Wren and Weaver's renewal input.

## 1. A count-resolved lacunary estimate

For $k\ge C_0H$ one may shorten to $k'=\lceil C_0 H\rceil$
at exponentially small cost in H in an upper bound. Indeed the
contribution of the remaining letters to the real phase has
expected square root bounded by
$C\sqrt{|\xi|}((1+\sqrt3)/(2\sqrt2))^{k'}$. The ternary phase
is unchanged if the prefix count is at least m. Its failure
probability is exponentially small by the binomial tail.
Replacing the input in the character by this prefix, while
leaving the final count test unchanged, gives a bounded test
of the prefix count after averaging the remaining bits.

Take k equal to this shortened length. Use the even integer
$t=2\lceil(H+H^{1/8})/2\rceil$ and the frequency
$\lambda=(2^{-t}\xi,2^{-t}\eta)$ as in TWO_COPIES §2.
Define J there by the conditions
$$
           |3^q2^{-t}\xi|\ge1
               \qquad\text{or}\qquad m-q\ge C_\epsilon ,
                   \qquad 0\le q\le t.
$$
For $b=k-t$ the needed version of (5) there is
$$
                \sum_{q\in J} B_b(3^q\lambda)^2\ll_\epsilon H^\epsilon.
                                                                    \tag{2}
$$
To see this, fix the count r on the last b letters. Denote
its unnormalized endpoint measure by $\sigma_r$, of mass
$p_b(r)$. Every real interval of length $2^{-10\lceil H\rceil}$
times a ternary class of depth $10\lceil H\rceil$ has
$\sigma_r$-mass at most twice its volume. This is the fixed-count
distinct-numerator argument of TWO_COPIES §1 with b letters,
using b large enough compared with H.

For any
$P=\sum_{q\in J} a_q \chi_{3^q\lambda}$ with $\sum |a_q|^2=1$,
the moment argument in TWO_COPIES §2 gives
$\int_{[0,H^8]\times\mathbb Z_3}|P|^{2d}\,d\sigma_r\ll_d H^8$,
choosing $3^{C_\epsilon}>2d$. Indeed the corresponding Haar
moment on each unit interval is bounded. Inside the specified
cells the variation of P is exponentially small, and the
pointwise bound is $O(\sqrt H)$. The unconditioned tail over
real values above $H^8$ has mass $O(H^{-4})$ by the uniform
half moment. Hence by duality, Hölder and the triangle inequality,
$$
 \begin{split}
  \left(\sum_{q\in J} B_b(3^q\lambda)^2\right)^{1/2}
  &\le \sum_r \left(\sum_{q\in J}
                  \left|\int \chi_{3^q\lambda}\,d\sigma_r\right|^2
                       \right)^{1/2}\\
  &\ll_d H^{4/d}\sum_r p_b(r)^{1-1/(2d)}+O(H^{-7/2})\\
  &\ll_d H^{4/d}(b+1)^{1/(2d)}+O(H^{-7/2}).
 \end{split}
$$
Choose d sufficiently large for (2).

Let $A_q$ be the complex t-letter prefix amplitude at count q
from TWO_COPIES (6). By composition and the triangle inequality,
$$
                B_k(\xi,\eta)\le\sum_{q=0}^t |A_q|B_b(3^q\lambda).
$$
The omitted counts outside J cost $O_\epsilon(H^{-3/8})$
by the binomial bound there. On J use (2),
$\max|A_q|\ll H^{-1/2}$ and
$\sum_{q\in J}|A_q|\ll H^{-c}$ from TWO_COPIES (7).
This proves the first line of (1).

## 2. Unequal real and ternary scales

We first record the two single-coordinate estimates for a fair
word of length b:
$$
 \begin{array}{ll}
 B_b(\xi,0)\ll_A L^{-A}, & b\ge C L,\\
 B_b(0,\eta)\ll_A (1+m)^{-A}, & b\ge C(1+m).
 \end{array}                                                       \tag{3}
$$
For the first, by symmetry take $\xi>0$ and write
$\xi=3^r v$ with $1\le v<3$. Use the stopping prefix in
Profile §4 (11) cited above, with $n=0$. It ends at a marked
pair of gaps, so the number of letters used and the count on
them are determined by the gap pair totals. Except with
exponentially small error in a positive power of r the prefix
has at most $Cr$ letters, by the stopping estimate there. On
the event that it fits, condition on those pair totals.
The remaining real multiplier is determined by them. The
expectation of the remaining phase times the final count test
is therefore a weight of modulus at most one determined by
the totals. Apply (11), including the cut on the prefix length.
This works even for b much larger than r.

For the second use $m-1$ complete geometric gaps, whose total
length s is at most b except with exponentially small probability
for large m. After these gaps the remaining ternary multiplier
is $3^{m-1}2^{-s}$, so the conditional remaining phase and
final count test average to a bounded function of s. Use
WHITE_EPOCHS (1). Small parameters in both lines are trivial.

For the second line of (1) write $D=L-\omega m$ and consider H
large. If D is positive stop after m gaps, of total length S.
With error smaller than every inverse power of H we have
$|S-2m|\le D/4$ by the exponential tails and the deviation
bound for sums of geometrics. For $m=0$ use $S=0$.
The ternary character on the remaining letters is trivial.
The real frequency there is $3^m2^{-S}\xi$, with log magnitude
between $D/2$ and $2D$ for H large. Apply the first line of (3)
at the remaining length, taking $C_0$ sufficiently large.

If D is negative put $r=\lfloor|D|/(2\omega)\rfloor$.
Stop after $m-r$ gaps. Outside the analogous deviation event
$|S-2(m-r)|>|D|/4$, the real frequency on the remaining
letters has magnitude at most $2^{-|D|/4}$. Delete it at
exponentially small cost in $|D|$ by the uniform half moment.
The remaining character has exact ternary depth r, so apply
the second line of (3). This proves (1).

## 3. Summing over a moving count

For $P\ge2$ consider a set I of integers j, a nonzero
$a\in\mathbb Z[1/3]$, and the joint frequencies
$$
             \xi_j=3^j a,\qquad \eta_j=3^j a\bmod1 .
$$
Assume $H_j\le P$ on I and $k\ge C_0 P$. Then
$$
             \sum_{j\in I} B_k(\xi_j,\eta_j)
                                  \ll P^{1/4-\delta/2}.            \tag{4}
$$
Indeed $D_j=L_j-\omega m_j$ is strictly increasing, with
increments bounded below by an absolute constant. While
$m_j>0$ this follows from the decrease of $m_j$ by one. Once
$m_j=0$ the real argument is a nonzero integer and triples
at each step. On $H_j\asymp H'$ there are therefore $O(H')$
terms, with only $O(\sqrt{H'}\log^2(2H'))$ inside the band
in (1). Apply (1) and sum over dyadic sizes.

The sign of the trit argument here corresponds to the
character convention in TWO_COPIES. This summed saving
will control frequencies that occur after a nonzero carry in
[the integer lift](LIFT_FOURIER.md).
