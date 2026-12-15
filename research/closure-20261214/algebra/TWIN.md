# Linear regret even with bounded gaps and an expanding reference

**Proposed elementary theorem with a finite check.** In [REGRET](REGRET.md) a single large gap defeats a policy seeking nearly shortest inverse histories at every depth. Here a different obstruction survives even after banning every gap above 150. It applies on both clocks and persists for unrestricted competitors. We use [twin.py](twin.py) for a finite search reaching the last 201 states. No asymptotic computation is an input.

## 1. Two horizons

Use $T(x)=(3^e x+e)/2$ on positive integers with $e=x\bmod2$, or its next-odd map S. Take words in forward order. Write $q(w)$ for the number of odd departures, $|w|$ for the number of shortcuts and $A_w=3^{q(w)}2^{-|w|}$. On the odd clock a gap g is one odd departure followed by $g-1$ even ones.

For unbounded integers N there are positive odd targets y and absolute constants $c,a>0$, $C<\infty$ with the following properties. On the shortcut clock optimize the number of odd steps at fixed length. On the odd clock minimize the sum of the gaps at fixed number of gaps. Regret is the difference from the corresponding optimum, taken nonnegative.

* At lengths N and $21N$, **every** inverse history of the longer length has regret at least $cN$ at one of these lengths.
* At two odd depths $n\le N$ and $20N\le h\le21N$, with $n\gg N$, the same holds at one of the two depths. At each shorter test use the same inverse history stopped early.
* These statements hold if one restricts both the benchmark and the histories to ternary units throughout, or to gaps at most 150, or both. For shortcuts one may instead ban strings of 150 successive even steps. More strongly, it suffices to compare arbitrary histories to the two particular witnesses below, both of which obey all these restrictions. The short witness w satisfies on **every** contiguous segment u the uniform expansion
$$
                          A_u\ge C^{-1}2^{a |u|}.                   \tag{1}
$$

Thus the obstruction is present even when the short benchmark can be taken from a uniformly expanding language. The targets vary, and the construction places no small-height bound on them. It leaves open the existence of a near-optimal lift across the minima of an actual escaping component in [BUFFER](BUFFER.md).

## 2. A pair of dyadic histories

Write $F_e(z)=(3^e z+e)/2$ on rationals **without** a parity test, and compose in forward order to obtain $F_w$. We construct, for each sufficiently large K, words w,v of a common length $N\asymp K$ with
$$
 \begin{split}
       &w_0=1,\qquad v_0=0,\qquad q(w)-q(v)=K,\\
       &Y=F_w(-2)=F_v(-1),\qquad 2^N Y\text{ an odd integer},\\
       &0<Y+1\ll 2^{-c_0 K} A_w                                    \tag{2}
 \end{split}
$$
for some absolute $c_0>0$. Both words avoid 149 consecutive zeros, and w satisfies (1). The initial letters force the exact denominator because both signed inputs take the branch of the opposite parity. This auxiliary collision of dyadic rational maps will be converted to true positive integer trajectories in §5.

Let z and x be the respective current values from $-2$ and $-1$. Keep two integers k,R with
$$
      x+1=3^k(z+1)+R,\qquad (k,R)_{\rm initial}=(K,3^K).
$$
Choosing e on w, the bit b on v and the new variables are
$$
 \begin{split}
 b&=e\ \text{if R even},\qquad b=1-e\ \text{if R odd},\\
 k'&=k+b-e,\qquad
             2R'=3^bR+(1-b)-3^{k'}(1-e).                          \tag{3}
 \end{split}
$$
This preserves the relation by $2(F_e(z)+1)=3^e(z+1)+1-e$. It gives integral $R'$ whenever $k'\ge0$. Ending at $(0,0)$ gives the desired grade difference and equal values.

While $k\ge4$, maintain
$$
                       1/8\le u=R/3^k\le38/5 .
