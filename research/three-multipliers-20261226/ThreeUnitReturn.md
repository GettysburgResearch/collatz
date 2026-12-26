# Three units also suffice for first descent

**Proposed strengthening of [ThreeUnits.md](ThreeUnits.md).** One fixed map with $W=T\circ\pi$, $\pi$ an involution of disjoint adjacent odd pairs, and
$$
                          W(x)-T(x)\in\{-3,0,3\}
$$
makes **both** parity at the binary-length deadline and first descent by that deadline P-complete under deterministic logspace many-one reductions. It has the same sparse support, exact even branch, ordinary odd-predecessor counts and uniform $\mathrm{TC}^0$ step and inverse bounds as in that note. Three is optimal among nonzero changes preserving the odd image, since the odd outputs are all $2\bmod3$.

The key addition is a return rule. It forces a fall on all the YES computations without reading a tape backwards during contraction. It uses two trits, two binary digits and an integer obtained from the current magnitude. All symbols here are positive integers unless specified otherwise.

## 1. The return rule with a temporary counter

For the proof consider a trajectory starting at an **even** $y_0$ with $y_0\bmod9\in\{2,8\}$. At date $t$ let $q$ be the number of odd departures so far and set
$$
                             e=3t-5q.
$$
An even step adds 3 to $e$ and halves the argument. An odd step subtracts 2 from $e$. For each $e$ separately we prescribe a permutation of odd integers by disjoint swaps. Apply $T$ after this permutation. For now these permutations may depend on the temporary counter. In §3 it is eliminated.

Call a number of residue 1 mod 3 an A number, and one of residue 2 a B number. The trajectory never visits a multiple of three, since halving preserves nondivisibility and an odd step always goes to B. Of the odd arguments, only $3\bmod4$ give ordinary odd outputs. They are $7\bmod12$ for A and $11\bmod12$ for B. To turn such a step into an even output one can exchange its argument with a neighbor at distance two.

| $e$ | Swaps of the argument $x$ |
|---|---|
| 2 | For every $x\equiv11\bmod12$, exchange $x$ and $x+2$. |
| 5 | For every $x\equiv11\bmod12$, exchange $x$ and $x-2$. |
| 3 | For $x\equiv7\bmod12$, $x\bmod9\in\{1,4\}$, exchange $x$ and $x+2$. Also for $x\equiv11\bmod12$, $x\bmod9=2$, exchange $x$ and $x-2$. |
| All others | No swaps. |

The third row is the only possible conflict. Its two kinds of partners are multiples of three. A common partner would require the second $x$ to exceed the first by 4, giving it residue 5 or 8 mod 9 instead of 2. Thus each row is indeed an involution.

### Invariant

At every date the following statements hold.

1. $e\ge0$.
2. If $e=0$, the argument is even and has residue 2 or 8 mod 9.
3. If $e=1$, the argument is even.
4. If $e=2$, the argument is B.
5. If $e=3$ and the argument is odd, it has residue 1, 4 or 2 mod 9.

For induction, a negative counter could arise only on an odd departure from 0 or 1, which the previous assertions exclude. To enter 2 requires an odd step, giving B. To enter 0 after initialization requires an odd departure at 2. The argument is then B. A B input of residue 5 mod 12 already gives an even number and its ordinary output is 8 mod 9. A B input of residue 11 mod 12 is exchanged for an A input of residue 1 mod 4, giving an even number of residue 2 mod 9.

To enter 3 by halving one must halve an argument at 0, giving residue 1 or 4 mod 9. To enter 3 by an odd step at 5 the only possible **odd outputs** come from A inputs, since the B inputs are made to give even outputs and their partners are multiples of three. Such odd outputs have residue 2 mod 9. Even outputs at 5 can have other residues. Thus the odd-argument qualification of assertion 5 matters. Finally to enter 1 requires an odd step at 3. Every reachable odd argument there produces an even output by the third row, proving assertion 3. This completes the induction.

In particular $q\le3t/5$. For every start and date where these rules apply the homogeneous multiplier is at most
$$
                        3^q2^{-t}\le (3^{3/5}/2)^t.
$$
The construction will use this estimate at a finite date when the bounded additive errors are negligible relative to the launch. The counter is unnecessary away from the few values in the table.

## 2. The YES switch

