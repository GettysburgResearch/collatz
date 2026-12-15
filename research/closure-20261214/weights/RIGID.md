# When the minimum date sequence must be an actual trajectory

**PROPOSED written theorem.** On any escaping component let $t_j$ be the binary sequence from the least corrected heights, as in [FLOOR](FLOOR.md). This sequence minimizes separately at each date over an entire common future. Its successive minimizing sets need not a priori contain a single forward path.

The following two properties are **equivalent**.

1. Eventually any two zeros of $t$ are separated by at least two ones.
2. On one ordinary orbit in the component, eventually any two even departures are separated by at least two odd departures.

**Relationship to [SEPARATED](../algebra/SEPARATED.md).** Its finite layer theorem and §3 give property 2 implying property 1 and the exact minimizing sets along the supplied trajectory. Section 5 below is a second proof of that direction. The focus here is the reverse implication, starting just with the bits of the minima and no trajectory assumed to attain them successively.

If either holds, there is a date $J$ and an actual trajectory $y_{j+1}=T y_j$ for $j\ge J$ such that
$$
 \boxed{\qquad t_j=y_j\bmod2,\qquad
         S_j=\begin{cases}
              \{y_j\}&t_j=1,\\
              \{y_j,y_j+1\}&t_j=0 .
             \end{cases}\qquad}                                   \tag{1}
$$
Here $S_j$ is the full set of minimizers, including ties. In particular the ties at even departures are forced. The proof uses ordinary integer arithmetic and the elementary simple-path estimate of [LINEAR](LINEAR.md), without a uniform pressure input. It works at the stated spacing, where the maximum width just after a zero is exactly at the scale of a modulus-four test.

An explicit strictly expanding partial injection for this case is given in §6. Excluding an infinite path in that injection remains **OPEN**. If there is an escape whose minima do not eventually follow any actual path, its minimum sequence necessarily contains infinitely many occurrences of $00$ or $010$.

## 1. Notation

Use $T(2x)=x,\ T(2x+1)=3x+2$. In an escaping component assign dates $d(Tx)=d(x)+1$ and define
$$
 \begin{split}
 P(x)&=x\prod_{i\ge0,\ T^ix\ {\rm odd}}(1+1/(3T^ix)),\\
 P_j&=\min_{d(x)=j}P(x),\qquad S_j=\{x:d(x)=j,\ P(x)=P_j\},\\
 t_j&=\log_3(2P_{j+1}/P_j).
 \end{split}
$$
The product converges by the elementary simple-path packing in [RAYS](RAYS.md), summing reciprocal costs by dyadic octaves. Two sites on one date meet at a common later date, so $P(x)=3^{k(x)}P_{d(x)}$ with $k(x)$ a nonnegative integer. Even predecessors and forward images of minimizers give $t_j\in\{0,1\}$ and
$$
                   k(Tx)=k(x)+(x\bmod2)-t_{d(x)}.                  \tag{2}
$$
At a one, all members of $S_j$ are odd and map bijectively onto the members of $S_{j+1}$ congruent to 2 modulo three. At a zero the even members of $S_j$ are exactly $2S_{j+1}$ and $S_{j+1}$ contains no member congruent to 2 modulo three. Also
$$
                              P(x)>x+1.                           \tag{3}
$$
Indeed $(T x+1)/P(Tx)$ equals $(x+1)/P(x)$ at odd departures and increases strictly at even departures. The limit is one, and an all-odd tail would force a fixed positive integer plus one to be divisible by arbitrarily large powers of two.

## 2. A width estimate under the spacing hypothesis

Suppose the zeros of $t$ on a tail are separated by at least two ones. Define there
$$
             D_j=\sum_{i\ge j:\ t_i=0}P_j/P_i,\qquad
             B_j=P_j-1-D_j .
$$
Immediately after a zero the bound is
$$
             D_j\le (2/3)^2\sum_{n\ge0}(8/9)^n=4,                 \tag{4}
$$
since between successive post-zero dates the height grows by at least $9/8$. At a zero $D_j=1+2D_{j+1}\le9$, and at a one $D_j=2D_{j+1}/3$. In particular
$$
            B_{j+1}=(3^{t_j}B_j+t_j)/2.
$$

For every $x\in S_j$,
$$
                    B_j\le x<P_j-1.                              \tag{5}
$$
Here is a direct proof in this regime. For $i\ge j$ set $u_i=T^{i-j}x$, $k_i=k(u_i)$ and $\epsilon_i=u_i\bmod2$. The difference
$$
        c_i=(u_i+1)3^{-k_i}-(B_i+1)