$$
At each step
$$
       u'=\begin{cases}
             3u/2+(1-b)/(2\cdot3^{k'}),& e=1,\\
             (u-1)/2+(1-b)/(2\cdot3^{k'}),& e=0.
           \end{cases}                                             \tag{4}
$$
Use these rules in the indicated order.

1. After at least 120 consecutive zeros on v, if $5/4\le u\le5$, force $b=1$, choosing e by (3). Call this the override.
2. For odd R take $e=1$ if $u<5$, and zero otherwise.
3. For even R take $e=1$ below $5/4$ and $e=0$ above 2. In the remaining interval $[5/4,2]$ take $e=1$ when $v_2(R)\le v_2(3^k-1)$ and zero otherwise.

The initial bits are $e=1,b=0$. The interval follows from (4), since $e=1$ uses $u\le5$, $e=0$ uses $u\ge5/4$ and the added amount is at most $1/54$. Two successive $e=0$ steps bring u below $5/4$ from anywhere in the interval. Consequently w has no three consecutive zeros during this part. Once 120 zeros have occurred on v, an input u above 5 drops into the override interval in one step. Below $5/4$ it reaches the interval after at most six steps by multiplication by at least $3/2$. Thus v has no more than 126 successive zeros here.

## 3. Termination in linear time

Consider the potential
$$
             \Phi=k+\log_{8/5}\max(1,u/3),\qquad k\le\Phi<k+2 .
$$
An ordinary step of rule 3 cannot increase it. At rule 2 with $e=1$, k drops by one, and $\max(3,u')/\max(3,u)\le1.51$. At rule 2 with $e=0$, k rises by one but the ratio is at most $3/5$. Thus every rule 2 decreases $\Phi$ by at least $1/20$. The elementary constants used here follow by raising to the twentieth power. An override increases it by at most one, by (3)–(4).

Group each override with the 120 immediately preceding steps. These groups are disjoint since an override outputs a one on v. Of the preceding steps at least 40 have $e=1$ by the zero-run bound. Each of these used rule 2 since $b=0$. Therefore a group lowers $\Phi$ by at least one. Treat the groups and all remaining individual rule 2 steps as events. At the resulting boundaries every event decreases $\Phi$ by at least $1/20$ and every other step is nonincreasing. This works on any finite initial stretch, including an unfinished run of zeros.

Between events, rule 3 at any fixed k lasts at most
$$
                         s(k)+12,\qquad s(k)=v_2(3^k-1)
$$
consecutive steps. Indeed under this rule u enters $[5/4,2]$ within twelve steps unless R first becomes odd. Below the interval use successive multiplications by $3/2$, and above it the strict decrease to below half the previous value. A step from just above 2 can jump below $5/4$, after which the increases cannot skip the interval. At a visit to that interval the new R has valuation below $s(k)$. In fact for even R the two updates are
$$
                R'=3R/2,\qquad R'=(R-(3^k-1))/2.
$$
Use the first if the old valuation is at most $s(k)$, and the second otherwise. Once below $s(k)$, either choice lowers the valuation by one until R is odd.

At the start of every such stretch with fixed k the potential is in $[k,k+2)$. At most 41 stretches can start at each k since a separating event loses at least $1/20$. Also $k\le K$ at those boundaries since initially $\Phi=K$. There are at most $20K$ events. Finally $s(k)\le2+v_2(k)$ by factoring the difference of squares repeatedly, so $\sum_{k\le K}s(k)\le3K$. These bounds give total length at most $121\cdot20K+41\cdot15K$ up to the first $k=3$. They also rule out nontermination. A decrease from K to 3 costs at least $K-3$ bits.

At $k=3$ we have $4\le R\le204$ since crossing to this level uses rule 2 with $e=1$ and $u<5$. Finish (3) at $(0,0)$ in at most eleven steps. This is the finite check. Start a backward breadth first search at $(j,t)=(0,0)$. For $e,b\in\{0,1\}$ form
$$
                k=j+e-b,\qquad
                R=(2t-(1-b)+3^j(1-e))/3^b .
$$
Keep only $0\le k\le3$, integral R with $|R|\le16\cdot3^k$, discarding states already reached. Through depth eleven [twin.py](twin.py) reaches all 201 required states and replays each resulting path forward. This finishes the length and zero-run assertions in (2).

## 4. Uniform expansion and the height of the dyadic endpoint

During the controlled portion every zero on w satisfies $u'\le(7/8)u/2$ by (4). Indeed when $b=0$ here we have $k'=k\ge4$, and $u\le38/5$. For a one,
$$
               u'\le(3u/2)\exp(C_1(1-b)3^{-k'}).
$$
The sum of the exponents over the entire controlled portion is bounded absolutely. Only odd R at rule 2 can contribute, hence these are event steps. At any fixed k there are at most 41 event starts with that k by the potential argument. During a group of at most 121 steps the current k differs from the starting value by at most 121. Thus summation over starting k is bounded by an absolute constant times $\sum_{k\ge1}3^{-k}$. The large size of such a constant is harmless here.

For any factor of t controlled steps with r zeros this proves a multiplier lower bound $\gg (8/7)^r$, using the positive lower and upper bounds on u. If $r<t/10$ use the direct bound $3^{9t/10}/2^t$ instead. This gives (1) on all factors by adjusting constants for the final eleven steps.

At $j=\lfloor K/2\rfloor$ the control is still running for large K. We have $0\le x_j+1\le(3/2)^j$ by the recurrence, $k_j\ge K-j$, and
$$
                  z_j+1=3^{-k_j}(x_j+1)-u_j .
$$
In particular $|z_j|\le9$. For any suffix f of w its formula $F_f(z)=A_f(z+V_f)$ has $V_f$ bounded uniformly by (1), since each odd departure adds one third of the reciprocal of its preceding multiplier. Applying this to the suffix starting at j gives
$$
                0<Y+1\ll A_{w[j:]}\ll 2^{-aj} A_w .
$$
The strict positivity follows on the v path from its first zero. This completes (2).

## 5. Why every long competitor loses on the suffix

Take $m=20N$ and choose any positive odd y congruent to Y modulo $3^{m+N+1}$ by inverting the dyadic denominator. The short witness is w and the long witness is $1^m v$, since each initial one fixes $-1$. Both are legal inverse words at y. Their successive signed values are ternary units, since the initial signed integers are units and both forward maps preserve units. Lifting maintains each such value modulo three since at most $m+N$ divisions by three are needed. Inverse words at a positive integer target give genuine positive integer paths by the formulas $y\mapsto2y$ and $y\mapsto(2y-1)/3$ when integral. Both start odd and the target is odd, so the gap descriptions are exact.

At shortcut length $m+N$ consider any history with at least $m-N$ odd departures. At odd depth $h=m+q(v)$ consider any history of shortcut length at most $m+2N$. All others already lose by more than or equal to N against the long witness on the corresponding clock. In either case the total odd count is at most $m+N$, so we may also invert the candidate at the original signed dyadic Y. After the last N bits are inverted we obtain an **integer** s since the powers of two clear the denominator, and trit legality is preserved by the congruence. Moreover
$$
                    |s|\le 2^N(|Y|+1)\le 2\cdot3^N .
$$

The preceding r bits have $r\ge19N$ and at most $2N$ even steps. Inverting them at s gives an actual signed integer trajectory to s. This forces $s=-1$. Indeed zero allows only even predecessors. If s is positive the whole trajectory is positive and each odd step multiplies by at least $3/2$, each even step by $1/2$. If $s\le-2$ the entire trajectory stays at most $-2$. On the magnitude minus one an odd step multiplies by $3/2$ and an even step by at least $1/3$, since an even magnitude 2 would lead to $-1$ permanently. Both cases give
$$
                  |s|\ge (3/2)^{19N}(2/9)^{2N}>2\cdot3^N.
$$

Consequently the candidate's final N bits f satisfy $F_f(-1)=Y$ and begin with a zero, by the exact denominator. Then $Y+1\ge A_f$ by (3)'s underlying recurrence for $x+1$, keeping just the first bit's contribution. By (2),
$$
                  3^{q(f)-q(w)}=A_f/A_w\ll2^{-c_0K}.
$$
This loses a positive fraction of N in odd count at the shorter shortcut test. On the odd clock put $n=q(w)$. To obtain the last n odd departures the candidate must include these N bits and at least $n-q(f)\gg N$ earlier bits. Hence it loses a positive fraction of N in elapsed clock there too. This establishes §1.

The signed calculation is used only on a finite lifted cylinder. It does not supply an infinite positive orbit, and a target allowed to leave these cylinders need not exhibit the obstruction.

