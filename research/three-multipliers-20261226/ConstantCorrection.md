# P-complete prediction with a bounded additive correction

**Proposed theorem, 26 December 2026.** This note combines the two-merger device of *SparseMerger* with an expanding grid on which the past can be recovered by independent divisions. The grid lets the correction have a fixed size even when the computation tape is unbounded. No trajectory or complexity assertion below is a resolution for ordinary Collatz.

## 1. Statement

Let $T(2z)=z$ and $T(2z+1)=3z+2$ on positive integers and let $\ell(x)$ be binary length. For every rational $\eta>0$ there is one fixed map $W$ with all of the following properties.

* $W=T\circ\pi$, where $\pi$ is an involution fixing all evens. Consequently the even predecessors, the odd image and all predecessor counts are unchanged. Each starting integer also has its ordinary initial run length of odd departures.
* $|W(x)-T(x)|<2^{28}$ everywhere, and $W(x)\equiv T(x)\pmod{3\cdot 2^9}$. Below $2^n$ at most $2^{O(n^\eta)}$ inputs differ. Changes can avoid any prescribed finite interval.
* One step and the odd inverse on its domain are computable by uniform $\mathrm{TC}^0$ circuits. The decision uses digits at unbounded positions.
* For $n=\ell(x)$, each of the following is P-complete under deterministic logspace many-one reductions.
  $$
       W^n(x)\text{ is odd},\qquad
       (\exists j,\ 1\le j\le n)\ W^j(x)<x.
  $$

There are only finitely many affine formulas, even on the odd branch, because the correction is an integer in a fixed interval. A fixed modulus cannot describe the exceptional set. The absolute bound is modest for the construction, and no optimality is claimed.

## 2. Two clock rates and three grids

A word gives departure parities in chronological order. On its cylinder one has $T^k(u+2^kz)=c+3^q z$, where $k$ is the length, $q$ the number of ones, $u\in[0,2^k)$ the unique launch residue and $c=T^k(u)$. This follows by iterating the two rules. A lift by $2^k$ adds the odd number $3^q$ at date $k$, so the next launch digit always selects the next parity.

| Type | Word | $u$ | $c$ | Gain |
|---|---|---:|---:|---:|
| 0 | 1010010111 | 145 | 107 | $g=729/1024$ |
| 1 | 1100110011 | 147 | 107 | $g$ |
| C | 11101110011 | 487 | 1565 | $G=6561/2048$ |

In particular $G>3$, $1/2<g<1$, $2Gg^8<1$ and $1565\equiv107\bmod729$. Every nonempty prefix of C has gain strictly greater than one. The words are prefix-free. In one word followed by any other word, a word cannot start strictly inside the first one. More precisely even the available prefix of any proposed word disagrees before the end of the two words. This holds also with a string of zeros as the second word. These are finite checks in the companion script.

Use the common spacing $M=2^{13}3^8=53\,747\,712$. For each type $i$, choose a grid $r_i+M\mathbb Z$ on which

1. the first ordinary departure bits are its word followed by 01,
2. $x\equiv1565\bmod 3^8$.

Choose the least possible nonnegative residue for reproducibility. The Chinese remainder theorem gives these grids. Write $\lceil z\rceil_i$ and $\lfloor z\rfloor_i$ for grid rounding.

Each edge of the construction will have a grid source $x$ of type $i$ and destination $Y$, either a grid point or a large power $2^R\equiv107\bmod729$ after type 0 or 1. Require injectivity of edges within each source type and
$$
                |Y-g_i x|\le(1+g_i)M,\qquad
                g_0=g_1=g,\quad g_C=G.                    \tag{1}
$$
Put
$$
               x^*=u_i+2^{k_i}(Y-c_i)/3^{q_i}.               \tag{2}
$$
Then $x^*$ is integral, $T^{k_i}(x^*)=Y$, and $|x^*-x|<3M$. Indeed the bound is $(1+1/g_i)M+|u_i-c_i/g_i|<3M$. The starts will all be large. Distinct partners are disjoint by injectivity and prefix-freeness. No partner is a start. It has the correct word but the two following bits begin with one for a grid destination, or are 00 at a terminal.

Swap all these odd pairs. No interior step of a word from $x^*$ can encounter another swapped argument, by the boundary check above. This also applies when the final grid destination has no outgoing edge. Consequently $W^{k_i}(x)=Y$. Both members of a pair agree modulo $2^{10}$ by the parity cylinder. Thus their corrections are divisible by $3\cdot2^9$ and have magnitude below $9M/2<2^{28}$. The odd runs agree because a pair's common word contains a zero, so the two members have the same $v_2(x+1)$. Every odd departure under $W$ therefore reduces this valuation by exactly one.

