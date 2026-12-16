# A stopped shortcut clock and its Fourier bands

**PROPOSED, conditional on the pair and joint trit estimates in [Boundary §2](BOUNDARY.md).** This note supplies the one-coordinate estimates for [Critical pair](CRITICALPAIR.md). We stop when the multiplicative part of the shortcut map first loses a prescribed number of bits. This keeps all terminal scales within a factor two. Two different estimates are needed for the prefix events of the stopped count. The first uses coupling under doubling to bound the energy of **each** Fourier band. The second bounds the total absolute error of averaging all the prefix events at the terminal scale.

## 1. The clock

Write $\alpha=\log_2 3$, $d=2-\alpha$. Let $n$ be a large integer and $|L-dn|\le 2$. Use the shortcut map $T(m)=(3^u m+u)/2$ with $u=m\bmod 2$. For real x start at $\lfloor x\rfloor$, and write $p_t$ for the number of odd departures through t shortcuts. Set
$$
 \tau=\inf\{t\ge0:t-\alpha p_t\ge L\},\qquad Q=p_\tau,
 \qquad t_q=\lceil L+\alpha q\rceil,\qquad G_q=3^q 2^{-t_q}.
$$
Set $Q=\infty$ on a path without such a date. At a finite crossing the overshoot is in $[0,1)$ since the step at the crossing has increment one. Thus $\tau=t_Q$ and $2^{-L-1}<G_q\le2^{-L}$.

Use independent fair bits for the ideal shortcut parities. Their law through date t is exactly realized by a uniform integer modulo $2^t$, by the usual parity bijection. The two lifts of any prefix at the next binary digit have opposite next parities by the odd numerator slope of the iterate. We can also work with signed starts when reading only parity and finite fusion events. For each integer q in $[a,b)$, where
$$
                a=\lfloor0.9n\rfloor,\qquad b=\lceil1.1n\rceil,
$$
define the real periodic function
$$
 S_q(x)=\mathbf1_{\{Q(x)\le q\}}-\Pr(Q\le q).
$$
Here and throughout the probabilities for a single clock without an indicated source are for the ideal law. The indicator equals $\mathbf1_{\{\tau\le t_q\}}$, so a period of $S_q$ is $2^{t_q}$. Norms and Fourier coefficients use normalized measure on a period, with frequencies in physical units (multiples of $2^{-t_q}$). Let $K_J$ denote averaging over translates in $[-J,J]$.

Put $w_q=(1+|q-n|/\sqrt n)^2$ and $D_q=\|S_q(2\cdot)-S_q\|_1$. We claim
$$
 \begin{aligned}
  &\sum_q w_q\|S_q\|_2^2\ll\sqrt n,\qquad
      \sum_q w_q D_q\ll1,                                      \tag{1}\\
  &\sup_{v>0}\ \sum_{v\le|\xi|<2v}|\widehat S_q(\xi)|^2
                                                     \ll D_q,  \tag{2}\\
  &\sum_q\|K_J S_q\|_1\ll_C 1+\log(2+B),\qquad
     J=2^L/B,\quad 1/10\le B\le n^C.                            \tag{3}
 \end{aligned}
$$
Every sum over q in (1)–(3) uses $a\le q<b$. Estimate (3) is bounded independently of n for B in a fixed compact subinterval of the displayed range. One may also take B smaller by the same proof.

By concentration for the centered fair walk $p_t-t/2$,
$$
 \Pr(|Q-n|>z)\le C_0\exp[-c_0\min(z^2/n,z)]\qquad(z\ge0).       \tag{4}
$$
Indeed an early crossing at $t_q$ gives
$d(q-n)=2(p_{t_q}-t_q/2)+O(1)$, and the maximum of the centered walk up to $t_{\lceil n\rceil}$ has the Gaussian upper tail by the exponential martingale inequality. For the late tail use $Q>q\Rightarrow p_{t_q}>q$ and a binomial bound at that one time. In particular $Q$ is almost surely finite. The centered variance of an indicator is bounded by its smaller tail probability, giving the first assertion of (1). Also
$$
       \mathbb E(\tau-2Q)=0,\qquad
       \mathbb E(\tau-2Q)^2=\mathbb E\tau\ll n.                  \tag{5}
$$
These follow by stopping the fair sign sum and its square minus time, justified by the exponential tail for $\tau$ beyond a constant multiple of n.

## 2. Doubling

Use a uniform binary Haar integer X, and independently a uniform fractional part in $[0,1)$. Doubling their real coordinate changes the integer part to $2X$ or $2X+1$ with equal probabilities. All expectations concerning the finite indicators can equivalently use a complete binary period.

