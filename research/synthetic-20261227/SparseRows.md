# An elementary power bound for sparse rows

**PROPOSED written result.** This gives a shorter alternative to the
triangle estimates used in the stronger version of [EveryBand](EveryBand.md).
With the same hypotheses, the same fraction of dates and both
parity tests, the number of copies of each fixed word in every band
can be taken to be $\lfloor h_t^{1/10}\rfloor$. We use the stationary
closed-set and cylinder argument of [PR 259, WORDS §§1–2][words]
and the arithmetic inequality of [Moving residues](moving_residues.md).
The step after obtaining a sparse list of changes is elementary.
It uses neither a triangle lemma nor the S-unit equation theorem.

## 1. Finite sparse multiplication lemma

Take a subset $A$ of integer dates. At each $i\in A$ suppose a
nonempty list of at most $M$ distinct nonnegative integer exponents,
in increasing order, with alternating signs, represents the signed
integer
$$
                     B_i=\sum_j \epsilon_{ij} 2^{u_{ij}} .
$$
Either initial sign is allowed. Assume $B_{i'}=3^{i'-i}B_i$ for
all $i<i'$ in $A$. There is no condition at other dates.

At a marked date $t\in A$, suppose the list splits into $K$ consecutive
nonempty groups separated by exponent gaps at least $4T$, where
$T\ge1$ is an integer power of two. Then
$$
                 |A\cap[t,t+T)|\le
                    512 (M/K)^4\,T^{1/2}.                         \tag{1}
$$
In particular, in an interval of length $H$ the number of such
marked dates is $O(M^4 H^{1/2})$ with **no hypothesis on the
seed size**. Start at the first marked date with $K=1$ and
take the next dyadic length. A positive proportion requires
$M\gg H^{1/8}$.

### Propagation of a gap

For $u\in A$ with $T/2\le u-t<T$, the list at $u$ splits into
$K$ corresponding consecutive groups, their sums being the old
group sums multiplied by $3^{u-t}$. Indeed, at each old separator
let $b$ be the lowest exponent of the next group. The sum of all
earlier terms has magnitude at most $2^{b-4T}$ by alternation.
After multiplication it has magnitude strictly below $2^{b-1}$.
The terms of the new list below $b$ have sum of magnitude at most
$2^{b-1}$, also by alternation. The sums agree modulo $2^b$, hence
are equal. Subtract at neighboring separators and use the equality
of total sums at the end. A signed alternation of distinct powers
cannot vanish, so none of the resulting groups is empty.

In each new group its least exponent is the binary valuation of
its sum, unchanged from the corresponding group at $t$. The
magnitude of that sum is at least the least power times $3^{u-t}$
and at most the largest power by alternation. Thus the diameter
in exponents is at least
$$
                 (u-t)\log_2 3>0.79T.                            \tag{2}
$$

### Choosing the next scale

Assume $T\ge512 M/K$. At each such $u$ there is a dyadic
$1\le s\le T/8$ at which the list splits into $K'$ groups with
gaps at least $4s$ and
$$
                      K'\ge1.22\,K(T/s)^{1/8}.                  \tag{3}
$$
Here count **all** gaps between consecutive exponents, including
the separators. In fact each of the $K-1$ separating gaps
is now at least $T$. The largest exponent of a group increases by
at most $(u-t)\log_2 3+1$, since an alternating sum with largest
power $2^j$ has magnitude at least $2^{j-1}$. Its neighbor's
least exponent is unchanged. Let $n(z)$ count just the internal
gaps of size at least $z$.
Within each corresponding new group in (2), the sum of the internal
gaps truncated at $T$ is at least $0.79T$. Hence
$$
          \int_8^T n(z)\,dz \ge 0.79 KT - 8 M .
$$
On a shell $T/2^{j+1}\le z\le T/2^j$, $j\ge0$, choose
$s=T/2^{j+3}$. For $8\le z\le T$ take the lower-index shell
at a boundary. Then $s\ge1$ and $4s\le z$. If (3) fails at
every such $s$, then
$K+n(z)\le K+n(4s)<1.22K(2^{j+3})^{1/8}$.
Integrate this bound, extending the sum of positive upper
estimates for $n(z)$ to all the smaller shells as well. We get
$$
      \int_8^T n(z)\,dz
            \le KT\left(\frac{1.22\cdot 8^{1/8}}{2-2^{1/8}}-1\right)
            <0.74KT,
$$
a contradiction. This proves (3).

### Counting all marked times

