# Two stopped clocks at the square-root rotation scale

**PROPOSED, conditional on [Prefix](PREFIX.md) and the two-logarithm bound of [Pair window §4](PAIRWINDOW.md).** We use the same invariant-label setting as Pair window. The comparison below costs $O(R^{-1/2})$ per stage of length proportional to U on bit rank R, for $U\ge\sqrt R$ in the specified range. It uses the pair bound of Leen and joint clock and trit mixing (J) through Prefix. The logarithmic-form bound is needed only to separate distinct angles in a polynomial interval of indices. These outside inputs are used as stated.

The two coordinates are sampled along the **same** real line. We shift them by one common source displacement. Prefix indicators then multiply differences of labels at consecutive gains. Each difference is supported on a small set of binary residues. One coordinate can use a long binary prefix, the other a short one. A bound on every dyadic Fourier band compensates for this shorter prefix.

## 1. Statement

Put $\alpha=\log_2 3$, $d=2-\alpha$, and let $[t]_d$ be the representative of t modulo d in $[0,d)$. Take real $|f_i|\le1$ on the positive integers invariant under the shortcut T, for $i=1,2$. Write $g_i(y)=f_i(\lfloor y\rfloor)$ for $y\ge1$ and zero otherwise, $F_i(s)=g_i(2^s)$, and
$$
           C_u(a,b)=\frac1d\int_0^d F_1(a+t)F_2(b+[t+u]_d)\,dt.
$$
For large real R assume
$$
 \sqrt R\le U\le R^{9/10},\quad U\in\mathbb N,\qquad
 R-1\le a,b\le R,\quad b-a=k\alpha+h,\quad
 k,h\in\mathbb Z,\quad |k|\le U/2 .
$$
Let u be uniform among the integers in $[U,2U)$, with a and b independent of u. Use
$$
             n=\lfloor U/100\rfloor,\quad J=2^{dn},\qquad
             L_1=dn+a-R,\quad L_2=dn+b-R.
$$
Take independent ideal clocks $(\tau,Q),(\tau',Q')$ of Prefix at $L_1,L_2$, respectively. Then
$$
 \boxed{\quad
 \mathbb E_u\left|C_u(a,b)-
        \mathbb E_{Q,Q'} C_u(a+\alpha Q-\tau,b+\alpha Q'-\tau')\right|
                                                 \ll R^{-1/2}. \quad}       \tag{1}
$$
The translated positions lie in $[R-dn-1,R-dn]$. The implicit constant is independent of the labels.

On either piece of the integral split at the wrap of $[t+u]_d$, set $x=2^{a+t}$. The other argument is $\lambda x$, where
$$
       \lambda=2^{b-a+u-d(\lfloor u/d\rfloor+e)}
              =3^M2^{-\nu},\qquad e=0\ \text{or }1.
$$
For fixed e use the displayed formula for all u, even on a piece of zero length. Here $M=k+\lfloor u/d\rfloor+e$ and $\nu$ is an integer. For large R,
$$
         1/4\le\lambda\le4,\qquad 2U\le\nu\le10U.              \tag{2}
$$
Indeed $|\nu-\alpha M|=|\log_2\lambda|<2$ and $1.8U\le M\le5.5U$.

## 2. Shifting both tests

Use Prefix notation $t_q,G_q,S_q$ at level $L_1$, with primes at $L_2$. Use $q_- =\lfloor0.9 n\rfloor$, $q_+=\lceil1.1 n\rceil$ in place of a and b there. Let $Q^*(x)$ denote the actual count at $\lfloor x\rfloor$ clipped to $[q_-,q_+]$, also on paths not reaching the level. Define
$$
  Z_q(x)=g_1(G_qx),\qquad
  \Delta_q(x)=Z_q(x)-Z_{q+1}(x),\qquad
  Z(x)=\mathbb E_Q Z_{Q^*}(x)
$$
with the last count drawn from the **ideal** clipped law. Define the primed versions using $g_2$. All sums over prefix indices q or r below run from $q_-$ to $q_+-1$.

Let z be uniform on $[-J,J]$. For each fixed z in that interval, the original integrand $g_1(x)g_2(\lambda x)$ may be replaced by
$$
           Z_{Q^*(x)}(x+z)\ Z'_{Q'^*(\lambda x)}(\lambda(x+z))  \tag{3}
