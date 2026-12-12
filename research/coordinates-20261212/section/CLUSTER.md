# The largest translated excesses and their integer offsets

**PROPOSED.** Use the background and remainder estimates in
[TRIT_WINDOWS](TRIT_WINDOWS.md), hence the strict column estimate
(S), and the reflection argument and checks of
[RUNNER_UP](RUNNER_UP.md). The next-largest possible excess of
a short interval comes from **two** nearby residues. The three
possible separations are 4, 6 and 9.

Write $R_n=(3/2)^n$, $P_n(v)=\rho_n(v)/R_n$ and
$C_*=\lim_n P_n(-1)$. Fix $B>0$. For any interval I of at most
$BR_n$ consecutive integers define
$$
            E_n(I)=\sum_{v\in I} P_n(v)-|I|/R_n.
$$
All residue tests below are modulo $3^n$, and all errors are
uniform as n tends to infinity. For $h=7,8,9$, put
$$
         a_h=3^{h-1}/2^h-1,\qquad d_h=4(3/2)^{h-7}.
$$

1. If I contains $-1$ then $E_n(I)=C_*+o(1)$.
2. If I contains both $a_h$ and $a_h-d_h$ for some h in this
   list, then $E_n(I)=15C_*/16+o(1)$.
3. In every other case $-o(1)\le E_n(I)\le 7C_*/8+o(1)$.

Once n is large, distinct displayed configurations cannot
overlap or fit in the same interval. Indeed, after multiplication
by $2^9$ two close representatives of the indicated dyadic
numbers must have exactly their prescribed difference, by
size modulo $3^n$. Their fractional parts distinguish the
different configurations, by reduced denominators.
To attain the second value take any integer representative
of $a_h$ and include the preceding $d_h$ integers. In particular,
in the description of the vague limits in TRIT_WINDOWS the only
possible atom masses strictly above $7C_*/8$ are $C_*$ and
$15C_*/16$, and both occur. For this last deduction test any
fixed bounded rescaled interval with the atom in its interior
and no atom at the endpoints.

## 1. Cutting the whole collection at the same grade

Use (4), (5) and (7) of TRIT_WINDOWS. For fixed K discard the
short pieces, which supply the subtracted background up to $o(1)$,
and retain from the long pieces only grade i and zero count k
with $n-i+k\le K$. The omitted error besides the background
has size at most $O_B(2^{-cK})+o(1)$ in our normalization.

There are boundedly many retained pairs of a word and a target
with a bound depending just on K and B. Indeed for fixed i and k
all decoded starting integers lie in an interval of length
at most $(BR_n+R_i)2^k/R_i$, and they are distinct. For each
zero record a, the number of ones **before** it in reverse order.
Pick one interval $[D,2D)$ with $D=n/2^r$, $r\ge2$ bounded in
terms of K and B, containing none of the recorded $n-a$. This
exists by disjointness and the bound on the total number of zeros.
Put $j=\lfloor n-D\rfloor$. When n is sufficiently large,
$j\le i$ for every word. Cut each word just after its j-th one
in reverse order to obtain the prefix w. Its zeros all have
$a\le n-2D$. Put
$$
                 y_w=F_w(-1).
$$
The distance between the targets of any two such prefixes
is **exactly** the signed difference of their labels,
$$
                        v-v'=y_w-y_{w'}.                          \tag{1}
$$
Indeed $v-y_w$ is divisible by $3^j$ in the trits. In the
coordinate $y+1$ the label is the sum of $3^a2^{-b-1}$ over
the zeros (b counts preceding bits). Therefore
$|y_w+1|\ll_K R_{\lfloor n-2D\rfloor}$ and the denominator
divides $2^{\lfloor n-2D\rfloor+K+1}$. After this common
denominator is cleared the error in (1) is an integer of
size $O_{B,K}(3^n4^{-D})<3^j$, divisible by $3^j$.

All labels consequently have **the same fractional part**.
For each distinct w there is just one retained target v.
Dominate the entire group at w by the unrestricted prefix term
$$
            2^{-k_w}P_{n-j}((v-\beta_w)/A_w),                     \tag{2}
