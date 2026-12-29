# A sharp six-step transition at the end of an odd run

**Explore · PROPOSED.** The upper theorem has a [Lean proof](lean/Six.lean).
The lower theorem uses the finite offset calculation in [check_six.py](check_six.py)
and the counting arguments of [Kraft](Kraft.md) and
[AllClocks](AllClocks.md).

Take the shortcut $T(x)=x/2$ on even inputs and $(3x+1)/2$ on odd
inputs. One edit permits $T(9x+4)$ in place of $T(x)$ for a single
shortcut. This represents exactly one multiplication at an even
site, also when $x$ is even. On odd inputs it is the edited step
of [Two](Two.md). Say that a meeting occurs by date $b$ if the
edited or ordinary path through at most $b$ halvings reaches a value
$T^L(m)$ for some $0<m<n$, with no restriction on $L$.

Write

$$
             n=2^B u-1,\qquad u\text{ odd},\qquad N=n+1.
$$

Thus the first $B$ ordinary departures are odd and the next is even.

**Upper theorem.** For every $B\ge57$ a meeting occurs by $B+6$
using only one edit, within the initial run. The ordinary competitor
can be chosen as $m=2^e u-1$ with $e<B$, so $m<n/2$. In fact
$e\le\lceil(2B+6)/3\rceil+16$. Both arms need at most $B+6$ steps.

**Lower theorem.** For $180\le B\le (\log_2 X)/100$, consider
$X\le n<2X$ with $3^B u\equiv3\pmod8$, a quarter of the odd $u$.
At least a fraction

$$
             1/6-1/10000-o(1)
$$

of this progression have **no** meeting by $B+5$, even with a single
edit allowed anywhere, including after the run. The error tends to
zero uniformly over this range of $B$. When $B\to\infty$ the bound
improves to $1/6-o(1)$.

Thus six is the least universal additive constant for all sufficiently
long initial odd runs. This is an actual-integer separation with an
unrestricted ordinary comparison clock. It concerns access to smaller
orbits, with no assumption or conclusion about eventual convergence.
In particular a least ordinary counterexample with $B\ge57$ would
have a forward one-violation path to 1. The ordinary deletion step
remains open.

For comparison, through date $B$ itself the survival probability is
$p_B+o(1)$ of [Limit](Limit.md), both for exact $B$ and on the quarter
specified above. Conditioning $u$ on any fixed odd residue modulo 8
only multiplies the sampling errors there by a bounded factor.

## 1. A construction on two cosets

After an edit on step $t$ in the initial run the endpoint at $B$ is
$3^a u-c$, as in [Sharpness](Sharpness.md). Put $B-t=3l+d$ with
$0\le d<3$. Then $c$ runs through $7,10,5$, and
$a=B+2-l-[d=2]$. In particular we can use $c=5$ and
$t=3a-2B-5$ at every exponent

$$
       A=\lceil (2B+6)/3\rceil\le a\le A+15\le B-2.
$$

Two direct ordinary identities suffice. Put $z=3^a u$.

* For $z=32k+21$, $T^5(z-5)=T^5(z-1)=3k+2$.
* For $z=64k+57$, $T^6(z-5)=T^6(3z-1)=9k+8$.

For $u\equiv5,7\pmod8$ the first residue occurs within any eight
successive exponents. For $u\equiv1,3\pmod8$ the second occurs
within any sixteen. Indeed powers of 3 modulo 32 and 64 enumerate
the units equal to 1 or 3 modulo 8, with respective orders 8 and 16.
Now choose $e=a$ or $a+1$ as appropriate. The competitor has
$T^e(2^e u-1)=3^e u-1$, proving the upper theorem.

There is also an **ordinary** reduction for half the odd $u$.
If $3^B u\equiv1\pmod4$, put $w=3^{B-1}u\equiv3\pmod4$.
Then $T^2(3w-1)=T^2(w-1)=(3w-1)/4$, giving a meeting with
$2^{B-1}u-1$ by $B+2$ for $B\ge2$.

## 2. Five-step signed offsets

