# Exponential growth at every inverse horizon without an exponentially growing ray

**Proposed theorem conditional on the inputs of [CAP](CAP.md).** This combines the finite signed construction [TWIN](TWIN.md) with a counting argument on the negative integer map. The counting step permits arbitrary negative cycles. It uses no conjecture about which cycles exist.

A shortcut bit e acts in forward order by $F_e(x)=(3^e x+e)/2$. Work in $\mathbb Z_3$. Reading the bits in reverse, an inverse history from z is legal if each division by three is legal. Write $Q_t$ for the number of odd bits among its first t inverse bits. For a word w in forward order write $q_w$ for that count and $A_w=3^{q_w}2^{-|w|}$ for the multiplier. Put $\kappa=\log_3 2$. We can restrict histories to ternary units and impose a cap of 150 on each inverse gap, the number of bits up to and including the next one. Let $P_t(z)$ be the maximum of $Q_t$ among **infinite** histories with both restrictions.

**Theorem.** There is an absolute $\epsilon>0$ such that in every nonempty open subset of the ternary units there is a perfect set of z with both properties
$$
 \begin{aligned}
      P_t(z)&\ge(\kappa+\epsilon)t-O_z(1)
                                      &&\text{for every }t,\\
      \liminf_{t\to\infty}Q_t/t&\le\kappa
                                      &&\text{for every legal infinite history at z}.
 \end{aligned}                                                       \tag{1}
$$
The second line allows unrestricted gaps and nonunits. Thus even an exponential lower bound on the finite maximum multiplier at **all** horizons from **one** root leaves open whether any one history can sustain a positive lower exponential rate. Compactness alone cannot supply such a history. The construction does not have this lower bound at every state reached from the root.

These z cannot be positive integers. At a positive integer y every legal inversion gives positive integer inputs, so $A_w\le y$. The obstruction concerns a trit reformulation, leaving the ordinary positive question open.

## 1. Two uniform supplies

Fix $p=0.6085$. From every unit we use infinite unit histories under the cap with either of the following properties on **each** factor of length l and odd count q
$$
 \begin{array}{ll}
 \text{fast} &q\ge p l-C,\\
 \text{slow} &0.49 l-C\le q\le0.51 l+C.
 \end{array}                                                         \tag{2}
$$
Here C is uniform in the root. For the fast supply use the iid gap law of $\min(G,150)$, with G geometric of success probability $b=0.609$ starting at one. Its mean is at most $1/b$ and its entropy is
$$
             \frac{-b\log b-(1-b)\log(1-b)}{b}
                                  (1-(1-b)^{149})>\log3.
$$
For the slow supply use iid uniform gaps on $\{1,2,3\}$, of mean two and entropy $\log3$. Section 3 of CAP supplies a common finite number of gaps, for each choice, realizable with sufficiently close mean from every unit and ending at a unit. Concatenation proves (2), allowing two partial pieces. The elementary inequalities here and below can be checked with [no_ray.py](no_ray.py).

## 2. A bounded signed endpoint

For each large K take w,v from TWIN, of length $N\asymp K$, with $q_w-q_v=K$ and $Y=F_w(-2)=F_v(-1)$ of exact denominator $2^N$. We need a quantitative form of its height saving.

Write $\lambda=\log_3(8/7)$. The estimate in TWIN §4 gives $\log_3 A_g\ge\lambda (|g|-q_g)-O(1)$ for every factor g of w. Combining with $\log_3 A_g=q_g-\kappa |g|$ yields both bounds
$$
 \log_3 A_g\ge\eta q_g-O(1),\qquad \log_3 A_g\ge\delta |g|-O(1),
 \qquad
 \eta=\frac{\lambda(1-\kappa)}{\kappa+\lambda}>0.059,\quad
 \delta=\frac{\lambda(1-\kappa)}{1+\lambda}>0.039 .                 \tag{3}
$$
Index bits starting at zero. Put $k_j=K+q_{v[:j]}-q_{w[:j]}$, nonnegative by construction. In the recurrence for $x+1$ from $x=-1$, each zero adds $1/2$ after multiplication. Since $A_{v[j:]}=3^{-k_j}A_{w[j:]}$,
$$
           \frac{Y+1}{A_w}
             =\sum_{i:v_i=0}\frac{3^{-k_{i+1}}}{2 A_{w[:i+1]}}
             \ll N\,3^{-\eta K}.
$$
Indeed $k_j+\eta q_{w[:j]}\ge\eta K$. Also $1/A_w\ll 3^{-\eta K}$ since $q_w\ge K$. Hence $(1+|Y|)/A_w\ll N3^{-\eta K}$.

