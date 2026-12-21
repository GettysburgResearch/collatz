# A Maxwell law for the number of explanations of a joint observation

**PROPOSED written theorem.** The random affine system is in [Solenoid](SOLENOID.md). The pair inputs are the logarithmic absorption bound [PR 248, Pair (P)][pair] and the occupation argument in [PR 248, Haar §2][haar]. We spell out the extension of the latter to initial slopes. No multi-arm limit theorem is needed. See [the finite enumeration](check_collisions.py).

## 1. Law

On $L=\mathbb R\times\mathbb Z_3$ let $dz$ be Lebesgue times Haar probability on the trits. Start with density $f$, bounded with compact support, and perform $m$ independent fair applications of $F_e(z)=(3^e z+e)/2$. Write $P^m f$ for the resulting density. A word $A$ has Jacobian $2^{-m}$ on $L$, exactly its probability. Thus
$$
          P^m f(z)=\sum_{|A|=m} f(A^{-1}z)1_{z\in A(L)}.
$$
In particular for the uniform box $I=(0,1]\times\mathbb Z_3$ this density is the number of compatible words. All compatible words are equally likely conditional on the observation, and at most one has any specified grade, by the residue and interval argument of Solenoid §2.

For **any fixed** $r\ge2$ and bounded real functions $f_i$ of compact support we obtain
$$
 \boxed{\displaystyle
  m^{-(r-1)/2}\int_L\prod_{i=1}^r P^m f_i(z)\,dz
      \longrightarrow {r\Gamma(r/2)\over\sqrt\pi}
                       \prod_{i=1}^r\int_L f_i(z)\,dz .}             \tag{1}
$$
Consequently if $Y_m$ has density $P^m f$ with $f$ a probability density as above,
$$
       {P^m f(Y_m)\over\sqrt m}
           \ \Longrightarrow\ M,\qquad
       \Pr(M\in dx)=\frac4{\sqrt\pi}x^2 e^{-x^2}\,dx,\quad x>0.     \tag{2}
$$
This is a scaled Maxwell distribution. For instance the mean number of compatible words for the uniform box is asymptotic to $2\sqrt{m/\pi}$. The same limit in (2) holds jointly with any fixed list of input densities in the numerator, with the **same** random variable in all coordinates, by (1) applied to a squared difference. In particular $\|P^m f-P^m g\|_1\to0$ for any two probability densities. For bounded compactly supported ones take the expectation of $(1-P^m g/P^m f)_+$ under $P^m f$, since $M>0$ almost surely. Then use approximation and contraction in $L^1$.

For the box, a typical finite observation still leaves order $\sqrt m$ grades. In contrast the infinite experiment with the actual random tail in place of a uniform box has unique decoding almost surely. The law (2) is under the output density. It would be false as a claim of the same nonzero limiting density value at Lebesgue-typical points.

## 2. Exact identity

In a tuple of words order their grades from smallest to largest, with any fixed rule for ties. Subtract the grades from the largest to obtain
$$
        d_1=D\ge d_2\ge\cdots\ge d_r=0.
$$
Use this order for the labels of the functions temporarily. At an intersection the inputs of the word maps must be
$$
            u_i=3^{d_i} v+c_i,\qquad c_i\in\mathbb Z,\quad c_r=0,
$$
where $v=u_r$. Indeed the numerator difference $C_r-C_i$ must be divisible by three to the grade of word $i$ by the trit condition. Its quotient is $c_i$. The relation of word maps $A_i(3^{d_i}t+c_i)=A_r(t)$ holds identically.

Use the shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod2$, on the binary integers. From a single binary Haar $X$ run the $r$ launches $3^{d_i}X+c_i$ with initial grades $d_i$, increasing each by its own odd count. Write $p_m(\mathbf d,\mathbf c)$ for the probability that at date $m$ **all states and all adjusted grades agree**. This event persists thereafter.

For each fixed order and allowed vector of differences the contribution to the left integral of (1) before normalization is exactly
$$
       \sum_{\mathbf c} p_m(\mathbf d,\mathbf c)
            \int_L f_r(v)\prod_{i<r} f_i(3^{d_i}v+c_i)\,dv .        \tag{3}