$$
at normalized integral cost $O(R^{-1/2})$. We give the details on the first coordinate, over the full shell $[2^a,2^{a+1}]$ with measure $dx/2^a$. The other coordinate has the same estimates since its argument on the wrap piece is in its own shell and $|\lambda z|\le4J$.

The unclipped count is outside the retained range on a proportion $O(e^{-cn})$ by Prefix (4) and the complete binary periods through $t_{q_+}<3n$. On a fixed stopped word with $q_-\le q\le q_+$, the integer launch $m=\lfloor x\rfloor$ lies in one class modulo $2^{t_q}$ and the endpoint
$$
                        y=T^{t_q}m=G_qm+D
$$
lies in a progression of step $3^q$. The offset D is fixed by the word. The proposed new integer $\lfloor G_q(x+z)\rfloor$ differs from y by $\lfloor G_q(\{x\}+z)-D\rfloor$. There are only a bounded number of possible shifts, each of size $O(1+D)$, even allowing the whole range $|z|\le4J$.

For each shift the discrepancy of labels is bounded by twice the indicator of failure of counted fusion through $l=\lfloor R/4\rfloor$ shortcuts at that pair of endpoint starts. This is a binary-periodic event of period $2^l$. The endpoint progression runs uniformly through that period since its step is odd. It contains $2^{R-o(R)}$ points in the full source shell, so incomplete periods cost exponentially little. The pair estimate bounds the conditional mean cost by
$O((1+\sqrt D)/\sqrt R)$, using the fact that both starts are positive. The word has mass at most a constant times $2^{-t_q}$ on the shell. Sum by Prefix (12). This proves the asserted cost of (3), since the factors are bounded by one and the density on the wrap piece is bounded by a constant times the shell density.

Now average (3) over z and change variables from $x+z$ back to x. Shifting the endpoints of each wrap piece and replacing the shifted log density by $dx/(d x\ln 2)$, where d is the fixed circle length, costs $O(J/2^a)$ in total. The tests are now at x and $\lambda x$ and the counts are at $x-z$ and $\lambda(x-z)$. For independent variables x and w we have the exact summation by parts
$$
             Z_{Q^*(w)}(x)=Z(x)+\sum_q S_q(w)\Delta_q(x).
$$
The ideal and actual counts in this identity use the same clipping. The two expansions have constant term $Z(x)Z'(\lambda x)$, which integrated over both pieces is the independent expectation in (1) up to $O(e^{-cn})$ by Prefix (4).