Read a slow inverse history from the trit unit $-1$. Stop after the first whole gap at which the word f in forward order satisfies $-\log_3 A_f\ge\log_3(1+|Y|)$. Its length r is $O(N)$ by (2), and the overshoot is bounded by the gap cap. Contraction on suffixes in (2) bounds the real intercept of $F_f$ by a geometric series. Thus
$$
 \begin{gathered}
   W=w f,\quad V=v f,\quad d=N+r,\quad
   Z=F_W(-2)=F_V(-1),\\
   |Z|=O(1),\qquad Z\equiv -1\bmod 3^{q_f},\qquad
   \log_3 A_W\ge\eta K-O(\log K)\ge0.058K.                         \tag{4}
 \end{gathered}
$$
The congruence follows from the chosen inversion of $-1$. The exact denominator of Z is $2^d$, since further bits preserve an odd dyadic numerator. The initial bit of f is one. The cap holds on W and on $1^M V$ for every positive M, including across the joints by TWIN.

## 3. Every short horizon has a witness

Put $M=d^2$. At a trit target $y\equiv Z\bmod 3^{M+q_V}$ suppose that $1^M V$ inverts to a unit. That word is legal and unit-preserving. Also W inverts to a unit since $M+q_V>q_W$. Both can be extended by (2). At every $1\le t\le M+d$ the maximum at y satisfies
$$
                  P_t(y)-\kappa t\ge c t-O(1)                       \tag{5}
$$
for some absolute $c>0$.

First use $q_f-1$ consecutive inverse ones, possible at y by (4) and $F_1(-1)=-1$, followed by fast supply. This gives
$$
       P_t(y)-\kappa t\ge(1-p)\min(t,q_f)-(\kappa-p)t-O(1).
$$
For $t\le6r$ this suffices by $q_f\ge0.49r-O(1)$ and $0.49(1-p)>6(\kappa-p)$. For $6r\le t\le d$, write $t=r+s$. The last t bits of W give by (3) a gain at least
$$
                \delta s-(\kappa-0.49)r-O(1),
$$
which suffices since $s\ge5r$.

For $t=d+s$ with $0\le s\le M$, compare W followed in reverse reading by fast supply, and the last t bits of $1^M V$. The gain is at least
$$
          0.058K+\max\{-(\kappa-p)s,\ -K+(1-\kappa)s\}-O(1).
$$
The minimum over s is at $K/(1-p)$, giving a positive multiple of K because $(\kappa-p)/(1-p)<0.058$. Since $d\asymp K$ and the second line grows with positive slope thereafter, this proves (5).

## 4. A random extension defeats every consistent choice

We allow a previously fixed outer word U of length u, empty or beginning with one, with all gaps capped. Take K so large that $u=o(d)$ along the construction. Put
$$
    n=u+d,\qquad Z_0=F_U(Z),\qquad
    H=M+q_V+q_U=M+O(n),\qquad L=9M .
$$
The signed target $Z_0$ has exact denominator $2^n$ and $\log(1+|Z_0|)=O(1+u)$. Choose
$$
                   z= Z_0+3^H x,\qquad x\bmod 3^{L-H}
$$
uniformly. All statements about legality to L bits depend only on this class modulo $3^L$.

**Claim.** Except for a fraction exponentially small in M, no single legal history has both
$$
       Q_n>\kappa n+\log_3(1+|Z_0|),\qquad Q_L\ge\kappa L .          \tag{6}
$$

Take a candidate meeting (6). Stop at the inverse bit t of its H-th one, which exists since $\kappa L>H$. Then $n<t<L$. Through t we can invert at $Z_0$ as well, by the congruence. After the first n inversions from $Z_0$ we are at an integer s. Indeed powers of two have cleared the dyadic denominator and the result is integral at three. The direct inversions give $1+|s|\le 2^n(1+|Z_0|)=\exp(o(M))$.

We must have $s\ne-1$. Otherwise the n bits in forward order start with a zero by the exact denominator. Starting at $-1$, this first zero contributes the entire multiplier $3^{Q_n}2^{-n}$ to $Z_0+1$, with all subsequent contributions nonnegative. This contradicts (6).

The remaining $r'=t-n$ bits to reach H ones invert at s along a genuine signed integer history. In the forward direction let $h=H-Q_n=M+O(n)$ be its odd count. We prove the bounds
$$
          t\ge 10M/7-o(M),\qquad
      \#\{\text{possible prefixes through t}\}
                          \le \exp(o(M))\,2^{\,t-10M/7}.            \tag{7}