$$
has recurrence
$$
   \frac{c_{i+1}}{P_{i+1}}-\frac{c_i}{P_i}
     =\frac{1_{\epsilon_i=0}3^{-k_{i+1}}-1_{t_i=0}}{2P_{i+1}}.
                                                                    \tag{6}
$$
Indeed the shifted quantity $u+1$ is simply multiplied by $3/2$ at odd departures and changes to $(u+2)/2$ at even ones. A positive term on the right requires $\epsilon_i=0,t_i=1$, a decrease of the level $k_i$. Match this to a distinct earlier increase at some $l<i$, where $\epsilon_l=1,t_l=0$, possible since $k_j=0$ and all levels are nonnegative. Then $P_{i+1}\ge P_{l+1}$. From immediately after the zero at $l$, even a whole block of two ones and a zero has multiplier $9/8$, and unfinished blocks consist of ones. Thus the earlier negative term pays for the entire positive term. All other terms are nonpositive. Since
$$
          c_i/P_i=(u_i+1)/P(u_i)-1+D_i/P_i\longrightarrow0,
$$
we conclude $c_j\ge0$, proving (5) by (3). For the limit, $P_i\to\infty$ since each bounded set contains only finitely many dates.

It follows that $S_j$ immediately after a zero is a singleton. Indeed its members are $-1\bmod4$ from the next two ones, and lie in a half-open interval of length at most four. At a zero, the difference between any two minimizers is strictly less than nine.

## 3. An obstruction to changing which path minimizes

There must be infinitely many zeros, since all subsequent ones would force any minimizer to follow an all-odd path forever. Write $r_i$ for successive dates immediately after zeros in this tail, $u_i$ for the sole member of $S_{r_i}$ and $L_i=r_{i+1}-r_i-1\ge2$ for the run of ones. Put
$$
          v_i=T^{L_i}u_i=2u_{i+1}+b_i.
$$
Both $v_i$ and $2u_{i+1}$ belong to $S_{r_{i+1}-1}$. The displacement $b_i$ is zero or odd by uniqueness of the even member. We have $|b_i|<9$, $v_i\equiv2\bmod3$ and $u_{i+1}\not\equiv2\bmod3$. Thus $b_i\not\equiv1\bmod3$. The value $-1$ is impossible as well. For $u=u_{i+1}\equiv-1\bmod4$, the image $T(2u-1)=3u-1$ is divisible by four, hence would start at level one and take two even steps through two ones, contradicting (2). The possibilities left are
$$
                         b_i\in\{-7,-3,0,3,5\}.                   \tag{7}
$$

Suppose at a zero just before $r_{i+1}$ there is a companion $2u+d\in S_{r_{i+1}-1}$ with $d=3$ or 5, regardless of its earlier ancestry. Its image $z$ has level one. Since $u\equiv-1\bmod4$ the following identities hold.

| $d$ | $z$ | first two parities at $z$ | $T^2 z$ |
|---|---|---|---|
| $3$ | $3u+5$ | $01$ | $(9u+17)/4=T^2u+3$ |
| $5$ | $3u+8$ | $10$ | $(9u+25)/4=T^2u+5$ |

The two ones of $t$ from $r_{i+1}$ bring this companion back to level zero. Thus $S_{r_{i+1}+2}$ contains both $T^2 u$ and $T^2 u+d$. Opposite parities force a zero, so $L_{i+1}=2$. The unique even member is either $T^2u+d$, giving $b_{i+1}=-d$, or $T^2 u$, giving $b_{i+1}=0$ and a companion of exactly the same displacement at this next zero.

This process cannot keep giving zero displacements forever. The two original paths from $2u$ and $2u+d$ must meet synchronously, whereas at every successive zero their images would differ by $d$. Consequently $d=5$ is impossible by (7). **Every $b_i=3$ is followed by a $-3$ with only zeros in between.** The same argument applies to any positive companion of size three even if it was not the image of $u_i$.

## 4. Discounted sums force all displacements to vanish

Set $\delta_i=u_i-B_{r_i}\in[0,4)$ by (4)–(5). The affine recurrence of $B$ gives
$$
  (3/2)^{L_i}\delta_i=2\delta_{i+1}+b_i,\qquad
  \delta_i=\frac12\sum_{j\ge i}b_j
                   \prod_{a=i}^j 2(2/3)^{L_a}.                  \tag{8}
$$
The products decrease strictly to zero by factors at most $8/9$, justifying iteration. If some $b_i<0$, every unweighted partial sum starting there is nonpositive. Indeed the initial negative is at most $-3$, and every subsequent $+3$ must be followed by $-3$ before another positive can occur. The first partial sum is strictly negative. Summation by parts against the strictly decreasing weights in (8) gives $\delta_i<0$, impossible. Thus no negative is possible and hence no positive either.