Assume from now on $B\ge180$ and $3^B u\equiv3\pmod8$. It suffices
to consider meetings at date $B+5$ by extending any earlier meeting
ordinarily. With an edit in the first $B$ slots take $a,c$ as above.
Otherwise take $a=B,c=1$. Let $q$ count multiplications in the last
five steps, including the two extra ones if an edit occurs there.
The terminal value is

$$
                   Y=(3^{a+q}u+C)/32.
$$

Here $C$ depends only on $c$, $3^a u\bmod32$ and the late edit, if
any. For each five-step ordinary word, let $(j,D)$ be its odd count
and offset, so the affine map is $v\mapsto(3^jv+D)/32$. Set
$r=q-j$, and retain only integral

$$
                         h=(C-D)/3^j.
$$

Use the weight $W(x)=x^2$ on integers $x\ge2$, except
$W(2)=9/2$, $W(4)=18$, $W(7)=50$. On negative magnitudes
$S(x)=-T(-x)$, whenever $S(x)\ge2$ we have

$$
              4W(Sx)\ge8^{x\bmod2}W(x).
$$

The changes at 2 and 4 give equality for $3\to4\to2$, and the
remaining cases follow by the calculation in [Sharpness](Sharpness.md)
or direct substitution at 4, 6 and 8.

Here is all the finite data needed, checked by
`python -B check_six.py`. Use $3^a u\equiv3\pmod8$ when $c=1$
and $3^a u\equiv1,3\pmod8$ otherwise. For each lift modulo 32
calculate $C$ at its representative and run over all 32 binary
words. In all cases $C\ge-2219$.

| $c$ | lower bound on $3a-2B$ | upper bound on $W(-h)/8^r$ if $h\le-2$ | if $h=-1$ | if $h\ge0$ |
|---:|---:|---:|---|---|
| 1 | $B$ | 9 | $r\ge0$ | $h\le343$ |
| 5 | 6 | 81 | impossible | impossible |
| 7 | 7 | 288 | impossible | impossible |
| 10 | 8 | 151 | impossible | impossible |

The second column follows from the formula for $a$. For example,
$3a-2B=t+6$ when $c=7$.

## 3. Every smaller predecessor spends extra odd steps

Consider an ordinary path from $m>0$ to $Y$ with $p\le a+q$ odd
steps. A path shorter than five cannot start below $n$.
Indeed $Y>16N$ by the preceding bounds, whereas $T^i(m)\le16m$
for $i\le4$. We now analyze paths of length $H+5$, $H\ge0$.

Set $d=a+q-p\ge0$. Reading off the last five steps shows that the
value at time $H$ is $3^{a+r}u+h$ with $h$ integral as above.
Undo the first $H$ steps also from $h$. Their odd count is
$p-j=a+r-d$, so all divisions are integral by the available factors
of three in the difference. With signed start $M$ this gives

$$
                   m=2^H3^d u+M,\qquad T^H(M)=h.
$$

* If $h\le-2$, then $M\le-2$. Apply the weight inequality along
  the signed path and use the table. It gives
  $$
     2^{H-B}3^d\ge
       \frac{2^{(3a-2B)/2}}{\sqrt{W(-h)/8^r}}
       (3/\sqrt8)^d |M|\ge\tfrac23 |M|.
  $$
  Hence $m\ge |M|(2N/3-1)>n$.
* If $h=-1$, we have $a=B,r\ge0$. Reverse odd steps do not
  increase negative magnitudes, so $-2^{H-(p-j)}\le M\le-1$.
  Thus $m\ge 2^{H-(p-j)}((3/2)^d 2^{B+r}u-1)\ge n$.
* If $h=0$, then $M=0$ and all $H$ steps are even. Hence
  $d=a+r\ge B-5$ and $m\ge3^{B-5}u>n$.
* If $h>0$, then $M>0$ and $2^Hh\ge3^{p-j} M$. Thus
  $$
        2^{H-B}3^d\ge M/\eta_B,\qquad
        \eta_B=343\cdot3^5(2/3)^B<1/10000.
  $$
  Again $m>n$.

Consequently a smaller predecessor requires $p>a+q$. Peel the last
$a+q$ odd steps backwards from $Y$, ending on the last odd inverse
and including intervening even inverses. Apply the calculation just
made to this peeled part with $d=0$. Its new starting value $z$ is odd
and at least $n$. With $E=H-B$ it has the form

