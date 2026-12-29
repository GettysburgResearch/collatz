# How many binary classes resist descent?

**Explore · PROPOSED, computer-assisted.** This combines the
[cap-three grid](Three.md) with a separate finite computation in
[thin.cpp](thin.cpp). We use the **prescribed clocks** of the written
grid induction. The Lean reachability statement alone would not
suffice. Neither the analytic distance estimate nor any assumption
on ordinary convergence is used.

## All depths and all intervals

Use legal slots $B_k=U^k D$ in chronological order, $0\le k\le3$.
The multiplier of a path with $a$ multiplications and $b$ divisions
is $Q=3^a/2^b$. Its admissibility through $b$ divisions depends only
on the input modulo $2^b$, since two inputs differing by a multiple
of $2^b$ agree in parity until the last division.

Call a class modulo $2^B$ resistant if **every** such path through
at most $B$ divisions has $Q>999/1000$. Then
$$
    \boxed{\quad \#\{\text{resistant classes}\}
              \ll 2^{159B/485} .\quad}                                      \tag{1}
$$
In particular the exponent is strictly below $1/3$. The set of
2-adic integers which resist indefinitely has upper box dimension
at most $159/485$, by covering with the corresponding balls.
[Signed](../strict/Signed.md) gives an elementary lower bound of
order $B^2$ on the number of resistant classes, even with more
freedom to choose the moves.

**Actual integers.** In any interval of $H\ge2$ consecutive positive
integers, apart from $O(H^{159/485})$ exceptions, some cap-three path
with at most $\lfloor\log_2 H\rfloor$ divisions sends $x$ to a value
at most $(1999/2000)x$. It uses $O(\log H)$ raw operations.

Indeed put $B=\lfloor\log_2 H\rfloor$. Each bad class occurs at most
twice. For a successful class, stop the word when $Q$ first drops
to at most $999/1000$. The final multiplier is a new record low.
A slot with multiplier $s=3^k/2$ adds $(3^k-1)/4\le s/2$.
Thus the total addition is at most $\frac12\sum_{j<b}Q_b/Q_j\le b/2$,
where $Q_j$ denotes the multiplier after $j$ slots.
This proves the claim when $x\ge1000B$. Smaller starts cost only
$O(B)$ exceptions. This last estimate is necessary because a slope
calculation by itself need not decrease a small integer.

## Restarting at a large date

Let $b\ge16$ and let $m$ be an integer with
$$
          2.69\le S=3^m/2^b\le2.75.
$$
Write $S(x+1/2)=z+\theta$, $z$ integral, $0\le\theta<1$.
If $x$ is outside the classes $7\bmod8$ and $27\bmod32$, then
ordinary slots already suffice. Even inputs, $1\bmod4$, $3\bmod16$,
and $11\bmod32$ have multipliers $1/2,3/4,9/16,27/32$ after
$1,2,4,5$ slots respectively.

For either remaining class, the following alternatives hold on every
fixed low $b$-bit input.

1. There is a path of $b$ divisions and $m$ multiplications.
2. There are two paths of $b$ divisions and $m+1$ multiplications
   whose endpoints differ by 1 or 3.

To see this, try the endpoint $y=3^e z+d$ for $e=0,1$. In the
coordinates of Three.md,
$$
         v=d-3^e\theta,\qquad u=\frac{2v}{3^e S}.
$$
Test $d=1,\ldots,3^e+32$ and require $3\nmid y$. The calculation
uses $z\bmod243$, $\lfloor96\theta\rfloor$, and $x\bmod64$.
For each candidate it uses the *closed* bounds on the entire
$\theta$ interval and the entire $S$ interval to enclose both $u,v$.
It requires every intersected cell to retain the residue pair.
The routine "cover" checked $243\cdot96\cdot10=233280$ combinations,
with 232560 singles and 720 additional pairs. A positive offset
is automatic because all accepted cells have positive lower edges.

Fix the paths at one representative. Raising $x$ by $2^b h$ adds
$3^{m+e}h$ to the endpoint, so the paths remain admissible on all
higher lifts with the same gap. The availability of these alternatives
at arbitrarily large dates is what makes a finite estimate reusable.
It does not require any probabilistic independence of successive paths.

## Counting lifts after a restart