The two single sums now involve the averaged masks $K_J S_q(x)$ or $K_{\lambda J} S'_r(\lambda x)$. The double sum involves
$$
 \mathcal A_\lambda(S_q\otimes S'_r)(x,\lambda x)
                \Delta_q(x)\Delta'_r(\lambda x),\qquad
 \mathcal A_\lambda V(x,y)=\frac1{2J}\int_{-J}^J V(x-z,y-\lambda z)\,dz.       \tag{4}
$$
Here $P\otimes P'$ denotes $(x,y)\mapsto P(x)P'(y)$. No approximation of the tests by smooth functions was made in passing to (4).

## 3. Binary support and averaging on the line

For an integer deadline v define $E_{q,i}^v(x)$, $i=0,1$, to be the sum over $|j|\le4$ of failure indicators for counted fusion through v from
$$
                       m=\lfloor G_{q+i}x\rfloor,\qquad m+j .
$$
These finite events can be extended to signed starts. On the positive shells in use we have
$$
                  |\Delta_q(x)|\le2(E_{q,0}^v(x)+E_{q,1}^v(x)).                \tag{5}
$$
Indeed $G_{q+1}/G_q=3/2^j$ with $j=1$ or 2. Choose an odd integer w nearest $G_qx/2^{j-1}$. The label at $2^{j-1}w$ equals that at $(3w+1)/2$, and both these integers are within four of the respective test integers. A distinct label at either offset entails failure by every deadline. Use the primed versions of (5) as well.

The event sum has period $2^{t_{q+i}+v}$. At fixed x modulo $2^{t_{q+i}}$, moving by multiples of $2^{t_{q+i}}$ changes m by successive multiples of $3^{q+i}$. Its conditional average through a full period is $O(v^{-1/2})$ by the pair estimate. In particular any nonnegative weight periodic with period $2^{t_q}$ can be retained inside this estimate. With $v=l=\lfloor R/4\rfloor$, the single sums in §2 therefore cost
$$
           \ll R^{-1/2}\sum_q\|K_J S_q\|_1
            +R^{-1/2}\sum_r\|K_{\lambda J} S'_r\|_1+O(2^{-R/2})
           \ll R^{-1/2}                                                       \tag{6}
$$
by Prefix (3). One can enlarge to a full shell in each variable since the integrals now bound absolute errors. All the periods are at most $2^{l+3n}$.

For a product we use deadlines $s=n$ and $v\in\{s,l\}$ in that order. For fixed q,r and choices $i,i'\in\{0,1\}$ put
$$
              A=t_{q+i}+s,\qquad B=t'_{r+i'}+v.
$$
Write $\mathbb E_x$ for normalized integration over $[2^a,2^{a+1}]$. Let W be a nonnegative function of two variables, bounded by an absolute constant, of separate periods $2^{t_q},2^{t'_r}$. Suppose at every fixed x its variation in y on a full y-period is $O(2^{t'_r})$. Use $\langle W\rangle$ for its normalized integral over the two-dimensional torus of these periods. Then
$$
  \mathbb E_x W(x,\lambda x) E_{q,i}^s(x) E_{r,i'}^{\prime v}(\lambda x)
          \ll (sv)^{-1/2}\langle W\rangle+O(e^{-cU}).                          \tag{7}
$$
Indeed the line integrand has period $2^{\nu+B}$. Its incomplete periods cost $O(2^{\nu+B-a})$ since it is bounded. On a full period fix x modulo $2^A$. As x increases by $2^A$, the second coordinate modulo $2^B$ runs through a translated grid of mesh $2^{A-\nu}$ in some order, since $3^M$ is odd. Here $A<4n$ and (2) gives $\nu-A\gg U$, $\nu+B\le R/4+o(R)$. At fixed x the integrand on the second coordinate has variation $O(2^B)$ since the binary test is constant between successive integer crossings of $G'_{r+i'}y$. The normalized grid average therefore differs from the integral by $O(2^{A-\nu})$, by the interval variation bound on every mesh cell. We are left with the full product torus of periods $2^A,2^B$. Apply the conditional bound preceding (6) in the two variables separately. This proves (7) without an independence assumption on long trajectory records.

## 4. Separating frequency ranges

