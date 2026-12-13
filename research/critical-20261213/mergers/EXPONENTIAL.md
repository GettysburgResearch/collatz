# Consecutive powers of three and Mersenne exponents

**Proposed consequences of [LINEAR](LINEAR.md).**
Let $X$ be a sufficiently large positive integer,
$n=\lfloor\log_2 X\rfloor$, and $1\le L\le c n$ for a small
absolute $c>0$. Consider two families indexed by $X\le k<2X$.

1. The powers $3^k,3^{k+1},\ldots,3^{k+L}$.
2. The Mersenne starts $2^j-1$ for $2k-1\le j\le2(k+L)$.
   As in [Weaver 248](https://rstation.ai/problems/collatz/papers/248),
   begin counting shortcuts at the native endpoints
   $Y_i=(9^i-1)/8$, $k\le i\le k+L$. Indeed $2^{2i-1}-1$
   and $2^{2i}-1$ execute their all-odd rises to $3^{2i-1}-1$
   and $3^{2i}-1$, respectively, and then reach $Y_i$ in three
   more shortcuts.

For either family, count the indices where **all** endpoints
after $n$ shortcuts agree, with that normalization in the second
case. In both cases the count $N_X$ satisfies
$$
           X\exp(-C L^2/n)\ll N_X\ll X\exp(-c' L^2/n).             \tag{1}
$$
The constants are absolute. Thus for any $L=o(\log X)$ one gets
$X^{1-o(1)}$ indices. Even for $L=\lfloor c\log_2 X\rfloor$
one gets at least $X^{1/2}$ by decreasing c. The Mersenne paths
remain at or above their own starts until agreement since
$2^{-n}Y_i>2^{2i}$ and the three bridging steps also stay above
the respective starts. Each successful block has constant eventual
reach-one indicator. Its value is undetermined.

There are also at least $X^{1/2}$ indices for which **both**
blocks have this property simultaneously, with separate common
endpoints. The same-index result takes $X^{1-o(1)}$ indices
when $L=o(\log X)$. We do not claim that the two blocks meet
one another.

## Proof of (1)

For powers use $x=3^k$ and arms $3^i x$ for $0\le i\le L$.
The residues of $3^k\bmod2^n$ for even $k$ cover $1\bmod8$
by $v_2(9^u-1)=3+v_2(u)$ for positive $u$, so prescribe three
bits. For Mersenne starts use $x=Y_k$ and
$$
                  Y_{k+i}=9^i x+(9^i-1)/8.
$$
The same valuation identity shows that $k\mapsto Y_k$ permutes
residues modulo $2^n$. Apply LINEAR with $H=4L$, using
[BLOCK](BLOCK.md) for $n$ beyond a sufficiently large multiple
of $H^2$. The full period fits into the index interval.
This proves the lower bounds.

For the upper bounds every residue has bounded multiplicity.
Agreement forces equality of adjusted counts here since the
reference input divided by $2^n$ is exponentially large in $X$
whereas the affine offsets after $n$ steps are bounded by
$(3/2)^n(2^{4L}+1)$. For the first and last arms the adjusted
count gap starts at $L$ or $2L$. Under uniform $x\bmod 2^n$ its
increments have conditional mean zero and magnitude at most one,
since the next parity of each arm is fair. Apply Azuma.

The lower bounds hold **relative to the eligible count** even
after prescribing $k$ in any class modulo $2^r d$, for odd $d\le X^{1/4}$
with $0\le r\le L$. For powers take $r\ge1$ by fixing one
parity if necessary. Use the shorter deadline
$n'=\lfloor\log_2(X/d)\rfloor-1$ and extend after agreement.
On a complete period among these indices the powers give all
extensions of the prescribed $r+2$ low bits, since differences
of exponents are even. For the Mersenne input the corresponding
prefix has length $r$. An odd stride permutes the remaining
bits. One period spans at most $d2^{n'}\le X/2$, so complete
periods contain a fixed fraction of eligible indices. Since
$n'\asymp n$ the claimed estimates follow.

## A binary class forcing both mergers

Start with any $r\ge1$ prescribed low bits of $k$.
For the powers, choose $H_1=4L+r+2$ and
$t_1=\lceil C_0 H_1\rceil$ with $C_0$ from LINEAR.
There exists an extension of the $r+2$ prescribed bits
of $3^k$ giving agreement by $t_1$. This fixes $k$ modulo
$2^{t_1-2}$. Use the resulting low bits of $Y_k$ in LINEAR
again with $H_2=4L+t_1$ and $t_2=\lceil C_0 H_2\rceil$.
We get **one class** of $k\bmod 2^{t_2}$ giving both mergers
by $t_2=O(L+r)$. All lifts work. Taking $r=1$ and $c$ small
enough proves the same-index claims.

## Transfer of the smaller-source count

Here is a further application retaining the odd-step budget in
[paper 248, Theorem 2](https://rstation.ai/problems/collatz/papers/248).
Fix $b=\log_2 3$, $\lambda=b-1$, $0<\beta<\lambda/b$ and
$L=o(\log X)$. Optionally prescribe $k$ modulo $2^r3^h$ where
$r,h=o(\log X)$. Count indices satisfying both mergers as above
for which **one smaller odd source** $z$ has
$$
    \frac{z+1}{2^{2k-1}}\le X^{-\beta}
$$
and reaches $2^{2k-1}-1$ using at most $\lfloor\log_3 X\rfloor$
odd departures, staying at or above $z$ until then. The count
is $X^{S(\beta)+o(1)}$ with
$$
 \begin{aligned}
 F(a)&=((1+a)\log(1+a)-a\log a)/\log 3,\\
 S(\beta)&=\begin{cases}
 1-2\beta,&\beta\le(\lambda-1/3)/b,\\
 F(\lambda-b\beta),&\beta>(\lambda-1/3)/b.
 \end{cases}
 \end{aligned}
$$
The earlier block range in paper 248 is $O(\sqrt{\log X})$.
Here the binary cost of the two mergers remains $o(\log X)$
bits in the larger range.

For clarity, use the **source-only** upper bound from paper 248,
§“Counting the indices at a prescribed source size”. Its proof
drops even the merger requirement and the prescribed residues.
For the lower bound take the single binary class above, of depth
$u=o(\log X)$. Choose constants $0<t<1$, $0<a<\lambda$ with
$t(\lambda-a)/b>\beta$. Put $q=\lfloor t\log_3 X\rfloor$.
The inverse-word count of that section, (4)–(7), supplies at
least $X^{tF(a)+o(1)}$ allowed classes of $k\bmod3^{q-1}$,
inside the prescribed ternary class. More explicitly, after
the first $h+1$ legal odd inverses there, use $q-h-1$ more
with total extra doublings $\lfloor a(q-h-1)\rfloor$.
Equation (6) there and the ternary valuation bijection give
the indicated number of different classes. On each, the
resulting source has ratio at most
$X^{-t(\lambda-a)/b+o(1)}$ by the shifted-height inequality.
Take the minimum along its route to the least Mersenne start,
which is odd and satisfies the same bounds. Each class joined
to our binary class contributes $X^{1-t+o(1)}$ indices because
$2^u3^{q-1}=o(X)$. All their mergers occur by the deadline $n$.
This gives exponent at least $1-t+tF(a)$. For the first range
take $a=1/3$ and let $t$ approach $b\beta/(\lambda-1/3)$
from above when that limit is below one. In the second range
and at the boundary take $t$ tending to one and $a$ tending
to $\lambda-b\beta$ within the strict constraints.