First compare $Q_L(2X)$ with $Q_L(X)$, displaying the level L as a subscript. The former is $Q_{L-1}(X)$ by the first even step. After first crossing $L-1$ the extra wait to L has bounded moments of every fixed order by the fresh fair bits and the positive drift, since the distance is at most one. Thus the difference K of these two counts has bounded second moment. The sum of the $w_q$ between the two counts is bounded by
$$
       C K\big(1+|Q_L(X)-n|/\sqrt n+|Q_{L-1}(X)-n|/\sqrt n\big)^2.
$$
Its expectation is bounded by Cauchy–Schwarz and (4), which also holds for a fixed bounded change of L.

Now compare $2X,2X+1$. Let $\sigma$ be their first agreement at the same time with the same odd count. This is a finite-prefix event at each deadline. The pair bound gives $\Pr(\sigma>t)\ll(1+t)^{-1/2}$, including the cost of conditioning the lower start to be even. Put $s=\lfloor L\rfloor-1\asymp n$. The two indicators agree for every q outside $E=\{\sigma>s\}$, since a crossing before or at s is impossible.

For each of these two arms put $M_j=p_j-j/2$ and $Z=\max_{j\le t_b}|M_j|$. We need the restricted moment
$$
                          \mathbb E[Z^3\mathbf1_E]\ll n.          \tag{6}
$$
For dyadic $j\ge1$ through $t_b$, conditional on the common binary prefix at date j the next j parities on this arm are fresh fair bits. This follows from the odd slope in the unused quotient, also under the initial even restriction. Replace $\mathbf1_E$ by the larger $\mathbf1_{\{\sigma>\min(j,s)\}}$ on this block. The expected cube of $\max_{u\le j}|M_{j+u}-M_j|$ with that weight is
$O(j^{3/2}/\sqrt{1+\min(j,s)})=O(j)$ by the usual walk maximal bound and the pair estimate. Sum the cube roots over the dyadic blocks by Minkowski, including the bounded initial step, to prove (6).

For the count $Q^*=\min(b,\max(a,Q))$ clipped to $[a,b]$, one has $|Q^*-n|\ll1+Z$. This follows at crossing from the identity in the proof of (4), or from $p_{t_b}>b$ on $Q>b$. The weight of all q on which the two prefix indicators differ is therefore at most
$$
             C\sqrt n\,\mathbf1_E
                    \big(1+(Z_1+Z_2)/\sqrt n\big)^3 .
$$
Its expectation is bounded by (6) and $\Pr(E)\ll n^{-1/2}$. Together the two comparisons give the second assertion of (1).

For every $J>0$, $K_J(S_q(2\cdot))(x)=(K_{2J}S_q)(2x)$. Therefore
$$
 0\le\|K_J S_q\|_2^2-\|K_{2J}S_q\|_2^2\le2D_q.
$$
The upper bound follows by contraction in $L^1$ and boundedness. By Parseval the multiplier for the difference of squared norms at frequency $\xi$ is
$$
                   (\sin t/t)^2\sin^2 t,\qquad t=2\pi J\xi .
$$
It is nonnegative and bounded below by a positive constant on $v\le|\xi|<2v$ for $J=1/(8v)$. This proves (2).

## 3. A fixed-time binary count and its trits

We give the details of (3) since omitting either the clock or the factor $n^{-1/2}$ in the smoothing estimate would lose the claimed scale. Fix $q\in[a,b)$, $t=t_q$ and write
$$
       C_{t,k}(x)=\mathbf1_{\{p_t(x)=k\}},\qquad
       p_{t,k}=2^{-t}\binom tk .
$$
For the main terms $q<k\le0.55t$ put $j=k-q$, $G=3^k2^{-t}$. For a binary word of length t with k ones let $V_i$ be their positions starting at 1 when **read backwards**. With $m=\lfloor x\rfloor$ the endpoint is
$$
   T^t m=Gm+D,\qquad D=\sum_{i=1}^k3^{i-1}2^{-V_i}.             \tag{7}
$$
At fixed count k the word is uniform among these choices. Its conditional half moment satisfies
$$
                     \mathbb E(\sqrt D\mid p_t=k)\ll1 .          \tag{8}
$$
In fact for the number $N_r$ of ones in the first r reverse positions,
$\mathbb E(z^{N_r}\mid p_t=k)\le(1+(k/t)(z-1))^r$ for $z\ge1$ by expanding the product and using $(k)_i/(t)_i\le(k/t)^i$ for falling factorials. Bound $\sqrt D$ by $\sum_{r=1}^t 2^{-r/2}3^{N_{r-1}/2}$. The resulting series is bounded since $1+0.55(\sqrt3-1)<\sqrt2$.

Define a measure on $\mathbb Z/3^k$ by
$$
            \mu(z)=\Pr(p_t=k,\ D\equiv z\bmod3^k).
