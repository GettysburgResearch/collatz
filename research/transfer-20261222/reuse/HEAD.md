# Choosing the leading and trailing digits of an ordinary launch

**PROPOSED.** Both answers of [LAUNCH](LAUNCH.md) can be realized with any prescribed $h$ bits immediately after the leading one. One may simultaneously specify $b$ trailing bits provided their parity word has multiplier strictly above one at each nonempty prefix. This condition on the trailing bits is a sufficient one. The same alphabet works for the conditional [SWITCH](SWITCH.md) result.

For a depth-$D$ formula on $m$ leaf occurrences the length bound is

$$
      n\le 2^{O(D+1)}(1+h+\log(m+1))+2^{O(h+b+1)}.
$$

Thus for polynomial lengths one may prescribe logarithmically many digits at each end. If it suffices for the top $h$ digits to agree across the assignments, allowing the constructor to choose their common value and trailing bits, **the extra exponential term can be omitted**. That version allows polynomially many identical leading digits. The switch case uses polynomially many copies for prescribed logarithmic lengths. Section 4 gives the polynomial-cost switch construction for polynomially many common digits.

The launch remains a positive integer-affine expression in the original bits with nonnegative coefficients. Prediction at binary length and first descent by binary length both implement the given Boolean function, with the quantitative survival and separation of LAUNCH. The conclusions here are nonuniform. These digit choices concern the raw launch. They do not give access to intermediate answers in a circuit.

## 1. Room for a different prefix

Use a body of clock $k$ and common count $q$ as in LAUNCH. Suppose we have a menu of initial words of length $k_0$, common count $q_0$ and constants $C$, all with every nonempty prefix multiplier greater than one. Follow the chosen word by $r$ odd steps and use the same body and last $p+1$ steps as LAUNCH §4. Start at $p_0=2(k_0+k)+h+40$ and allow increases in $p$. Choose $r$ minimally so that

$$
            n=k_0+r+k+p+1,\qquad
            R=3^{q_0+r+q}/2^n\ge1/2 .
$$

Then $R<3/4$, $r\le2(k_0+k+p+1)$ and $n$ jumps by two or three as $p$ increases by one. Indeed at $r=0$ the ratio is below $1/2$, and each odd step multiplies it by $3/2$. The estimates in LAUNCH for growth, survival and the two endings apply verbatim with $n\le3(k_0+k+p+1)$.

Write $N=2^{n+1}$ and $M=3^{q_0}$. After the body coefficients have been made small, the constant term of the launch divided by $N$ is, modulo one,

$$
           z + uC/M - C/(MN),\qquad
              u\equiv2^{-n-1}\pmod M .                             \tag{1}
$$

The translate $z$ can depend on the entire rest of the program but is the same for every initial word. This is the identity for $-M^{-1}C\bmod N$ obtained by multiplying by $M$. The error term has size at most $2^{k_0}/N$ since $0\le C<M2^{k_0}$. All variable coefficients are independent of the choice on the menu.

## 2. A menu hitting any prescribed head

Put $H=h+6$, $L=8H$. Begin every word with the $b$ parities determined by the required low digits. They force exactly those digits by the triangular lift. Then concatenate $L$ independent choices between the chronological words $1110$ and $1101$, of constants $19,23$ respectively. Both have the required growth at every prefix. Here $k_0=b+4L$ and $q_0\ge3L$. For words differing somewhere, if their last $s$ blocks agree and the preceding one differs, then

