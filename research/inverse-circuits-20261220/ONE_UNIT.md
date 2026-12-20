# Computing by changing an odd shortcut by at most one

**PROPOSED.** There is an explicit autonomous function $U$ on positive integers, computable in logspace-uniform $\mathrm{TC}^0$, with
$$
 U(2x)=x,\qquad U(x)=\frac{3x+1}2+e(x)\quad(x\ \text{odd}),\qquad
                    e(x)\in\{-1,0,1\},
$$
for which strict first descent within the binary length of the launch is P-complete under logspace many-one reductions. For any fixed $\epsilon>0$ the rule can be chosen so that on the $m$-bit integers it differs from the ordinary shortcut $T$ at only $2^{O(m^\epsilon)}$ inputs. The same map is used at every step, with no externally supplied clock or auxiliary state.

**What the extra rule does.** It reads three previously stored bits by fixed arithmetic, applies a Rule 110 update and steers a bounded number of rounding choices. Thus this theorem explicitly gives the correction permission to read the current state. [The other construction](SPARSE.md) uses a much larger correction but its simpler version selects it by a single residue test at each length. Neither gives ordinary P-hardness. A small change in value does not entail a simple decision of when to change it.

## 1. An addressable sequence of bits in odd integers

Put $R=3/2$. On a run of odd states write $x=2k-1$. An odd successor $2k'-1$ is within one of the ordinary shortcut exactly if
$$
                  k'\in\{\lfloor Rk\rfloor,\lceil Rk\rceil\}.
$$
The parent is uniquely recovered from $k'$ by $\lfloor(2k'+1)/3\rfloor$. Over $d$ steps the reachable half-states form an interval of integers. Indeed the largest child of one integer and the smallest of the next are consecutive. The endpoints are the repeated floor and ceiling paths. Also
$$
                     |k_{i+d}/R^d-k_i|<1                         \tag{1}
$$
since step errors are at most $1/2$ and the discounted geometric sum through any finite time is less than one.

Take $h=16$. At dates $hj$ called anchors require $k_{hj}$ odd. At $j=0$ use a given odd initial half-state. To write a bit $b_j$ at anchor $j\ge1$ let
$$
 m_j=\lfloor\log_2(R^{hj})\rfloor-4,\qquad D_j=R^{hj}2^{-m_j}\in[16,32).
$$
From the previous odd anchor $u$ let $l$ be its $h$-fold floor descendant. Choose the first integer $w$ from $l$ through $l+128$ satisfying
$$
          w\equiv1\bmod4,\quad
          \lfloor w/D_j\rfloor\equiv b_j\bmod 2,\quad
          \{w/D_j\}\in[1/4,3/4].
$$
The first step has two children one apart. The final reachable interval has width at least $R^{h-1}>128$, since the outer children increase every subsequent width by at least $R$. An interval of length 128 contains a full period of length $2D_j$ beginning at a multiple of that period. The desired subinterval has length $D_j/2\ge8$ and contains a number congruent to one modulo four. Thus the choice always exists. Follow the unique path from $u$ to $w$, determined by the parent formula.

At any date $i\ge hj$, read the stored bit by
$$
               \left\lfloor 2^{m_j} k_i/R^i\right\rfloor\bmod2.  \tag{2}
$$
By (1) the argument differs from $w/D_j$ by less than $1/D_j$. The quarter-unit margin suffices. The original half-state is the unique nearest **odd** integer to $k_i/R^i$, also by (1). This gives simultaneous access to all previous writes. No decoding of a long chain of parents is needed.

## 2. The encoded computation