Induct on dyadic $T$. If $T<512 M/K$, (1) follows from the
trivial bound $T$. Otherwise use (1) on the first half, with
the original groups. In the second half take the earliest uncovered
marked date $u$, choose its scale $s$ by (3), cover $[u,u+s)$
and continue. These intervals are disjoint, with total length at
most $5T/8$, allowing overhang. On each such interval induction
bounds the count by
$$
             512(M/K')^4s^{1/2}
                \le \frac{512}{1.22^4}(M/K)^4 T^{-1/2}s .
$$
Adding the first half gives (1), since
$2^{-1/2}+(5/8)/1.22^4<0.99$. The two numerical inequalities
used here can also be verified by integer powering.

## 2. Passage to odd dates of a Collatz path

Use the proof in [EveryBand](EveryBand.md#a-second-proof-with-a-slower-growing-count)
through **Obtaining few bit changes**, replacing the required count
by $\lfloor h_i^{1/10}\rfloor$. All that part needs of this count
is comparability under bounded perturbations of the height.
For clarity, if a positive fraction fails outside EveryBand (2),
we obtain a fixed integer $D>0$, constants
$0<a_1<\sigma<\theta<b_1<1$ and a positive proportion of
designated odd dates $i$. At each such date, $DX_i$ has
$O(h_i^{1/10})$ bit changes in $[a_1h_i,b_1h_i]$ and at least
one in $[\sigma h_i,\theta h_i]$ up to bounded rounding.
Here $X_i$ is the odd state and $h_i=\log_2 X_i$.

Use the dense-piece argument there with shortcut length
$T=\lfloor H^{17/20}\rfloor$ at starting height $H$, in place of
$\sqrt H$. Indeed the last partial piece is still $o(N)$ on a
fixed escape, and can be made negligible by repeating laps on
cycles. We get $\gg T$ designated dates with $h_i=H+O(T)$ in
one such piece, along a sequence with $H\to\infty$.

Multiply each $DX_i$ by $2^{s_i}$ where $s_i$ is its shortcut date
in this piece measured from its start. In the signed representation
of $DX_i$ using coefficients
$\operatorname{bit}_{j-1}-\operatorname{bit}_{j}$ at $2^j$
(with bit $-1$ zero and zero padding above), this shifts all
exponents by $s_i$. The nonzero coefficients alternate.
Choose **one common pair** of integer cuts $l,h$, one in the middle
third of $(a_1 H,\sigma H)$ and the other in the middle third of
$(\theta H,b_1 H)$. We can retain a positive proportion of the
designated rows with no shifted exponent within $5T$ of either
cut. Indeed a uniform cut in each range loses in expectation
a fraction
$$
                        O(H^{1/10}T/H)=o(1)
$$
by the change count and the fixed margins. The inner change
survives on each retained row.

Let $B_i$ be the signed sum of the shifted powers between the cuts.
For two retained dates $i<i'$ the shortcut recurrence gives
$$
       2^{s_{i'}} D X_{i'}-3^{i'-i}2^{s_i}D X_i
                            =D\,2^{s_i} C_{s_{i'}-s_i},
$$
where $C$ is the integer affine constant with log size $O(T)$.
At each cut $c\in\{l,h\}$ the difference of the signed sums
strictly below $c$, with the displayed multipliers and the branch
constant subtracted, is divisible by $2^c$. Its magnitude is less
than $2^c$ for large $H$, since the sums before multiplication
are each at most $2^{c-5T}$ in magnitude, $i'-i\le T$ and
$c\gg H$. Thus it is zero. Subtract at the two cuts to get
$B_{i'}=3^{i'-i}B_i$.

The odd indices lie in an interval of length at most $T+1$.
Their retained count is $\gg T$. But the finite lemma with
$M=O(H^{1/10})$ bounds it by
$$
                 O(H^{2/5}T^{1/2})=o(T).
$$
This contradiction proves the promised sparse-window implication.
The union bound through a single moving valuation test in EveryBand,
including the parity tests, now gives the same fraction as there.
The proof actually works for any fixed exponent below $1/9$
by taking the dense-piece exponent between eight times the desired
exponent and one minus that exponent.

[Controls](check_sparse_rows.py) check the inequalities and
the propagation and refinement steps on signed lists. The
subspace estimate for moving residues and the separate stationary
argument remain mathematical dependencies.

[words]: https://github.com/GettysburgResearch/collatz/blob/3612ba2169901399f4942ca62806fb7be74e12f9/research/transfer-20261222/constraints/WORDS.md