Use the all-odd computation and field in [ThreeUnits.md](ThreeUnits.md), with $d\ge2$ and $d\eta\ge1$. Partition the powers of two $P$ into $4^m$ for the parity construction unchanged and $2\cdot4^m$ for the following descent construction. Both allow a polynomially padded choice in logspace. Use sufficiently large powers only. Keep $N=8P^d+1$, the launch $x_0=6z_0-1$ and $z_0=2^{N-3}+4v+1$.

At date $a=8(P-1)$, the last encoded gate has been appended and $z_a\equiv1\bmod4$. On NO continue the all-odd computation, appending zeros, through time $8P^d$, and make no exchange at that final boundary. All steps including the last are strictly increasing for these large inputs. On YES use **no exchange** at $x_a$. Then
$$
                   y_0=T(x_a)=9z_a-1
$$
is even and has residue 8 mod 9. This is the starting state of §1. The test for an active computation site in *ThreeUnits* is amended to forbid any continuation on YES after the last gate. This merely checks one already available bit.

We will implement the table at dates $0\le t<128P$ of the return. This is enough time, since $a+1+128P<N$ for large $P$. The machine need not predict the parity at deadline on the descent-mode inputs.

## 3. Eliminating the temporary counter

Let $B=6\cdot 2^{N-3}$. All computation states at date $s$ lie within $O(2^P (3/2)^s)$ of $B(3/2)^s$, by (1) of *ThreeUnits*. The ideal center of a return state after $t$ steps including $q$ odd ones is
$$
                  D_{t,q}=B(3/2)^{a+1}3^q2^{-t}.             \tag{1}
$$
For $1\le t<128P$ and $0\le q\le\lfloor3t/5\rfloor$ with $3t-5q\in\{2,3,5\}$, place that row of the table on the interval of radius $2^{150P}$ about $D_{t,q}$. Include a swap only if both arguments lie in the interval. No interval is needed at $t=0$, when the counter is zero.

These intervals are pairwise disjoint. More generally for $1\le t\le128P$ and $0\le q\le\lfloor3t/5\rfloor$ all centers (1) are distinct by unique factorization. They also differ from every computation center. Equality with date $s$ of that family would require $s=a+1+q=a+1+t$, excluded by $q<t$. After factoring out $B$ all these short-date rational centers have denominators powers of two of exponent $O(P)$, so distinct positions are separated by at least $B2^{-O(P)}$. For the comparison to computation bands it suffices to consider $s\le a+2$, since later centers are already larger by a factor bounded away from one and the relative computation error is $O(2^P/B)$. Hence no interval meets an active computation argument or its neighbor. The date $t=0$ is special because its center equals a computation center, but the actual argument there is even and fixed. All return locations have binary length $N+O(P)$, whereas the computation lengths are between $N$ and $2N$ and the next schedule begins at length approximately $2^d N$. Distinct sufficiently large schedules are disjoint.

To check tracking, the initial error in (1) at release is at most $2^{7P}$ for large $P$. Every return step multiplies accumulated error by at most $3/2$ and adds at most $7/2$. Through $128P$ steps the error is below $2^{100P}$, so any required partner is inside the chosen interval. Induction using §1 proves exact implementation of the table, including the default at unused counters. At $t=128P$ we have
$$
              \frac{D_{t,q}}B
               \le (3/2)^{8P}(3^{3/5}/2)^{128P}
               <2^{-P}.
$$
The last inequality can be checked by raising to the fifth power and comparing integers. Since $2^{100P}=o(B)$ and $x_0>B$, this proves strict descent.

## 4. Complexity and replay

Every new test uses $O(P)$ clock positions, fixed residue conditions and comparisons against (1) by clearing denominators. Enumerate all feasible schedules and $(t,q)$ in parallel. The arithmetic remains uniform $\mathrm{TC}^0$ and only the current integer is read. The new intervals contain at most $O(P^2)2^{150P+2}$ arguments per schedule. Hence the support remains $2^{O(n^{1/d})}$ below $2^n$. The reduction and membership claims now follow as in *ThreeUnits*, using circuit value for both languages.


Run **check_three_return.py** with **check_three_units.py** beside it. All 36 argument classes at each of seven counter cases (including every $e\ge6$ in the last case) pass the involution and induction tests. Two 8,193-bit pilot launches at $P=32$ use 2,457 actual intervals and 6,068 nontrivial computation swaps. The NO launch stays above the start for all 8,193 steps. The YES launch first drops at 907 and is below the start after the full 4,096-step return. These finite pilots include the intervals and both selected computations. They do not enumerate the other input fields.