Use [Neary and Woods, Theorem 1](https://mural.maynoothuniversity.ie/id/eprint/15737/), logspace P-completeness of predicting Rule 110 at a unary date $t\ge1$. Use the $2t+1$ initial bits of the backward cone in left-to-right order as low-to-high bits of an integer $w$. Choose a fixed integer $p\ge3$, and put
$$
 n=512t^p,\quad B=3\cdot2^{n-2},\quad X=B+4w+1,\quad
 L=ht^2,\quad H=B R^L,\quad W=(n+1)2^{3L}.
$$
The launch has exactly $n$ bits. Its half-state $k_0=B/2+2w+1$ is odd, so the low $2t+1$ bits of $(k_0-1)/2$ recover the initial row.

Write the successive shorter rows of lengths $2t-1,2t-3,\ldots,1$ in order, using one anchor per bit. Row $a$ ends at index $a(2t-a)$. Each update uses three adjacent bits $b,c,d$ of the preceding row and writes $(c\lor d)\land\neg(b\land c\land d)$. Read the first row from the recovered $k_0$ and all subsequent stored values by (2). At each microstep within the current group of $h$ steps recompute the same three bits. Recover the previous anchor using at most $h-1$ parent operations. Recompute the chosen next anchor and take its ancestor by the remaining number of steps to identify the required next value. All these operations use the current integer and the date $i$ alone. The last write is exactly the required prediction.

## 3. Steering after the last write

Two elementary policies on odd $x=2k-1$ will suffice. For a rise take the ordinary result if odd and one more otherwise. A contraction policy is given below with $y=T(x)=3k-1$. Even inputs always halve.

* For $k\not\equiv3\bmod4$, send $x$ to the unique number among $y-1,y,y+1$ that is 2 modulo four. The next odd state, two steps later, is $3x/4+O(1)$.
* For $k\equiv7\bmod8$, take $y$ unchanged. It is 4 modulo eight. The next odd state is $3x/8+1/8$ after three steps.
* For $k=8u+3$, choose the next odd half-state among $12u+4,12u+5$. Both use a unit correction in magnitude. The first case then applies, giving half-state $9u+3$ or $9u+4$, respectively, after two more steps. Choose the first unless $9u+3\equiv3\bmod4$, so the first case applies once more. The three odd inputs use gaps $1,2,2$ and the result after five steps is $27x/32+O(1)$.

In each block the total additive error has magnitude below four, by direct substitution. The last state is at most $6x/7$ for $x\ge 512$. Any intermediate odd state is at most $1.5x+4$. In the third block the intermediate odd states are larger than the starting state for $x\ge512$.

At date $L$ the half-state is 1 modulo four. If the answer is one, use contraction from then on. The first odd return is at $3H/4+o(H)$ since the final state is $H+O(W)$. Thereafter odd states stay below $1.4H$ until a drop below $X$. At most $3L$ contraction blocks suffice since $(6/7)^3R=324/343<1$. The drop is by date $16L<n$.

If the answer is zero, use a rise at $L$, reaching an odd value near $1.5H$. At odd states at least $1.4H$, rise while below $5H$ and use contraction otherwise. A contraction block starting at or above $5H$ completes because its intermediate odd states are still above the threshold. It returns to at least $15H/8-4>1.4H$. At entries to contraction blocks the value is at most $7.5H+2$, by the rise bound and contraction at block ends. Every individual state stays below $20H$ and above $X$ through the deadline. No extra bit remembering the answer is needed.

## 4. One rule with no clock supplied

Here are the precise guards and the well-defined order of tests.

1. On an even input halve. On an odd input of length $m$ look for $t$ with $n-1\le m\le n+L+6$. The intervals are disjoint by the formula for $n$. If none fits use $T$. Otherwise compute the parameters of §2 for this $t$.
2. Put $P=n-4L-\ell(n)$. Require some $e\in\{m-1,m,m+1\}$ and $0\le q\le n$ with
$$
  \left|\left\lfloor 2^{P-e}x\right\rfloor
        -\left\lfloor 2^{P-\ell(3^{q+1})}3^{q+1}\right\rfloor\right|\le 2.
$$
   Otherwise use $T$. This condition retains only narrow intervals near multiples of powers of three by powers of two.
3. At $x\ge1.4H$ use the high policy in §3. Otherwise look for $0\le i\le L$ with $|x-BR^i|\le W$. These intervals are disjoint. With no such $i$ use contraction. For $i=L$ read the final bit and use §3. For $i<L$ use §2 to generate the next odd state. If no valid anchor path exists or the candidate differs from $T(x)$ by more than one, use $T$.

To check this rule, first follow the intended orbit of §§2–3 until the first strict drop or date $n$. At each state before the drop the path has stayed above or at $X$. For $i$ elapsed steps and $q$ odd departures its ratio to $B3^q2^{-i}$ differs from one by at most
$$
                      (2^{2t+5}+8n)/B .                         \tag{3}
$$
Indeed $X-B<2^{2t+3}$ and each odd multiplicative correction lies between $1-1/B$ and $1+1/B$. The binomial or exponential bound gives (3). During writing the states rise strictly. The upper bound $20H$ holds throughout the intended operation. In particular the length guard applies. The reference $B3^q2^{-i}$ has the same normalized significand as $3^{q+1}$ and its bit exponent differs from $m$ by at most one. The error in normalized units of $2^{-P}$ is less than one by (3), so the second guard passes.

In absolute units the error in (3) is below $W$ since $20H$ bounds the actual state, $L=16t^2$ and $n\ge32L$. Thus writing states are recognized at the correct index. During a yes contraction after date $L$ the reference is distinct from every $BR^j$, $0\le j\le L$, by unique factorization. The distance is at least $B2^{-16L}>2W$ through the proved deadline since the denominators divide $2^{16L}$. Such states cannot reenter the writing policy. On a no run the high policy takes precedence. This proves agreement with the intended path using just the current integer.

## 5. Complexity, sparseness and interpretation

For fixed $p$, the tests, including the bounded parent computations, the 129 possible endpoints and the simultaneous searches for indices, are logspace-uniform threshold operations by [uniform arithmetic](https://doi.org/10.1016/S0022-0000(02)00025-9). Series of unknown bits are never iterated in one step. Only one local update on three recovered digits is used. The encoder is just padding and bit placement. The first-descent problem is in P because a step at most doubles a sufficiently large integer and the rule is polynomial time. This proves the claimed completeness.

At each length there are $O(n)$ normalized targets in the second guard. The number of integers admitted is at most $O(n(1+2^{m+1-P}))=2^{O(L+\log n)}$. Therefore at length $m$ the number changed is at most $2^{O(m^{2/p})}$. Choosing $p$ large gives the stated exponent. The Fibonacci preimage argument in [Sparse §4](SPARSE.md) gives the same trajectory comparison here, with exponent $2/p$ in the subexponential factor.

This mechanism depends on the freedom to choose the child of an odd half-state. For ordinary $T$, an odd-to-odd transition occurs only when $k$ is even and then has a unique child. In particular the storage argument does not survive setting the correction identically zero. The correction in this note is bounded in size but has global access to arithmetic features of the input.

## Replay

Run **python3 -B one_unit.py --long** with Python 3.10 or later. It tests the child construction for 2,500 odd half-states and both digits, and follows the current-state rule on 48 launches. The times are 1 through 4, with all words at 1 and 2, and four test words each at 3 and 4. The checks compare with an independent truth table, decode all previously stored bits at each anchor, test the guard on the simulated trajectories and check the first drop. The largest launches have 32,768 bits. Finite replays supplement the general proof.