$$
                         v_3(C-C')=3s .
$$

Indeed preceding contributions to the differing block bring a multiple of $27$, whereas its difference is $\pm4$ times a power of two. Each common subsequent block multiplies the difference by $27$.

Let $u$ be a uniform unit modulo $M$ and let $A_u(j)$ be the average of $e(juC/M)$ over these $2^L$ words, where $e(t)=\exp(2\pi i t)$. For $j\ne0$, $t=v_3(j)$,

$$
      \mathbb E_u|A_u(j)|^2
          \le 2^{-\max(0,\lceil(3L-1-t)/3\rceil)}.             \tag{2}
$$

Expand into pairs. The average over units vanishes unless $3^{q_0-1}$ divides $j(C-C')$, by subtracting the sum over multiples of three from the complete sum. Surviving pairs therefore agree on at least the stated number of final blocks, and a uniform pair does so with the indicated probability.

Set $w=2^{-H}$. The periodic triangle $g(x)=\max(0,1-\|x\|/w)$ has nonnegative Fourier coefficients $w(\sin(\pi wj)/(\pi wj))^2$ of sum one, using value $w$ at zero. Here $\|x\|$ is distance to the nearest integer. The quantity

$$
                        E_u=\sum_{j\ne0}\widehat g(j)|A_u(j)|
$$

bounds the error of the menu average of **every translate** of $g$ from $w$. At $0<|j|\le w^{-4}$ one has $t\le4H$, so (2) and Cauchy–Schwarz give $\mathbb E_u|A_u(j)|\le2^{-3H}$. The tail of the triangle coefficients is at most $2w^3$, by summing $1/(w j^2)$. Consequently $\mathbb E_u E_u\le3w^3$. At most a fraction $6w^2$ of units have $E_u\ge w/2$.

The order of two modulo $M$ is $P=2\cdot3^{q_0-1}$. This follows by induction from $v_3(4^{3^i}-1)=i+1$ using the binomial expansion. Hence the first $P$ consecutive potential values of $n+1$ beginning at the $p_0$ value would sample every unit once. The actual increasing sequence hits at least $P/3$ of them by the bound on jumps. Therefore some $p\le p_0+P$ has $E_u<w/2$. This choice depends only on the menu and clocks.

At that deadline choose the body coefficients with total variation at most $2^{-h-7}N$ as in LAUNCH §3. In SWITCH multiply the subdivision count by $2^h$. In $X/N$ the desired input range is a dyadic interval of width $2^{-h-2}$, with first two binary places $01$ and then the $h$ specified bits. Pick a translate of the triangle centered at the midpoint after accounting for $z$ in (1). Its menu average is positive, so some menu point lies within $w$ of that midpoint. The perturbation $2^{k_0}/N$ is below $w$, and the entire variation from the original inputs is less than $w$. The half-width is $8w$. Thus all positive unreduced launches have the required digits, and the length bound follows from $P=2^{O(h+b+1)}$.

## 3. Long common heads without prescribing their value

Here take $k_0=9$ and $q_0=7$. There are 18 words with the growth property. For $j=13,14,15$ the maximum clockwise distances from a point to its **second** successor among the sorted residues $2^{-j} C\bmod2187$ are respectively $393,369,346$. These are distinct-point sets. Choose $p$ with $n+1$ in these three classes modulo $1458$, possible within $1458$ extra values. Since $393/2187<3/16$, even after the tiny perturbation in (1), there are at least two choices giving constant terms in $[9N/32,15N/32]$.

Multiply their normalized constant terms by $2^{h+2}$ and work modulo one. Their distance on this circle is at least

$$
                     1/2187-2^{h+2}\,2^9/N>1/4096
$$

by oddness of 2187 and distinctness modulo 2187. In LAUNCH use precision $h+12$ so that the total variable variation after this same scaling is at most $2^{-17}$. For at least one permissible constant the whole variation avoids crossing the next integer. That is exactly the shared-head assertion. This uses $O(k+h+1)$ physical steps including the prefix and ending.

## 4. Exponential precision from a short switch gadget

The same common-head conclusion holds in SWITCH with polynomial cost in $h$ and the length of the original program. Here is an improvement to its coefficient selection that also applies independently.

Let $g\ge1$ be the number of controlled three-cycles. In each gadget aim for coefficient at most $N/H_0$ with $H_0=128g\cdot 2^{h+12}$. Reserve only $l=2+\lceil\log_2 H_0\rceil$ potential A-slots, as in SWITCH with a possible B between each consecutive pair. Consider the $2^{l-1}$ subsets of **even** cardinality. Bucket the sums of their slot coefficients modulo $N$ in $H_0$ equal intervals. Choose two distinct subsets in the same bucket, assigning the larger representative to input one and the smaller to zero. This contributes a nonnegative coefficient at most $N/H_0$. Remove their intersection from both subsets. This does not change the difference modulo $N$, and now their union has even size at least two.

Turn on one B immediately after the first A-slot of this union. On one assignment this first A-slot is on, and on the other it is off. The total parity of the number of enabled A-slots is the same for the two assignments. Thus the products are either $AB,BA$ or $ABA,B$, in some order. In both cases they differ by a three-cycle. Every slot can be set by a constant or a literal. The same fixed correction and conjugation as in SWITCH therefore finish the gadget.

This uses $O(h+1+\log g)$ potential A-slots per controlled cycle, and yields the precision used in §3. The subset search can be exponential. The nonuniform layout and advice have polynomial descriptions.

Run **python3 -B heads.py** to check the 9-step gaps, the pair valuations and the finite moment estimates through seven blocks, and both parities of the new switch gadget. This tests the finite inputs to the argument. It does not search the very large period of the general construction.