## 3. Recovering a transcript in parallel

Append a bit $e_t$ at a C step by
$$
                   x_{t+1}=\lfloor Gx_t\rfloor_C+M e_t.       \tag{3}
$$
Either choice has $|x_{t+1}-Gx_t|\le M$. Thus after any number of such steps
$$
            |G^{-(t-i)}x_t-x_i|\le M/(G-1)<M/2
                         \qquad(0\le i\le t).                \tag{4}
$$
Every old $x_i$ is recovered by rounding the displayed quotient to the nearest C grid point. All these divisions can be done in parallel. Each appended bit is then available by one more rounding in (3). This is the reason for choosing gain greater than three.

Use a P-complete circuit-value language with gates given in topological order and with the answer at the last gate. Allow input constants, AND, OR and NOT. For a parameter $P$ use a $P$-bit field $v$ describing at most $P-1$ gates, padded by copying the final answer until there are $P-1$ gates. For example use a length in a unary prefix, a zero, the circuit in fixed-width records with pointer width $\lceil\log_2 P\rceil$, and trailing zeros. The length counts records. Require at least one record and only valid backwards pointers. Each copy may be implemented by OR of a value with itself. This syntax and each gate test use constant-depth comparisons and indexing. Any ordinary instance can be encoded with $P$ a sufficiently large power of two polynomial in its length. Use a fixed NO instance for an invalid incoming encoding, with a logspace syntactic check.

On steps $t=0,\ldots,P-2$ append the value of gate $t+1$. At $t=P-1$ the answer is available. On NO continue appending zeros until the deadline. On YES switch to the contracting grids as specified below. To test that a proposed $x_t$ represents a legal computation, recover all old grid points by (4) and read $v$ from the initial one by §4. Check all the transitions and the claimed gate values simultaneously, using predecessor bits of the proposed transcript as inputs to the gate checks. Check the NO condition if the calculation has already continued past the branching step. Induction on the gate order gives soundness. There is no need to evaluate a general circuit inside a single decision.


## 4. The schedule

Choose an integer $d\ge2$ with $d\eta\ge1$. Take all sufficiently large powers of two $P$, with a common fixed lower cutoff. Set
$$
 R=117+486(P^d+z),\qquad z\in\{0,\ldots,10\},\qquad
 A=2^R g^{-8P}G^{-P}=\frac{2^{R+91P}}{3^{56P}} .
$$
Since $2^{117}\equiv107\bmod729$ and $2^{486}\equiv1\bmod729$, the power $2^R$ qualifies as a terminal. Choose the unique $z$ making
$$
 N=R+91P-\lfloor56P\log_2 3\rfloor\equiv0\pmod{11}.          \tag{5}
$$
Indeed $486$ is invertible modulo 11. Write $L=N/11$. We have $N>R$, $L>P$ and $N>91P$.

Launch the computation at
$$
                 x_0=\lceil A\rceil_C+M(1+v) .               \tag{6}
$$
Here the field $v$ is read as a nonnegative binary integer, using leading zeros to fill the field. This launch has length **exactly** $N$. The number $A$ lies strictly between $2^{N-1}$ and $2^N$ by (5). Its distance to the upper boundary is at least $2^R/3^{56P}$ by putting both over the same denominator. That distance exceeds $M(2^P+1)$ for large $P$.

Use (3) for $t=0,\ldots,P-2$ and, for NO, through $t=L-1$. There is no outgoing edit at $t=L$. All C-source points have length between $R-O(1)$ and $1.3R$ for large $P$, since $\log_2 G<2$ and $L=N/11$. More precisely, writing $A_t=AG^t$, we have
$$
              0<x_t-A_t\le M(2^P+2)G^t                     \tag{7}
$$
by (4) and (6). The error relative to $A_t$ tends uniformly to zero. Different computation dates hence have disjoint bands. Within a date, (4) recovers each input uniquely. The supports at distinct $P$ are also separated, since $R(2P)/R(P)\to2^d\ge4$.

On YES the last growth word from $x_{P-1}$ goes to
$$
                        Y=\lceil Gx_{P-1}\rceil_0 .            \tag{8}
$$
It reaches the first contracting grid after $11P$ steps. This choice is injective on the C grid by $G>1$, as is (3) even when the appended bit varies, since $G>3$. The two kinds of destination are on disjoint grids.

## 5. Forgetting the computation