$$
             z=2^E N+M,\qquad E\ge0,\qquad
             -\tfrac32\,2^E\le M\le\eta_B 2^E.
$$

Here $M$ is odd since $H\ge a+q-5\ge1$. The previous inequalities
give $E\ge0$ also in the $h=-1$ case, since $H\ge B+r$.
At $E=0$ the only possibility is $M=-1$. At $E=1$ the possibility
$M=-3$ is excluded because the orbit of $-3$ reaches $-1$ in three
steps, with two even departures. This would give
$H=B+r+2\ge B+2$, a contradiction. So $M=-1$ is again the only
possibility.

## 4. Counting all comparison clocks

As in [AllClocks](AllClocks.md), comparison clocks at least
$L=\lfloor0.6\log_2 X\rfloor$ together affect only a relative
$o(1)$ of starts. The same argument applies verbatim with a larger
constant in $Z=O(X^{1.006})$, since there are only five extra
shortcuts and at most one edit. For injectivity, split the
progression further by $u\bmod32$, fixing the remaining parities.
This incurs only a constant factor.

For shorter clocks follow [Kraft §§2–3](Kraft.md). From $z$ continue
backwards to the first crossing below $n$ in blocks
$v\mapsto(2^g v-1)/3$, $g\ge1$. Since $z\ge2^E(n-1/2)$, the
first prefix satisfying

$$
                 E+\sum g_i-(\log_2 3)l\le
                 -(L+1)\log_2(1-1/(2X))=o(1)
$$

exists with $l\le L$ blocks. Its mass is bounded by $4^{-E+o(1)}$
times its product weight using letters $3\cdot4^{-g}$. This is the
cost in ternary probability, because integrality requires a single
class of $N$ modulo $3^l$. The sampling error is still $o(1)$ since
there are $O(2^E)$ signed data per $E$ and
$(57/20)^L 2^B/X=o(1)$.

Charge the entire class $n\equiv2\pmod3$ once, at cost $1/3+o(1)$.
Outside it the remaining costs, up to $o(1)$, are as follows.

* For $E=0,1$ the only $M$ is $-1$. Odd first gaps require
  $N\equiv0\pmod3$ and have already been charged. Even first gaps
  have total letter weight $1/5$, costing $(1+1/4)/5=1/4$.
* For each $E\ge2$ the allowed negative odd $M$ are among
  $3\cdot 2^{E-2}$ consecutive odd integers. One third have
  $M\equiv-1\pmod3$, so odd first gaps are already charged.
  One third have $M\equiv1\pmod3$, so even first gaps are already
  charged. Thus for each triple the total remaining letter weight is
  at most $1/5+4/5+1=2$. This costs at most
  $\sum_{E\ge2} 2^{E-1}4^{-E}=1/4$.
* Positive $M$ contribute at most
  $\sum_{E\ge1}\eta_B2^E4^{-E}=\eta_B$.

The total is at most $5/6+\eta_B+o(1)$, proving the lower theorem.

## 5. Finite ternary obstruction

There is also an explicit analogue of [Mixed](Mixed.md) under the
same $B\ge180$ and $3^B u\equiv3\pmod8$ conditions. If
$3^A\mid n-1$, every smaller meeting at $B+5$ requires **more**
than $a+q+A$ ordinary odd steps.

Indeed if the remaining prefix in §3 has at most $A$ odd inputs,
undo it at $z_*=2^{E+1}+M$ as well as $z$, since the difference is
$2^E(n-1)$. We have $z_*>0$. The new start $m_*$ is positive
and integral. For some $\alpha>0$, the two inverse evaluations are
$m=\alpha N+Q$ and $m_*=2\alpha+Q$. If $M<0$ then $Q\le-1$,
since rational inverse branches preserve $(-\infty,-1]$. Thus
$\alpha\ge1$ and $m=m_*+\alpha(n-1)\ge n$. If $M>0$, then
$Q\le\alpha M/2^E\le\alpha\eta_B$ by the nonpositive offsets of
the inverse branches. Since $z_*>2$, neither 1 nor 2 can reach it
ordinarily. Hence $m_*\ge3$ and again $\alpha>1$. This proves the
obstruction without any averaging.