$$
where $k_w$ counts only the zeros in w. This is an upper
bound by positivity, since the last-minimum decomposition
uses disjoint complete words and every retained completion
has that prefix. In particular it is at most $2^{-k_w}C_*$.
There is at most one w with each $k_w$. Indeed at fixed grade
and length the labels have equal slope, so equality modulo
one gives equal intercepts modulo one. The two numerators
$2^{|w|}\beta_w$ then give the same residue modulo $2^{|w|}$.
The unique physical input class making the forward output
integral is obtained by multiplying the negated numerator by
the inverse of $3^j$. That class fixes every bit.

## 2. The three possible offsets

Start at $-1$ and apply the maps of w in physical order with
the chosen bits, without imposing parity on this real label.
On the shifted label $r=y+1$ the maps are $3r/2$ for one
and $(r+1)/2$ for zero. Initial ones preserve zero. If there
is ever a zero let h count the bits from that first zero
to the end, inclusively. The reduced denominator is exactly
$2^h$, since the numerator is odd at the first zero and
remains odd. Hence either every prefix has zero cost (there
is just one such prefix), or all have the same h and
$k_w\ge1$.

In the second case the total coefficient in (2) is at most
$7/8$ unless both $k_w=1$ and $k_w=3$ occur, by summing
$2^{-k}$ for $k\ge1$ with one of these two indices absent.
With cost one the shifted numerator is $3^{h-1}$. For cost
three take the positions of the zeros to be $1,p,q$ among
the last h bits. Equality modulo one requires
$$
  3^{h-1}\equiv3^{h-3}+2^{p-1}3^{h-p-1}+2^{q-1}3^{h-q}
                                                 \pmod {2^h}.
$$
Subtracting $3^{h-3}$ shows $p=4$ by taking the two-adic
order. Subtracting also the term for p gives $q=7$. The
remaining difference is $2^9 3^{h-7}$, whence $7\le h\le9$.
In each of these three cases the entire list of matching
pairs (shifted numerator, cost) is

| h | costs 1 and 2 | costs 3 and 4 |
|---|---:|---:|
| 7 | 729 | 217 |
| 8 | 2187 | 651 |
| 9 | 6561 | 1953 |

There are no others. The list starts with $(1,1)$ and at
current length l replaces $(a,k)$ by $(3a,k)$ and
$(a+2^l,k+1)$, retaining the required residue only at the end.
[Cluster.lean](Cluster.lean) verifies the unbounded congruence
implication and this entire finite calculation by kernel
reduction. Subtracting one after division by $2^h$ gives
precisely $a_h$ and $a_h-d_h$.

## 3. Removing the apparent near misses

We use the uniform inequality
$$
                         D_n\le(7/8) C_*                         \tag{3}
$$
for the second largest entry. Here are the details to
strengthen the initial $0.882 C_*$ estimate of RUNNER_UP.
For $s=1$ its (7) gives $V_{1,b}\le 3C_*/4$. For $s\ge2$
the increment at $j=2$ is $P_{b+2}(1/2)/4=P_{b+2}(2)/16$
by (4) there, because the main predecessor is zero.
This is at most $0.882 C_*/16$. All later increments total
at most $C_*(C_*-C_2)$, where $C_2=88/63$ by (2) there.
Use $3/4+0.882/16+1.465-88/63<7/8$. At depth one the
inequality is immediate.

If the residual in (2) is not central, it costs at most
$7C_*/8$ before the factor $2^{-k_w}$. Centrality is exactly
$v\equiv y_w\bmod3^n$, by the prefix slope, so by (1) it
holds for all retained pairs or none. Since the total
coefficient never exceeds one, this proves the required
upper bound in the noncentral case. In the central case,
a zero-cost prefix requires the residue $-1$. If the costs
one and three both occur then both members of a displayed
pair occur, and the total coefficient is at most
$1/2+1/4+1/8+1/16=15/16$. This proves all upper bounds,
letting n tend to infinity and then K tend to infinity.

The lower bounds follow from the background outside the
one or two specified targets, since any single short piece
sum is $o(R_n)$ before normalization by TRIT_WINDOWS (5).
At $-1$ use $C_n$. For a displayed pair expose exactly h raw
reverse bits, using the four prefixes in the table. The
residual of each is $-1$ to the remaining precision. They
are disjoint at each target and supply a combined
$\sum_{k=1}^4 2^{-k}C_{n-h+k}\to 15C_*/16$.
This proves all three assertions.