$$
In fact the last word occurs with probability $2^{-m}$ and specifies the residue of $X$. All other words are then forced. Conversely a tuple with the affine identities really occurs on this residue. Equality after each whole word gives an integral final state at the corresponding binary launch. Reducing the numerator equation modulo two forces the first parity, then dividing and repeating forces each subsequent one. In the integral the change from output to $v$ costs exactly $2^{-m}$, proving (3).

On the supports $|c_i|\le C(1+3^{d_i})$. The sum of absolute integrals in (3) is bounded by a constant independent of $\mathbf d$: for fixed $v$ there are only boundedly many shifts meeting each real support. On removing the probability weights, the sum of the integrals equals
$$
          \int_S\prod_i \bar f_i(3^{d_i}z)\,dz,\qquad
         \bar f_i(\pi v)=\sum_{a\in\mathbb Z}f_i(v+a),              \tag{4}
$$
using Haar probability on the quotient. It tends to $\prod_i\int f_i$ when all consecutive differences tend to infinity. Indeed the characters of $S$ are indexed by $\mathbb Z[1/3]$, with the character at $a/3^k$ evaluated as
$\exp(2\pi i a(v_{\mathbb R}-[v_3]_{3^k})/3^k)$. They separate points, and any finite frequency lists have no relation $\sum_i3^{d_i}t_i=0$ for large gaps except all $t_i=0$, by the largest nonzero term. Approximate the bounded functions by bounded trigonometric polynomials in $L^1$, using invariance of Haar under $[3]$ and telescoping the product. For the uniform unit box (4) is exactly one for every vector.

## 3. The only probability needed is an extreme-pair probability

Uniformly along sequences with $D/\sqrt m\to x<\infty$ and $|c_i|\le C(1+3^{d_i})$,
$$
        p_m(\mathbf d,\mathbf c)\longrightarrow
               H(x)=2\Phi(-\sqrt2\,x),                            \tag{5}
$$
where $\Phi$ is the standard normal distribution function. For all vectors
$p_m\le 2\exp(-D^2/(2m))$ by the maximal inequality for a simple symmetric walk: the extreme grade difference moves by fresh independent fair signs at unequal departures, and makes at most $m$ moves. The move decision is predictable because each state is affine with odd slope in the unread binary input.

Here are details of (5). Let $\tau$ be the first tie of the two extreme grades. Up to that tie the number of moves by time $t$ is
$$
           \tfrac12(t\wedge\tau)+o_{\Pr}(m)
                    \qquad(0\le t\le m)                          \tag{6}
$$
uniformly. We give the argument below. Extend the move signs by fresh independent signs. Then $\tau\le tm$ has limiting probability $2\Phi(-\sqrt{2/t}\,x)$ for $t>0$, by squeezing the simple-walk hitting probability between clocks $(t/2\pm\epsilon)m$, using reflection and the ordinary central limit theorem. In the lower squeeze if no tie has occurred the full time has been used in (6). At $x=0$ the limit is one.

If $\tau\le (1-\epsilon)m$, every intermediate grade has tied one of the extremes by that date. Indeed it started between them, and differences move by at most one. For each pair, at the first tie the states differ by an ordinary integer. One may initially write one launch as $3^d$ times the other plus an integer $c$ with $\log(1+|c|)=O(1+D)$. At a tie after $j$ steps the slope terms cancel in the difference. The initial shift contributes $3^q c/2^j$ for the count $q$ of that arm, plus the difference of two nonnegative intercepts. With probability tending to one at all $j\le m$ the marginal counts are $j/2+O(m^{2/3})$ and intercepts are at most $m^{10}$, by binomial tails and the uniform square root moment. Thus the log size of every such shift is $O(m^{2/3})$. At the stopping prefix the unread state of either arm is Haar. Apply [Pair (P)][pair] at the first tie with this size bound and $\lfloor\epsilon m\rfloor$ more steps. The failure probability tends to zero. This uses only the observed shift at the stopping time, with the exceptional prefixes charged separately. Take the union over the fixed list of pairs, then send $\epsilon$ to zero. This proves (5) without requiring independence between the pairs.

### Clock justification