$$
All error terms are uniform in t. There are at most $2^n=\exp(o(M))$ choices through n bits. For $s=0$ a signed integer history ending there consists solely of zeros, impossible. For $s>0$, a source b of the remaining history satisfies $1\le b\le s\,2^{r'}3^{-h}$, since all its states are positive.

For $s\le-2$ the history stays negative, and no state is $-1$ since it would remain there. Remove all complete final turns around the cycle of s, of total length I and odd count J. Use $I=J=0$ if s is aperiodic. The remaining segment ends at s and has distinct departure magnitudes, since a repeated state would force at least one more complete turn. On every nontrivial negative cycle all magnitudes are at least five by direct iteration at smaller magnitudes. An odd bit multiplies magnitude by at least $(14/5)/2$ and an even bit by $1/2$. Thus $(14/5)^J\le2^I$, which gives $J\le aI$ for $a=7/10$.

On the remaining segment the only difference between the product of the actual factors and $3^{h-J}2^{-(r'-I)}$ is a factor
$$
                       \prod_{\rm odd}(1-1/(3|x|)).
$$
For distinct integer magnitudes among at most L steps this is bounded below by an inverse polynomial in L, by the harmonic sum. Thus the signed source b satisfies
$$
               1\le |b|\le \exp(o(M))\,2^{r'-I}3^{-(h-J)},
                  \qquad J\le \min(h,aI).
$$
This includes the positive case with $I=J=0$. Since $a>\kappa$,
$$
             J-\kappa I\le h(1-\kappa/a).
$$
Consequently the last upper bound on $|b|$ is at most $\exp(o(M))\,2^{r'-h/a}$. The lower bound of one forces the first part of (7). Each signed integer source determines its entire forward history of a given length. Counting sources and the first n bits proves the second part.

For any fixed such prefix, the inverse state at t is the fixed signed integer b plus $2^t x$, uniform modulo $3^{L-H}$. A particular continuation of $L-t$ bits with q ones is legal with probability $3^{-q}$ since its image is one residue class modulo $3^q$. Here $q\le L-t\le L-H$. The sum of probabilities over continuations with $q\ge\kappa L-H$ is at most
$$
              5^{H-\kappa L}(1+5/3)^{L-t}
$$
by weighting each by $5^{q+H-\kappa L}$. Multiply by (7) and sum over t. Because $2<8/3$, the largest upper bound uses $t=10M/7-o(M)$. The probability of (6) is at most
$$
        \exp(o(M))\left[(8/3)^{9-10/7}\,5^{1-9\kappa}\right]^M ,
$$
exponentially small. This proves the claim. The signed simple segment count is essential here since the number of candidate prefixes is unrestricted.

## 5. Nesting the roots

Start in any prescribed unit cylinder. Choose U by inverting a representative unit along finitely many whole unit gaps until its odd count reaches the cylinder depth, writing the bits in forward order. The image $F_U(\mathbb Z_3)$ is the prescribed cylinder.

Use §4. When $1^M V U$ is inverted from z the input is $-1+2^{M+n}x$. It is a unit for two thirds of the choices of x. Choose any of these classes outside the exceptional set of §4, and fix a lift. At the resulting input use fast supply for exactly $L-H$ more gaps. Call that additional forward word D. Replace U by
$$
                          D\,1^M V U .
$$
It starts with one, respects the cap, and its image is the chosen child cylinder of depth L. Every later stage starts with units, so the concatenated inverse path at the limiting target retains the unit and gap requirements. More explicitly the infinite inverse string contains infinitely many ones, and at every finite position the trit value is a unit since some later inverse one determines a unit residue there.

At the successive boundaries of these stages the chosen path itself gains at least a fixed positive fraction of each added length over density $\kappa$. Indeed the added part has length $M+d+|D|$ with $|D|\le (L-H)/p+O(1)$. At every horizon in D, the gain on the part since the previous boundary is at least
$$
         (1-\kappa)M-\kappa d-(\kappa-p)|D|-O(1)
             \ge \left[1-\kappa-8(\kappa-p)/p\right] M-o(M).
$$
The bracket is positive. At earlier horizons of this stage follow the previously fixed U in reverse and apply (5) at its input y. That y satisfies the hypothesis of §3 by the newly chosen word. Thus a common positive $\epsilon$ works for every horizon in (1), with one bounded loss for the initial prescribed cylinder and one for the partial stage.

At every stage, (6) fails for every history. As $n,L\to\infty$ we have $\log_3(1+|Z_0|)=o(n)$, proving the second line of (1). Choose K successively with $u/d\to0$ and large enough to allow at least two distinct good child cylinders at each node. For instance keep two and iterate. The nested binary family gives a perfect set.

The random extension here occupies only a controlled portion of the clock. A path that follows the all-ones stretch can pay for slow progress later. A path that tries to do well at the first signed cut loses that stretch or must use a different negative cycle. The count (7) handles that option as well.

