# Exact binary length with only a constant reserve

**Proposed theorem.** There is an absolute integer r such that, for all sufficiently large n, the number of $2^{n-1}\le x<2^n$ passing
$$
 \begin{split}
 &T^i(x)>x &&(1\le i\le n-r),\\
 &T^i(x)\ne T^j(m) &&(0<m<x,\ 0\le i\le n-r,\ 0\le j\le n)
 \end{split}                                                       \tag{1}
$$
is $\asymp 2^{hn} n^{-3/2}$, where $h=h_2(\log_3 2)$. Only the distinguished arm reserves a constant number of steps. The other can use the full bit length. This is the **same order** as for the first line alone with this fixed r. Sections 4–5 remove the competitor deadline entirely and give uniform bounds at every earlier target date.

Use [Two clocks](TWO_CLOCKS.md) and the sharper [critical record estimate](../logspace_audit/SHARP.md) with its indicated ballot bound. This argument selects large fixed constants without optimizing them. As in [Full clocks](FULL_CLOCKS.md), we use the fixed-logarithm estimate for 2 and 3.

## 1. Preliminaries

Let $t=n-r$, $p=\log_3 2$, $\lambda=1/p$, $\rho=(1-p)/p$, $\Gamma=2^{1-h}$. Logs used for scores are to base two. For each $l\le n$ assign every $0\le x<2^n$ mass
$$
 W_l(x)=2^{l-n}p^{Q_l(x)}(1-p)^{l-Q_l(x)}
        =2^{-n+(1-h)l}\rho^{-S_l(x)/\lambda},
 \qquad S_l=\lambda Q_l-l.
$$
This induces Bernoulli-p parity words of length l. A word is positive if all nonempty prefix scores are strictly positive. We use the following bounds.