For $1\le j\le8P$ put $B_j=2^R g^{-j}$. Use all the following starts, even if they have no incoming computation,
$$
                 X(i,j,u)=\lceil B_j\rceil_i+Mu,\qquad
                 i=0,1,\quad 0\le u<g^{1-j},\quad u\in\mathbb Z.
$$
The relative widths of these bands are $O(M2^{-R})$. Distinct $j$ are separated, and their lengths are $R+O(P)$, still disjoint across schedules. The C and contraction grids have different residues. Formula (8) gives some $X(0,8P,u)$ by (7), because $B_{8P}=A_P$ and
$$
                  (2^P+2)G^P+1<g^{1-8P}
$$
for large $P$, using $2Gg^8<1$.

For $j>1$ send $X(i,j,u)$ to
$$
                      X(u\bmod2,j-1,\lfloor gu\rfloor).
$$
The new index is smaller than $g^{2-j}$. On each parity, $\lfloor gu\rfloor$ is injective because $2g>1$. Thus the destination identifies $u$ and the rule is injective within each source type. For $j=1$ only $u=0$ is possible. Send both types to $2^R$. The bounds (1) hold. In fact, if $\rho,\rho'$ are the two upward rounding errors in $[0,M)$, the discrepancy is $\rho'-g\rho-M\{gu\}$ at a nonterminal step. At the terminal step its magnitude is at most $gM$. This proves all edge conditions of §2.

## 6. Deadlines and complexity

On NO all $L$ words are growth words. Each intermediate value is greater than its own grid start. For the first step use the ordinary path from $x^*$, with $x^*=x+O(M)$, and for every nonempty prefix its fixed gain exceeds one. The constant additive terms are nonnegative, and a common sufficiently large cutoff suffices. No descent occurs. At date $N$ the final C grid member is odd.

On YES the terminal power is reached at time $11P+80P=91P<N$. It lies strictly below $x_0$, by (5)–(6) and $91-56\log_2 3>0$. Even halving then gives
$$
                   W^N(x_0)=2^{R-N+91P}
                            =2^{\lfloor56P\log_2 3\rfloor},
$$
which is even.

For a general argument of $n$ bits all possible edited sources or partners nearby have $R=O(n)$, $P=O(n^{1/d})$ and $t,j=O(n)$. Test the candidate schedules in parallel, and the constant set of integer neighbors within $3M$. At a grid source, use the simultaneous consistency checks of §3 or directly recover $u$ in §5, then compute (2) to identify the pair. If no pair contains the argument, return the ordinary value. The calculations use addition, comparison, division and iterated multiplication on polynomially many integers of polynomial bit length. In (5) use the bit length of $3^{56P}$. Standard uniform $\mathrm{TC}^0$ arithmetic suffices, by [Hesse, Allender and Barrington (2002)](https://doi.org/10.1016/S0022-0000(02)00025-9). Indices, counts, powers of two, fixed-width fields and parallel tests have polynomial bounds. All tests have a fixed number of such layers. The odd inverse at $y\equiv2\bmod3$ is $\pi((2y-1)/3)$.

For each $P$, growth contributes at most $L2^P$ edited pairs and contraction at most $16P\lceil g^{1-8P}\rceil$, both $2^{O(P)}$. The claimed support follows. The launch arithmetic (5)–(6) has a logspace implementation by evaluating the uniform constant-depth circuits. It uses no gate evaluation on the input. This gives logspace hardness for descent from circuit value and parity from its complement, both P-complete. Membership in P follows since a single step has polynomial cost and the bit length increases by at most a constant. This completes the proposed proof.

## 7. Scope

The bounded-correction construction uses a global selector. A fixed modulus cannot select these corrections because a nonzero correction would then occur on a whole arithmetic progression, contradicting the support bound (choose $d\ge2$ as above). The reduction needs a polynomially padded launch and a logarithmic-space constructor. It does not give deterministic uniform threshold reductions or any hardness statement for $T$ itself. It shows that bounded additive accuracy, however small in relative terms, does not by itself rule out P-completeness at the two ordinary deadlines.


## 8. Replay

Run Python 3.10 or later with assertions enabled, using **check_constant.py**. The run verifies the three residues, 336 interior tests, the schedule and extremal switch bounds through $P=64$, and 92,835 contracting indices. The two deadline examples use $d=2$, $P=16$, a single constant gate with copies and a 126,027-bit launch. The YES case reaches $2^{125991}$ at step 1,456 and ends even below the start. The NO case checks all 11,457 growth edges and their intermediate values, then recovers the gate history at the final date. The arithmetic checks run each prescribed edge on actual integers with the corresponding partner substitution. They never enumerate the global family of edits. These finite checks support the construction and do not establish its asymptotic claims.