Choose a large fixed constant P as specified below. Put $J_0=J/R^P$, $B_q=K_{J_0}S_q$, $B'_r=K_{J_0}S'_r$. Split the mask of (4) into
$$
     V_{qr}=\mathcal A_\lambda(B_q\otimes B'_r),\qquad
     W_{qr}=\mathcal A_\lambda(S_q\otimes S'_r-B_q\otimes B'_r).
$$
These functions depend on u. Each is bounded by two, and $|V_{qr}|, |W_{qr}|^2$ satisfy the variation hypothesis of (7), since a unit-cell indicator has variation at most a constant times its period and translating and averaging do not increase that bound. On the product torus
$$
             \langle |V_{qr}|\rangle\le\|B_q\|_1\|B'_r\|_1.
$$
Apply (5) and (7) with $v=l$ to bound the total contribution of $V_{qr}$ by
$$
         \ll \frac1{\sqrt{nR}}\sum_{q,r}\|B_q\|_1\|B'_r\|_1
                           +O(e^{-c' U})
         \ll \frac{\log^2 R}{\sqrt{nR}}\ll R^{-1/2}.                          \tag{8}
$$
This uses Prefix (3), with a fixed polynomial factor in n since $n\gg\sqrt R$.

For the remaining part the torus estimate is
$$
        \mathbb E_u\langle |W_{qr}|^2\rangle
                \ll U^{-1} D_q\|S'_r\|_2^2+O(R^{-40}),                        \tag{9}
$$
where $D_q$ is the doubling discrepancy from Prefix. To prove it write $m_J(z)=\sin(2\pi Jz)/(2\pi Jz)$ with value one at zero. On each frequency pair $\xi,\zeta$ the multiplier on $\widehat S_q(\xi)\widehat S'_r(\zeta)$ is
$$
             m_J(\xi+\lambda\zeta)
               \big(1-m_{J_0}(\xi)m_{J_0}(\zeta)\big).
$$
Within each fixed wrap choice e the distinct $\lambda$ are separated by at least $R^{-C_0}$ for a fixed constant $C_0$. Indeed their ratio is a product of powers of two and three with exponents $O(U)$, different from one by unique factorization. Use (11) of Pair window with the rational factor one and (2). Choose $P>100+2C_0$. If $\max(|\xi|,|\zeta|)\le R^{P/2}/J$, the second factor is $O(R^{-P})$ by Taylor expansion. If $|\xi+\lambda\zeta|>R^{20}/J$, the first factor is $O(R^{-20})$. The total squared contribution of these cases is $O(R^{-40})$ by Parseval.

In every remaining pair both frequencies are nonzero, with $1/8\le|\xi/\zeta|\le8$. The cancellation condition requires $\lambda$ to lie within $O(R^{20-P/2})$ of $-\xi/\zeta$, allowing at most one u. For any fixed $\zeta$ the sum of $|\widehat S_q(\xi)|^2$ over this range of $\xi$ is $O(D_q)$ by Prefix (2) on a bounded number of dyadic bands. Sum $|\widehat S'_r(\zeta)|^2$ by Parseval to prove (9). This uses the product torus only. The restriction to the actual line is handled by (7).

## 5. Finishing the comparison

Use (5) and (7) first with $W=1$, $v=l$, then with $W=|W_{qr}|^2$, $v=s$. Applying (9) in the second case gives
$$
 \begin{aligned}
  \mathbb E_{u,x}|\Delta_q(x)\Delta'_r(\lambda x)|
                                   &\ll (nR)^{-1/2},\\
  \mathbb E_{u,x}|W_{qr}(x,\lambda x)|^2 |\Delta_q(x)\Delta'_r(\lambda x)|
                                   &\ll \frac{D_q\|S'_r\|_2^2}{nU}
                                                    +O(R^{-40}).
 \end{aligned}
$$
Cauchy–Schwarz with the absolute product of differences as the weight bounds the contribution of $W_{qr}$ by
$$
        \ll \frac{\sqrt{D_q}\,\|S'_r\|_2}{n^{3/4} R^{1/4}\sqrt U}
                                                  +O(R^{-20}).
$$
By Prefix (1) and $\sum_q w_q^{-1}\ll\sqrt n$,
$$
               \sum_q\sqrt{D_q}\ll n^{1/4},\qquad
               \sum_r\|S'_r\|_2\ll\sqrt n .
$$
The sum of the contributions is $O(R^{-1/4}U^{-1/2})=O(R^{-1/2})$. Together with (6), (8) and the approximation in §2 this proves (1). The use of nonnegative majorants allowed restriction to each wrap piece with its original normalization and bounds the average **absolute** error of the correlations.

The two binary lengths in (7) play different roles. Taking both of order R would invalidate the fine grid at the lower end $U\asymp\sqrt R$. Taking both of order n throughout would lose the stated precision. This proof does not require a Brownian comparison of four trajectories.
