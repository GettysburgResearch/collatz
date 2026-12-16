# A finite estimate for parity products on a common calendar

**PROPOSED, elementary full-period calculation.** This gives a quantitative version of the clock step in [Replica law §3](REPLICA_LAW.md) for the indicated initial grades. It also gives a conditional martingale estimate for a growing number of arms. The large-gap calculation uses the trit numerator argument of [Two pair §3](TWO_PAIR.md) and [Lean Assurance Lab, paper 355, C1356](https://rstation.ai/problems/collatz/papers/355). Here the relative intercept can be arbitrarily large because we count its values in a *translated* interval. No merger bound is needed in this note.

## 1. A block estimate

Let $n\to\infty$, $1\le k\le n$, $\alpha=\log_2 3$ and $\lambda=1-\alpha/2$. Use the shortcut map $T(y)=(3^{y\bmod2}y+(y\bmod2))/2$. Take the starts, dates, grades and period of [Replica law §§1–2](REPLICA_LAW.md) with horizon n,
$$
 \begin{gathered}
  Y_i=\lfloor 3^{M_i}2^{-\nu_i}(x+D_i)\rfloor,\qquad
  |M_i|\le C_0\sqrt n,\qquad |\nu_i-\alpha M_i|\le C_0,\\
  P_i(v)=M_i+p_i(v-\nu_i),\qquad Z_i(v)=(2P_i(v)-v)/\sqrt n,
 \end{gathered}
$$
where $p_i(t)$ counts the odd departures in the first t steps and $v\ge\nu_i$. Grades and dates are integers. The offsets $D_i$ are arbitrary fixed reals. Use $M_*=\min_i M_i,\ \nu_*=\min_i\nu_i$, and $3^{M_*}2^{-\nu_*}x$ uniform real over a period of length $2^{n-\nu_*}$. The prefix at v reveals the fractional part and the first $v-\nu_*$ low integer bits. For residue calculations we can keep adjoining fresh upper bits.

Write $e_i(v)=\sqrt n\,\Delta Z_i(v)\in\{-1,1\}$ for the centered parity sign at v, where $\Delta$ takes the increment to $v+1$. From $v_0=\max_i\nu_i$ all signs are predictable permutations of a common fair sign. Indeed the current states are affine in the unread integer quotient with odd slopes $3^{P_i(v)-M_*}$. We have predictable products $C_{ij}(v)=e_i(v)e_j(v)$. Set
$$
              b=\lceil n^{1/10}\rceil,\qquad l=\lfloor n^{1/5}\rfloor .
$$
For distinct i,j let $L_{ij}(v)=1$ when the grades agree and the two parity words of length b starting at v agree, requiring $v+b\le n$. Otherwise put $L_{ij}=0$, and put $L_{ii}=1$. Thus at **every** v the matrix L is the indicator of common membership in a partition. Its value can use future bits.

Partition $[v_0,n)$ into consecutive blocks I of length l and one possible shorter block. For every fixed $A>0$, outside probability $O_A(n^{-A})$, simultaneously for all pairs,
$$
 \boxed{\qquad
     \sum_I\left|\sum_{v\in I}(C_{ij}(v)-L_{ij}(v))\right|
                          \ll_A n^{1-1/20}.
       \qquad}                                                   \tag{1}
$$
Constants may also depend on $C_0$. On this same event, if $|w_v|\le W$ and $|w_{v+1}-w_v|\le W/\sqrt n$ except at at most J changes, even for path-dependent weights,
$$
 \frac1n\left|\sum_{v=v_0}^{n-1}w_v(C_{ij}(v)-L_{ij}(v))\right|
              \ll_A W\left(n^{-1/20}+(1+J)n^{-4/5}\right).        \tag{2}
$$
Indeed freeze at the left endpoint of each block not containing changes. This costs $O(Wl/\sqrt n)$ after normalization, and each remaining block costs $O(Wl/n)$. The same conclusion holds on subintervals by putting the weights zero elsewhere and allowing two more changes.

## 2. Proof of (1)

For each arm at date v write its integer state in ordinary affine notation as
$$
     3^{P_i(v)}2^{-v}(x+D_i)+B_i(v),\qquad
     B_i(v)=R_i(v)-3^{p_i(t)}2^{-t}\{3^{M_i}2^{-\nu_i}(x+D_i)\},
        \quad t=v-\nu_i .
$$
Here $R_i(v)$ is the intrinsic correction from iterating the integer launch, starting at zero. Its affine recursion is $R\mapsto(3^e R+e)/2$ at parity $e\in\{0,1\}$. Each individual parity stream is fair, so the multiplier has mean one and $\mathbb E R_i(v)=t/4$. The corrections are prefix measurable at v. Outside probability $O_A(n^{-A})$ assume throughout
$$
 |B_i(v)|+R_i(v)\le n^{A+6},\qquad
      |2p_i(t)-t|\le C_A\sqrt{n\log n}                           \tag{3}
$$
by Markov, the binomial tails and a union bound. We can discard blocks starting before $n^{3/4}$ at total cost $O(n^{3/4})$ and the final short block. At every remaining block start v the larger grade, say H, and the smaller, say F, satisfy
$$
     g=P_H(v)-P_F(v)\le p_H(t)\le0.6t,\qquad t=v-\nu_H ,
$$
by (3) for large n, since $P_F(v)\ge M_H$.

**Large gap.** Suppose $g\ge l$. The higher state equals $3^g$ times the lower plus an integer c known before the block. At fixed v and grades, by (3),
$$
     |c-3^{P_H(v)}2^{-v}(D_H-D_F)|\le 2n^{A+6}3^g.               \tag{4}
$$
On the higher arm, the integer $U=2^tR_H(v)$ satisfies
$$
        0\le U\le 2^t n^{A+6},\qquad U\equiv2^t c\pmod {3^g}.
$$
The congruence uses $p_H(t)\ge g$. At fixed own count $p_H(t)$ the numerator U determines the higher word, since its input class modulo $2^t$ is $-3^{-p_H(t)}U$ and the word is determined by the class. Each individual word has probability $2^{-t}$. Thus the mass of the specified grades and any fixed c on the **current** bounds in (3) is $\ll n^{A+6}3^{-g}$ since $3^g\le2^t$.

Each class of c modulo $2^l$ therefore has mass at most $n^{C_A}2^{-l}$ on these bounds, using (4) and $3^g\ge 2^l$. The class may depend on the grades. Given the prefix, the lower state is uniform modulo $2^l$. For any prescribed pair of next l-bit residues the two grades fix the required class of c. Hence the joint mass of that pair of residues and the current good bounds with $g\ge l$ is at most $n^{C'_A}2^{-2l}$, allowing for all grades and both orders. By the parity bijection the same holds for prescribed words. To recall the bijection, two inputs having the same word have states after t steps differing by $3^p2^{-t}$ times their input difference, so their residues modulo $2^t$ were equal.

For independent fair words the product sum over a block has absolute value greater than $l^{3/4}$ with probability at most $2\exp(-c_1\sqrt l)$. The preceding word count and a union over pairs and blocks preserve arbitrary inverse powers of n. The grade gap stays positive at each date before the end of such a block because it decreases by at most one per step. Thus L vanishes and these blocks together cost $O(nl^{-1/4})$ in (1).

**Small gap.** If the block starts with $g<l$, the absolute grade gap stays at most $2l$ on it. Use the signed gap for a fixed order of the pair. It moves exactly on the mixed steps $C_{ij}=-1$. The choice to move is predictable, and on moving the sign of its unit change is fresh and fair. One can build the process with separate streams of fair bits for mixed and shared steps. In particular its successive moves follow one simple symmetric walk, with unused signs available after the end.

The number of visits of this walk through $2n$ moves to $[-2l,2l]$ is $O_A(l\sqrt n\log n)$ outside probability $O_A(n^{-A-3})$. Indeed the maximal binomial atom gives an expectation bound $C l\sqrt n$ from every starting point. At successive stopping times for batches of $\lceil 2C l\sqrt n\rceil+1$ visits the chance of another batch is at most $1/2$, by the same estimate and Markov. The available number of moves is at most $2n$ for large n.

At a nonzero gap g in absolute value, h consecutive shared parities require $(3^g-1)U'+c$ divisible by $2^h$ for a conditional Haar lower state $U'$. The probability is at most $2^{2+\log_2 g-h}$ since $v_2(3^g-1)\le2+v_2(g)$ by repeated squaring. All such runs have length $O_A(\log n)$ outside the allowed exception, by a union bound. At zero all but at most b steps of a run of shared parities have $L_{ij}=1$, hence cost nothing. Charge these leftovers and the mixed steps once per visit to the indicated interval in mixed time, including the final visit. The total absolute cost on small-gap blocks is
$$
               O_A((b+\log n) l\sqrt n\log n).
$$
This proves (1). Marking every step in a shared run of length at least b with zero gap, as in Replica law, gives the same estimate. The difference between the conventions costs at most b per visit to zero.


## 3. A conditional linear estimate

Let z be uniform real on $[0,H]$ with $\log_2 H=\lambda n+O(1)$. Replace x by $x+z$ in all arms. The calendar prefix now includes z at the start and uses the same fractional part and low bits of $3^{M_*}2^{-\nu_*}x$ as before. Let $w_i(v)$ be functions of this prefix through v, before the next bit, satisfying the bounds of (2) separately for each i. Then
$$
 \boxed{\qquad
 \mathbb E_x\left|\mathbb E_z\sum_{i=1}^k\sum_{v=v_0}^{n-1}
                  w_i(v)\Delta Z_i(v)\right|
       \ll kW\left(n^{-1/40}+\sqrt{(1+J)n^{-4/5}}\right).
       \qquad}                                                   \tag{5}
$$
This estimate and (1)–(2) also hold for x uniform on an ordinary interval of length at least $2^{n+\epsilon n}$ for fixed $\epsilon>0$ and large n. All period-dependent tests in these assertions, including the inside of the absolute value in (5), are functions of x modulo the common period of length $2^{n+O(\sqrt n)}$. For (2) the pointwise conclusion applies to all weights once (1) holds.

To prove (5) take two copies with independent $z,z'$ and the same x. Double k in (1), a harmless change in the union bounds. Conditional on both translations, the estimate applies unchanged. For a cross pair the total of L is at most $O(n^{3/4})$ outside any prescribed inverse power exception in the joint experiment. Indeed for $v\le n-n^{3/4}$ on (3), $L_{ij}(v)=1$ between copies requires a common grade p with
$$
   \operatorname{dist}\big(3^p2^{-v}(z-z'+D_i-D_j),2^b\mathbb Z\big)
                                                  \le 2n^{A+6}.
$$
This follows from the affine formula since the integer states agree modulo $2^b$. We have $|2p-v|=O_A(\sqrt{n\log n})$ and hence $3^p2^{-v}H\ge2^{c_2 n^{3/4}}$. For each candidate p,v and fixed $z'$ this costs $O(n^{A+6}2^{-b})$ in z. Union over all candidates and pairs without conditioning on their grades. Consequently (2) holds with L removed for cross pairs in this joint experiment, with the same exception cost.

Bound the left hand side of (5) by the square root of the second moment over x. Expand the square with the second translation. Unequal dates give zero by predictability in the joint filtration. Equal dates give terms
$$
       \mathbb E_{x,z,z'}\frac1n\sum_v
                 w_i(v)w'_j(v) C_{i,j'}(v).
$$
Apply the cross-pair estimate with bound $2W^2$, at most $2J$ changes, and e.g. $A=10$. The sum is deterministically bounded by $2W^2$ on the exceptional set after dividing by n. Summing and taking a square root gives (5).

## 4. A sparse set for a lower bound on the number of moves

For integer shifts one can combine (1) with the elementary covering of [Levels §2](../dual/LEVELS.md). Retain $\log_2 H=\lambda n+O(1)$, take unit slopes and zero starting grades and dates. For every fixed $A>0$ there is a deterministic set
$$
           E_n\subset\{1,\dots,\lfloor H\rfloor\},\qquad
                         |E_n|\le H^{1/2+o(1)}
$$
such that for every integer $1\le D\le H$ outside it the number $M_s$ of mixed steps in the pair with displacement D through $s=\lfloor3n/4\rfloor$ satisfies
$$
               \Pr(M_s<n/10)\ll_A n^{-A}.                       \tag{6}
$$
The estimate is on a full binary period, also with any common real translation. It therefore holds on the ordinary intervals of §3.

Here are details of the rates in the covering step. For the first arm put $a_j=j-\alpha p_j$ and $r_j=\lfloor\max_{i\le j} a_i\rfloor$. On all intervals of length $h\ge b$ through n the increment of a differs from $\lambda h$ by at most $h n^{-1/40}$. Also $|r_j-a_j|\ll_A\log n$ throughout. Both statements hold outside $O_A(n^{-A})$ by the binomial tails and a union bound, using positivity of all increments over lengths at least $C_A\log n$ for the latter. Impose also the intrinsic correction bounds of (3) on both arms. On each maximal run $[j,j+h)$ of shared steps of length $h\ge b$ with zero gap,
$$
                   \operatorname{dist}(2^{-a_j}D,2^h\mathbb Z)
                                             \le 2 n^{A+6}.
$$
As in Levels, each dyadic interval of length $2^{r_{j+h}}$ has at most $n^{C_A}$ possible children of length $2^{r_j}$ meeting this condition. Indeed the centers have spacing $2^{a_j+h}$, the radii are $2^{a_j+1} n^{A+6}$, and $r_{j+h}\le r_j+h$. The charged ranges of scales are disjoint. If the lengths sum to at least $n/2$, the sum of their scale lengths is at least $\lambda n/2-o(n)$ by the regularity bounds. Descending from scale $\lambda n+o(n)$ large enough for both H and $r_n$, binary subdivision therefore leaves at most $2^{\lambda n/2+o(n)}$ integers, including the polynomial cost per run. Taking all possible lists of starting dates, lengths, entering counts and r values at the endpoints costs $2^{O((n/b)\log n)}$. Their union gives the asserted deterministic set.

Outside this set the total L through n is less than $n/2$ except with probability $O_A(n^{-A})$. By (1) up to s we get $2M_s=s-\sum_{v<s}L_{12}(v)+O_A(n^{1-1/20})$, giving (6). This proof uses no estimate conditional on an arbitrary initial pair of high grade gap. The lower bound on the elapsed word length at large-gap block starts in §2 is important.