Set $H_0=11/4$. At the restart, record a set of actual endpoints in
the form
$$
                      3^e w+d.
$$
Each has multiplier at most $H_0 3^e$. Adding 1 to the unread
quotient of the input adds an odd integer to $w$. We may use
rationals of odd denominator for the common coordinate $w$, with
the usual odd-denominator parity convention. The endpoints themselves
are integers. For a single endpoint take $w=y$, initial set
$\{(0,0)\}$. For a pair take $w=y_{\min}/3$, initial set
$\{(1,0),(1,g)\}$ for $g=1$ or $3$. In each case the odd increment
is $3^m$.

At a new division take $t=1$ if half the current common upper
multiplier is at most $999/1000$, and $t=0$ otherwise. Update the
common upper multiplier by $3^t/2$. The implementation rounds the
halved bound **up** to the next multiple of $10^{-12}$ before the
test and update. A conservative value of $t$ is harmless. For each
bit $v=w\bmod2$ set
$$
 w'=(3^t w-v)/2 .
$$
For every available $(e,d)$ try both $k\le3$ of parity $d+v\bmod2$.
Then $f=e+k-t$. A negative $f$ certifies success on that lift,
since necessarily $t=1,e=k=0$. Discard $f>5$. In the remaining
range the new pair is
$$
      \left(f,\ \frac{3^k(2d+1)-1+2\cdot3^f v}{4}\right),
$$
by substituting in $B_k$. Its multiplier bound persists. For each
bit, the next common coordinate still has odd increment in the
remaining quotient, since the new increment is the old one times
$3^t$. Thus both bit branches have the same number of further lifts,
even if the relationship of this bit to the original input bit
depends on the prefix.

For counting, translating $w'$ by an integer and subtracting the
corresponding $3^f$ multiple from each offset changes no endpoint.
The program chooses the largest such shift keeping all offsets
nonnegative. It removes duplicate pairs and combines equal sets,
**adding** the numbers of bit prefixes. The set of subsequent
branches and their counts depend only on that set and the common
upper multiplier. Empty sets would be inconclusive, so the checker
requires that none occurs.

The combined counts of unresolved lifts, summed over all **three**
possible initial sets, are as follows. Each count bounds the worst
individual case.

| Additional divisions | Unresolved | Distinct sets | Upper bound |
|---:|---:|---:|---:|
| 65 | 13,721,134 | 15,632 | $2^{24}$ |
| 84 | 98,740,395 | 20,352 | $2^{27}$ |

The check uses integer arithmetic. Entries encode $16d+e$.
The transition uses signed 64-bit intermediates with a checked
bound on each encoded result before conversion to int. All
multiplicities use checked unsigned 64-bit additions.

## Iteration

Start with $(b,m)=(16,11)$. Put $\lambda=3^{53}/2^{84}$ and
$\mu=3^{41}/2^{65}$. Use a block of 84 divisions and increment $m$
by 53 if $\lambda S\le2.75$. Otherwise use 65 divisions and
increment $m$ by 41. Both updates stay in the restart interval:
$\lambda>1$, $\mu<1$, and $2.75\mu/\lambda>2.69$.
These comparisons, and $\lambda^5\mu<1$, follow by integer powers.

After $i$ long and $j$ short blocks, $S$ has changed by the factor
$\lambda^i\mu^j$, so $j\le i/5+O(1)$. For each surviving prefix
the next block has the stated bound on lifts. One may select fresh
paths from the original start for each block. Any successful choice
would already contradict resistance. Consequently
$$
        27i+24j \le \frac{159}{485}(84i+65j)+O(1).
$$
The initial 16 bits and the last incomplete block of fewer than
84 bits cost only a constant factor. This proves (1).

## Reproduce

Use the binary table generated by [slots.cpp](slots.cpp) and validated
by [replay.py](replay.py) as in [Three.md](Three.md). From this directory
run the following, substituting the path to the **same** validated file.

~~~sh
c++ -O3 -std=c++17 -Wall -Wextra -pedantic thin.cpp -o /tmp/thin
/tmp/thin /path/to/slots.bin
~~~

This bound concerns access to a smaller value using the extra moves.
An ordinary trajectory has only one available continuation at a given
step. The simultaneous use of several endpoints in this argument is
specific to the relaxed rule.