* By [SHARP §2](../logspace_audit/SHARP.md#2-ballot-bounds-and-an-additive-budget) the mass of positive words of length l with terminal score in $[a,a+1]$ is $O((1+a)(1+l)^{-3/2})$ for $a\ge0$. A nonnegative initial score b multiplies this upper bound by $1+b$ when the terminal interval includes the initial height.
* If $m\ge n^A$ for a sufficiently large fixed A and $T^i(m)\ge m$ through $l\le n$, the word is positive. Indeed the logarithmic contribution of the additive terms through any such prefix is $O(n/m)$, smaller than the separation of the nonzero logarithms in [Full clocks §1](FULL_CLOCKS.md#1-definitions-and-the-arithmetic-separation). Under any $W_l$, the mass below $n^A$ is at most $O(n^A p^n)$ since $2p>1$.
* For an n-bit start x whose prefix multiplier is above one, a smaller m reaching its endpoint in at most n steps must have greater score, or equal score and larger intercept. A lower multiplier is separated by at least a polynomial fraction of the larger and the additive term is bounded by $(3/2)^n=o(xn^{-B})$ for every fixed B.

In particular the number of n-bit starts surviving through t is at most $O(2^{n-(1-h)t}(1+t)^{-3/2})$, by summing the first bound with the decaying factor $\rho^{a/\lambda}$.

## 2. Nearly synchronous comparisons

By [SHARP §6](../logspace_audit/SHARP.md#6-independent-ternary-endpoint-variant), in the independent parity and ternary-launch model there are absolute $H,c>0$ such that the history at t is preferred globally at its endpoint and has $S_t\le H$ with probability at least $ct^{-3/2}$. This implies prefix positivity. Use the restricted comparison from Two clocks §2 with $K=\lfloor r/3\rfloor$. Retain positivity, the cutoff on $S_t$ and the top-bit-one condition. The discrepancy $O(3^K2^{-r})$ in the probability conditional on a word is paid **only on positive words with bounded terminal score**, of mass $O_H(t^{-3/2})$. Thus the retained ordinary probability under $W_t$ is at least $ct^{-3/2}/3$ when r is a sufficiently large fixed constant.

Remove a start if any strictly better actual history from $0\le m<2^n$ of length $l\le n$ reaches its endpoint. Such a history has $b=Q_l(m)-Q_t(x)>K$. Among better histories choose a least starting m. It cannot drop below m through l, since deleting a prefix reaching a smaller start also removes a negative score and yields a better history from an even smaller source. For fixed $(m,l)$ there are $O_H(1)$ charged starts. The count of x at time t has only $O_H(1)$ possibilities, and the restricted tie rule allows only one x per count at this endpoint. With $d=l-t$ the mass ratio is
$$
 \frac{W_t(x)}{W_l(m)}
        =\Gamma^{-d}\rho^{(S_l(m)-S_t(x))/\lambda}
        =[2(1-p)]^{-d}\rho^b.                                    \tag{2}
$$
The first expression gives a ratio at most one for $d\ge0$. For $d<0$ use the last expression and $b>K\ge0$. The total charge to $m<n^A$ is therefore negligible.

For larger m use the positive word bound of §1. For $d\ge0$ the charge is bounded by
$$
 O_H\left((1+t)^{-3/2}\!
   \sum_{\substack{d,a\ge0\\d+a+1>\lambda K}}
          \Gamma^{-d}(1+a)\rho^{a/\lambda}\right).
$$
Here $a=\lfloor S_l(m)\rfloor$, so $d+a+1>\lambda K$ follows from $S_l(m)>\lambda K-d$. For $d=-e<0$ the same sum uses $a+1>\lambda K+e$, $\Gamma^e$ and the additional factor $(1+e)^{3/2}$ from comparing the two lengths. The resulting series converges since $\Gamma\rho^{1/\lambda}=2(1-p)<1$. Both tails tend to zero as K grows. Thus, uniformly for large fixed r and then sufficiently large n, a mass $\gg t^{-3/2}$ is retained with the winning actual history through n.

By appending the shared suffix, these starts exclude comparisons with $j-i\le r$ in (1). This uses the score comparison in §1 for actual smaller starts. It also proves that for every $u\le t$ the map $x\mapsto T^u(x)$ is injective on the retained set. The count retained so far is at least
$$
                  c_0 2^{n-(1-h)t}t^{-3/2}                           \tag{3}
$$
with $c_0>0$ independent of r.

## 3. The other delays

On a failure choose the least smaller m meeting x in (1), and put $d=j-i>r$, $u=n-d=i+n-j$. Thus $0\le u<t$ and $T^n(m)=T^u(x)$. By minimality, m cannot descend before meeting. After meeting it follows the path of x up to date u, hence it does not descend through n either. For fixed m and u at most one x is charged by injectivity. The $m<n^A$ cases cost at most $O(n^{A+1})$ starts. The others have positive words, and from the common endpoint and $m<x$,
$$
                          S_n(m)\ge S_u(x)-1
$$
for large n, by the $O(n/m)$ logarithmic error bound.

Define $D=1+\min(u,t-u)$ and $L_D=10\log(2D)$. The charge for $S_u(x)\ge L_D$ is
$$
   \ll 2^{hn} n^{-3/2}\!
       \sum_{D\ge1}(1+L_D)\rho^{L_D/\lambda}
   \ll 2^{hn} n^{-3/2},
$$
by the positive terminal estimate applied to m at n and the decay of the counting weights. Each D corresponds to at most two choices of u. For any fixed cutoff $D_0$, the charge for $D\le D_0$ regardless of height is likewise $O(D_0 2^{hn} n^{-3/2})$.

For $D>D_0$ and $S_u(x)<L_D$, count x directly. At height in $[a,a+1)$ at time u, the prefix and the remaining suffix ending by height H cost
$$
             O_H((1+a)^2(1+u)^{-3/2}(1+t-u)^{-3/2})
$$
under $W_t$, by the two ballot estimates. Summing over the height intervals and the possible u, and converting back to counts, this costs
$$
   O_H\left(2^{n-(1-h)t}t^{-3/2}
          \sum_{D>D_0}(1+L_D)^3 D^{-3/2}\right).
$$
First choose $D_0$ so this is at most one quarter of (3). Next choose r sufficiently large to make the charges of order $O((1+D_0)2^{hn}n^{-3/2})$ at most another quarter of (3), using the factor $2^{(1-h)r}$ in (3). This proves the lower bound, and §1 gives the matching upper bound for the fixed r.

## 4. Removing the competitor deadline

In fact the theorem holds with **arbitrary $j\ge0$** in (1). Use the last entrance argument of [Transition §1](TRANSITION.md#remove-the-competitor-deadline-entirely), with the reserve now absorbing all costs at the ballot scale. Write $M_n=2^{hn}(1+n)^{-3/2}$. In §3 we may take any sufficiently large fixed r and keep at least $c_1 2^{(1-h)r} M_n$ starts, with $c_1>0$ independent of r.

First discard x not falling strictly below $x/2$ by date n. These cost $O(M_n)$ uniformly in r. Indeed the correction on these top-octave paths has log $O(n/x)$, so all prefix scores through n are at least $-2$. The same ballot bound with initial height two, summed against $\rho^{a/\lambda}$ over terminal bands $[a,a+1)$ for integers $a\ge-2$, gives this count.

If any remaining x admits a smaller competitor at any clock, advance to the target date t of x. Take w the last value below x on the incoming trajectory before this meeting at $T^t(x)$. Since $T(w)\le2w$, we have $x/2\le w<x$. Its own arrival time j exceeds n by the test already passed. All its positive dates through j have height at least x. Thus w is one of $O(M_n)$ possible starts by the length-n positive-word count, since $w\ge 2^{n-2}$. Let $D(w)$ denote its first strict drop below w. The orbit of x drops below $x/2\le w$ by date n, necessarily after t. Thus
$$
                           1\le D(w)-j\le r .
$$
For each w there are at most r possible arrival dates. Each pair $(w,j)$ determines at most one retained x by the injectivity of $T^t$ on that set. Hence the additional cost is $O(r M_n)$, with absolute implied constant. Increase the fixed r so that the exponential factor $2^{(1-h)r}$ absorbs both costs. This proves the extension on the exact top octave, with the same order of magnitude.

By extending meetings to t, the new conclusion says each retained x is the least positive ancestor of $T^t(x)$ over **all finite depths**. This assertion concerns one target date $t=n-r$ per launch.

## 5. Uniform version for all earlier target dates

There is an absolute integer $r_0$ such that, uniformly for $1\le t\le n-r_0$, the number of n-bit x passing (1) with target date t in place of $n-r$ and **no upper bound on j** is
$$
                     \asymp 2^{n-(1-h)t}(1+t)^{-3/2} .             \tag{4}
$$
Here n must be sufficiently large. This gives the exact order of the count for every weaker merger test combined with the same strict growth requirement, by the upper bound in §1.

To check uniformity, put $r=n-t\ge r_0$. First take t larger than the absolute threshold for the estimate from SHARP in §2. All errors in §1 are uniform for $t\le n$. The discrepancy and the two convergent tails of §2 are bounded by a constant times $(1+t)^{-3/2}$ times a quantity tending to zero as $r_0$ grows, uniformly for $r\ge r_0$. The small-start error $O_H(n^{A+1}p^n)$ is negligible even compared with $(1+n)^{-3/2}$. Thus (3) holds uniformly.

In §3 the ballot estimate on x is relative to the right side of (4) with absolute constants. Choose $D_0$ first as there. All other charges in §§3–4 together cost $O((1+D_0+r)M_n)$, using the same length-n ballot estimate regardless of t. The ratio
$$
              \frac{M_n}{2^{n-(1-h)t}(1+t)^{-3/2}}
                   = 2^{-(1-h)r}\left(\frac{1+t}{1+n}\right)^{3/2}
                   \le 2^{-(1-h)r}
$$
shows that increasing $r_0$ absorbs these charges simultaneously for every $r\ge r_0$. Finally, for bounded t below the absolute threshold, apply the lower bound at that threshold and use monotonicity in t, with the trivial upper bound $2^n$. This proves (4).

## 6. Local version within the octave

There are absolute $\kappa>0$ and $r_1$ such that for $1\le t\le n-r_1$ and **every** interval I of consecutive n-bit integers with $|I|\ge 2^{n-\kappa(n-t)}$, the count in §5 restricted to I is
$$
                      \asymp |I|\,2^{-(1-h)t}(1+t)^{-3/2}.         \tag{5}
$$
All constants are independent of the interval and the two lengths, for sufficiently large n.

First fix the upper s digits, including the leading one, with $1\le s\le\kappa_0 r$, $r=n-t$, for a sufficiently small absolute $\kappa_0>0$. This gives an aligned interval of length $2^{n-s}$. The $W_t$ mass of every parity event through time t is multiplied by exactly $2^{-s}$ when restricted to the interval, since $r\ge s$. This applies to the upper bound, to the initial positive-word and bounded-score restriction, and to the direct ballot charge on x at the end of §3. For the restricted comparison in §2, inside each parity class the discrepancy is now at most $3^K2^{-(r-s)}$, still exponentially small in r for $\kappa_0<1-\lambda/3$. Thus the lower mass before the other charges is $\gg 2^{-s}(1+t)^{-3/2}$ for t above the absolute threshold used in §5.

The discarded tails in §2 cost $O_H(2^{-c r}(1+t)^{-3/2})$ even without restricting the upper digits, for some absolute $c>0$. Indeed in the first convergent series either d or a exceeds $(\lambda K-1)/2$, so one of the two geometric decays gives an exponential tail after absorbing the polynomial factors. In the second series put $a=e+b$. The factors in e then decay as $(\Gamma\rho^{1/\lambda})^e$ up to a polynomial, and $b>\lambda K-1$ supplies the exponential tail. Choose $\kappa_0<c$ and also $\kappa_0<-\log_2 p$ to absorb the small-start error $O_H(n^{A+1}p^n)$. The remaining unrestricted charges of §§3–4 are $O((1+D_0+r)M_n)$ as in §5. Relative to the claimed lower count their cost is $O((1+D_0+r)2^{s-(1-h)r})$, so take $\kappa_0<1-h$ as well. This proves (5) on the aligned intervals by choosing $D_0$ and then $r_1$ large.

Finally take $\kappa=\kappa_0/4$. Any interval of the stated length contains an aligned interval of length greater than $|I|/4$, by using the largest power of two at most $|I|/2$. Its number of fixed digits is at most $\kappa r+2\le\kappa_0 r/2$ for large $r_1$. For bounded t below the absolute threshold apply the aligned lower estimate at that threshold, which still allows these fixed digits for large n. The upper bound also follows directly by counting the lifts of each length-t parity class into I, at most $|I|2^{-t}+1\le2|I|2^{-t}$. This proves (5).