We now have an actual path $y$ through all the $u_i$, with parity $t$. At a zero, (8) gives $B_j=y_j$ by the affine recurrence. A different member must lie strictly above $y_j$ by (5), at odd displacement $1,3,5$ or 7. The values 3 and 5 have just been excluded by the companion argument. The value 7 would give $T(2u+7)=3u+11$ divisible by four at level one, impossible. The companion at displacement one really exists. From $2u+1$ the image $3u+2$ stays in the relation $3w+2$ to the ordinary path through all its successive odd states $w$, through arrival at the next even $w=2a$. Then the two images are $3a+1$ and $a$, with $a$ odd. One more step merges them. The companion used one extra odd at the first zero and one fewer at the last step, so the odd totals agree. Hence it has the same corrected height. At a one immediately preceding this pair the only possible image is the actual even member, since it is $2\bmod3$ and its companion $0\bmod3$. Working backwards through the run of ones gives singleton sets throughout. This proves (1) from property 1.

## 5. The converse requires comparison against the whole inverse tree

Assume property 2. Use a tail of the actual orbit $y$ beginning at an even departure preceded by an odd one, and write $\epsilon_j=y_j\bmod2$. There are infinitely many even departures. We claim that up to any finite endpoint date $n$ on the tail, the actual path from every earlier date on the tail has the **largest** number of odd steps among paths of that length to $y_n$.

Induct backwards. An actual odd step automatically extends maximality by one. At an even step at date $j$, put $u=y_{j+1}$. We have $u\equiv1\bmod3$, since $2u$ is the image of an odd predecessor. It suffices to show that $u$ is the unique maximum-grade ancestor at date $j+1$. For $n-j-1<2$ this follows from the actual remaining steps all being odd. Otherwise consider any maximizing ancestor $x$ at this date and its trajectory to $y_n$. Its levels relative to the true path, defined as the actual remaining odd count minus its own remaining odd count, are nonnegative by the inductive hypothesis and start and end at zero.

Use (6) on this finite interval with $P_i$ replaced by $P(y_i)$, $t_i$ by $\epsilon_i$, and $B_i$ by $y_i$. The recurrence holds since the two trajectories meet at the endpoint and the levels satisfy (2). The same matching argument gives $x\ge u$ since the endpoint difference vanishes. By (3) and equality of corrected heights,
$$
      x<P(u)-1=u+\sum_{i\ge j+1:\ \epsilon_i=0}P(u)/P(y_i)
                    \le u+4 .
$$
The identity follows by telescoping the shifted height as in (3), and the bound is (4) along the actual orbit. Both starts are $-1\bmod4$ since the first two departures must be odd by maximality on each remaining suffix. This proves uniqueness. No odd predecessor to $u$ is legal and the even step is optimal, completing the induction.

Every rival in the infinite component at any fixed date meets this actual orbit at a sufficiently late finite endpoint. The maximality just proved gives $P(y_j)=P_j$ on the tail, whence $t_j=\epsilon_j$. Property 1 follows, so §§2–4 apply.

## 6. The remaining integer problem

Take the odd states immediately after the zeros of such a trajectory. This is the increasing language of [MONOMIAL](../algebra/MONOMIAL.md) with a whole run of ones and its following zero grouped into one step. The states belong to
$$
                     \mathcal D=\{u\ge1:u\equiv1\bmod3,\
                                           u\equiv-1\bmod4\}.
$$
For $u\in\mathcal D$ set $L=v_2(u+1)$ and
$$
        G(u)=\frac{3^L (u+1)/2^L-1}{2}.
$$
Keep the edge if $G(u)\in\mathcal D$. This map runs exactly $L$ odd departures then one even departure. It is a partial injection, since $L=v_3(2G(u)+1)$ and $u+1$ is prime to three. Each step has $G(u)>9u/8$. Hence an infinite path is an actual escape. Conversely either property in the theorem yields such a path. By (1) the minimum date growth $A$ of [DISCOUNT](DISCOUNT.md) is at least $\log_2(9/8)/3$ on it, since the odd fraction is at least $2/3$ up to bounded prefix errors and $P(x)\ll x$ uniformly on simple paths. In particular it would also give an infinite ray in every discounted graph at $\lambda^3<9/8$.

The difficult step left is ordinary termination of this partial injection. The condition on the **frequency** of zeros alone would be weaker than their spacing, and a rare cluster of consecutive zeros is not excluded by large exponential growth.

[check_rigid.py](check_rigid.py) checks finite inverse trees, width, the displacement arithmetic and the expanding partial injection.