$$
Dyadic denominators are units here. For $1\le l\le k$, write $\mu^{[l]}$ for averaging over lifts of the classes modulo $3^l$. Then for every $A>0$,
$$
                  \|\mu-\mu^{[l]}\|_{\ell^1}
                           \ll_A n^{-1/2}(1+l)^{-A}.           \tag{9}
$$
To see this, expose a reverse fair bit stream. The first r positions of ones are successive sums of r independent positive geometric letters as in (J) of [Boundary §2](BOUNDARY.md). The reduction of $\mu$ modulo $3^r$ is the law of the corresponding $Y_r$, weighted at $V_r=v$ by $p_{t-v,k-r}$ (zero for impossible parameters). The maximum of this weight is $O((k-r+1)^{-1/2})$ by the binomial bound. Thus (J), at word length r and precision $r-1$, bounds the $\ell^1$ change from precision $r-1$ to r by $O_{A'}((k-r+1)^{-1/2}r^{-A'})$ for $r\ge2$. Lifting both measures uniformly to depth k preserves that norm. Sum for $l<r\le k$, splitting at $k/2$ and taking $A'$ sufficiently large, to get (9).

Each word uses a single class of m modulo $2^t$. The endpoints of this progression differ by $3^k$, and (7) gives their class $D\bmod3^k$. Collapse each unit launch cell to the point $(T^t m)/G$. In the moving average $K_J C_{t,k}$ this replaces the function by
$$
                 \frac{1}{2GJ}\sum_{|z-Gx|\le GJ}3^k\mu(z),      \tag{10}
$$
with $\mu$ extended periodically. The mean absolute cost is
$$
              \ll p_{t,k}\big(J^{-1}+(GJ)^{-1/2}\big).
$$
Indeed a displacement h costs at most $2\min(1,|h|/J)$ for the normalized interval kernel in integral norm. Here $|h|\le1+D/G$, so (8) applies. The displacements repeat on each period, allowing the same bound on the circle. Formula (10) follows by placing one mass for each word at every integer in its endpoint class and using $G=3^k2^{-t}$.

Replace $\mu$ in (10) by $\mu^{[l]}$. Its integral cost over a period is at most (9), by integrating the normalized interval kernel on the endpoint period $3^k$. The remaining sum differs from $p_{t,k}$ by $O(p_{t,k}3^l/(GJ))$ by periodicity and nonnegativity. Here $GJ$ lies between $3^j/(2B)$ and $3^j/B$. Take $l=\lfloor j/2\rfloor$ when $j\ge 4+4\log_3(2+B)$. The resulting $L^1$ discrepancy from $p_{t,k}$ is $O_A(n^{-1/2}(1+j)^{-A})$ there. Taking also the trivial bound $2p_{t,k}$ and interpolating by the geometric mean gives
$$
 \|K_J C_{t,k}-p_{t,k}\|_1
       \ll n^{-1/2}e^{-c(k-t/2)^2/n}
       \begin{cases}
        1,&j<4+4\log_3(2+B),\\
        (1+j)^{-3},&j\ge4+4\log_3(2+B).
       \end{cases}                                             \tag{11}
$$
We used the binomial point bound from Stirling on this central proportion of the count. The first case uses that bound alone.

## 4. From fixed time back to the prefix

The complementary indicator $\mathbf1_{\{Q>q\}}$ is bounded above by $\sum_{k>q}C_{t,k}$. For $k=q+j\le0.55t$ the difference on this count has mean at most $C p_{t,k}e^{-cj}$. Indeed crossing by t while finishing at k requires a reversed suffix of length r with
$$
        r-\alpha N_r\le t-\alpha k-L < 1-\alpha j .
$$
This forces $r\ge j$ and $N_r\ge r/\alpha$. The exponential moment estimate used for (8) and $0.55<1/\alpha$ give a bound $Ce^{-cr}$ conditionally on the count. Sum over r. Counts above $0.55t$ cost exponentially little in total.

Convolution and centering multiply the cost of this replacement by at most two. In (11) and the last error estimate use
$$
           k-t/2=\tfrac d2(q-n)+j+O(1).
$$
For each fixed j the Gaussian times $n^{-1/2}$ sums to a bounded quantity over q. Summing over j now gives (3). The choice of the **complement** was essential to have the factor $3^j$ growing in the terminal width.

We record also an offset estimate used in Critical pair. On $a\le Q\le b$ let $D_\tau$ be the offset (7) at $t=t_Q$. Then
$$
             \mathbb E[\sqrt{D_\tau}\,\mathbf1_{a\le Q\le b}]
                                      \ll1 .                    \tag{12}
$$
Use (8) on the larger events $p_{t_q}=q$, $a\le q\le b$, since $q/t_q<0.55$ for all large n. Their probabilities sum to a bounded quantity by the same Gaussian estimate with $j=0$.