This is the line incidence proof of [Haar §2][haar] stopped at the first tie. For clarity take $D=O(\sqrt m)$. At a nonzero grade difference $h$ agreement for $l$ more steps requires equal states modulo $2^l$. Their slopes have ratio $3^h$ in the binary field. Hence the conditional probability is at most $\min(1,2^{2+v_2(|h|)-l})$ by the elementary order of three modulo powers of two. A visit including its departing move costs at most $O(1+v_2(|h|))$ in conditional expectation.

Starting at any prefix up to the tie, expected remaining occupation before time $m$ of any specified slope modulo $2^l$ is
$$
             O((1+l)m2^{-l}+\sqrt m\log(2+m)).
$$
Indeed the allowed $h$ lie in one progression of step the order of three modulo $2^l$, comparable to $2^l$. On any interval of length $R$ within $0<|h|\le D+m$, the sum of the visit weights on it is $O((1+l)R2^{-l}+\log(2+m))$. Count multiples of powers of two on the progression. For powers above the step, their total in excess of the baseline weight is bounded by the count on dyadically thinner progressions plus one per power. Sum this estimate in bands of width $\sqrt{j+1}$ using the simple walk point bound $O(e^{-c u^2/(j+1)}/\sqrt{j+1})$ at displacement $u$ after $j$ moves. Sum over $0\le j\le m$. The expected length bound is applied at each visit before dropping the restriction that the walk has actually made those moves.

At each selected date before $t\wedge\tau$ the next $K$ binary digits of the two states are uniform on an affine line modulo $2^K$ conditional on the prefix. Average these line laws with weight $1/m$ per selected date to get $B$. Two such laws of slopes $a,b$ have inner product multiplied by $4^K$ at most $1+\sum_{l=1}^K2^l1_{a\equiv b\bmod2^l}$ by counting intersections. The preceding occupation bound conditional at the earlier date gives $\limsup_m\mathbb E[4^K\sum_w B(w)^2]\ll(1+K)^2$ at fixed $K$. Permute each coordinate by the parity bijection. The same bound holds for the empirical pair law of actual $K$-letter words since the centered error at each cell has variance $O(K/m)$ by predictability and disjoint future blocks at separations at least $K$.

Among all word pairs the fraction with mismatch frequency outside $1/2\pm\delta$ is at most $2e^{-2\delta^2 K}$. Cauchy–Schwarz thus bounds their limiting expected empirical weight by $O((1+K)e^{-\delta^2 K})$. Averaging the mismatch indicator across each word changes the total divided by $m$ by $O(K/m)$ because selection is a single interval. Let $K$ grow then $\delta$ decrease. A fixed fine grid in $t/m$ and monotonicity prove (6).

## 4. Integration and checks on the conclusion

By (3) and the Gaussian bound, tuples with $D>A\sqrt m$ cost $o_A(1)$ after normalization as $A\to\infty$, since there are $O_r((1+D)^{r-2})$ difference vectors at diameter $D$. Within the cutoff, ties or any gap smaller than $m^{1/4}$ have normalized contribution $o(1)$. For the rest, use (5) uniformly by the subsequence criterion and then (4). Every strict order gives the same limit. The Riemann sum over all $r!$ orders is
$$
    {r!\over(r-2)!}\int_0^\infty x^{r-2}H(x)\,dx
       = r\,\mathbb E|N(0,1/2)|^{r-1}={r\Gamma(r/2)\over\sqrt\pi}.
$$
This proves (1). For moment $j$ under the output distribution take $r=j+1$. The resulting moments match (2) by integration, and its moment generating function is finite near zero, so the method of moments applies.

A useful interpretation for the box is that the conditional entropy of the word given the two observed coordinates is $(1/2+o(1))\log_2 m$. For the upper bound use Jensen and (1) with $r=2$. For the lower bound use that the integer multiplicity is at least one under the output distribution and exceeds $m^{1/2-\epsilon}$ with probability tending to one by (2).

[check_collisions.py](check_collisions.py) evaluates the exact overlap integral by cells and independently by binary pair and triple absorption, including the order factors. All limits here are written arguments. In particular convergence in $L^1$ between initial densities gives no convergence from an initial point conditioned to have a special future parity sequence.

[pair]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/logspace_audit/PAIR.md
[haar]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/HAAR.md
