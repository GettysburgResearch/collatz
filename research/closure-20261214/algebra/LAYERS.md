# A bilateral binary trajectory under every escaping component

**Proposed written theorem.** The full positive odd graph has unbounded valuation letters. On an escaping component one can take a minimum at each synchronized odd date, then fill in any missing levels to obtain a clock with **letters 1 and 2 only**, on all of $\mathbf Z$. The same construction bounds all the integer layers in explicit dyadic intervals. A finite estimate plus [Bařina's verification below $2^{71}$](https://doi.org/10.1007/s11227-025-07337-0) gives strict positivity of an associated real trajectory including the entire negative half of its time axis. This last verification is external. We do not require a distribution theorem for the inverse tree.

The binary trajectory is real. Pulling it back to an integer trajectory with the same two letters would need a separate argument. In particular the integer results of [PR 242, BINARY](https://github.com/GettysburgResearch/collatz/blob/85dd712f/research/critical-20261213/cycle/BINARY.md) do not apply to it directly. An earlier date decomposition with a different clock and objective is in [LINEAR](../weights/LINEAR.md).

## 1. Odd dates and their minima

Work with an escaping component of the odd map $Sx=(3x+1)/2^{a(x)}$, where $a(x)=v_2(3x+1)$. Fix a reference state $u$. Put x in $L_i$ when $S^r x=S^{r+i}u$ for some $r\ge\max(0,-i)$. The date $i\in\mathbf Z$ is unique because the reference path has no repetition. The layers are all nonempty. For any i choose a sufficiently late positive date j of the reference path and take $j-i$ inverse steps from $S^j u$. Every unit modulo three has a unit predecessor, using a gap of at most four. We allow multiples of three in the layers.

For every x on this component set
$$
       V(x)=x\prod_{k\ge0}\left(1+\frac1{3S^k x}\right),\qquad
       B_i=\min_{x\in L_i}V(x),\qquad M_i=\{x\in L_i:V(x)=B_i\}.
$$
The product converges by simple-path packing in [ENVELOPE](../coordinator/ENVELOPE.md). Since $V(x)>x$, the minimum is attained and $M_i$ is finite. We have $V(Sx)=3V(x)/2^{a(x)}$. Comparing at a common later odd date shows that all the ratios within a layer are powers of two. In particular there is a well-defined nonnegative integer $d$ at each x with $V(x)=2^d B_i$.

Write $q_i=\min M_i$. At any positive length h, the word from $q_i$ is the one selected in [FRONT](FRONT.md). Indeed every h-step competitor to the same target is in $L_i$, with V proportional to $2^t$ for its clock t. A smaller t contradicts minimal V. At equal t, a larger affine numerator gives a smaller x, again impossible. Thus
$$
                 q_i\in B_\infty^{\rm sel}:=\bigcap_{h\ge1} B_h^{\rm sel},
$$
where $B_h^{\rm sel}$ denotes FRONT's union of selected source classes. The $q_i$ are distinct across all dates and all escaping components.

## 2. One binary clock on the entire line

Define
$$
                  C_i=\min_{j\ge i}(4/3)^{j-i} B_j .
$$
The minimum exists since $B_j\ge1$. Every expression being minimized is a power-of-two multiple of $B_i$, as follows by following any fixed member of $M_i$ for $j-i$ steps. Thus $B_i/C_i=2^{e_i}$ for some integer $e_i\ge0$.

Taking a successor of a minimizer gives $B_i\ge (2/3)B_{i+1}$. Consequently
$$
       C_i=\min\{ B_i,(4/3) C_{i+1}\},\qquad
       \frac23 C_{i+1}\le C_i\le\frac43 C_{i+1}.
$$
Since $3C_i/C_{i+1}$ is a power of two, there are unique $k_i\in\{1,2\}$ with
$$
                           2^{k_i} C_{i+1}=3 C_i .                        \tag{1}
$$
This is the greatest minorant of B with that property, by iterating the upper inequality. The filling step is needed because a minimizing odd integer divisible by three has no predecessor. In the raw clock $3B_i/B_{i+1}$ the possible powers are $2,4,8,16$ since a minimizing y on the receiving layer has either a predecessor of gap at most two or the unit alternative $4y+1$ with V equal to $4V(y)$. Any ratio above four requires every receiving minimizer to be divisible by three.

**Actual contacts.** Put $d_i(x)=\log_2(V(x)/C_i)\in\mathbb N_0$ on $L_i$. At every step
$$
                  d_{i+1}(Sx)=d_i(x)+k_i-a(x).                          \tag{2}
$$
If $k_i=1$ then $B_i=C_i$ by the strict upper inequality. Every $x\in M_i$ has $a(x)=1$ and $d_{i+1}(Sx)=0$, so $C_{i+1}=B_{i+1}$. In particular a run of r ones is realized by **every** minimizing start at its beginning, through the full r-step segment. At $k_i=2$ a minimizing start with $d_i=0$ can instead leave the minimum, by an actual gap 1. There need not be a single chosen path realizing (1).

A useful constraint in the other direction applies throughout a run of twos of length r ending on $B_j=C_j$. Let $y\in M_j$. Every actual h-step inverse path to y with $1\le h\le r$ has clock $t\ge2h$, since its start must have $V\ge C_{j-h}=(4/3)^h V(y)$. Even if y is a multiple of three, every h-step inverse path to $4y+1$ has $t\ge2h-2$. Thus if one uses the uniform inverse excess theorem in [PR 238](https://github.com/GettysburgResearch/collatz/blob/68a0d5c0/research/dual-trace-20261213/labels/INVERSE_EXCESS.md), runs of twos are uniformly bounded. Indeed concatenate three of its bounded length unit-to-unit inverse paths from the unit $4y+1$ and remove any final inverse even steps. The resulting path has h inverse odd steps and shortcut length $t\le2h-3$ for some bounded h. Every run of twos ends eventually with a one because $C_i\ge1$. All results below are independent of this optional input.
## 3. The common reciprocal budget

The following bound on the permanent selected classes has a short integer calculation:
$$
                   \sum_{\substack{x\in B_\infty^{\rm sel}\\ x\ge 2^{71}}}
                           \frac1x < \frac{89}{125}=0.712.              \tag{3}
$$
In general the tail above X is $O(X^{-\delta})$ for some absolute $\delta>0$.

To see this, put $F_0(t)=1$ for $t\ge0$ and use the arrays
$$
           F_j(t)=\min\left(2\cdot3^{j-1},\sum_{s=0}^{t-1}F_{j-1}(s)\right)
                   \qquad (j\ge1,\ t\ge0).
$$
They bound the number of selected words of length j and total clock at most t. The first entry of the minimum is the whole number of trit classes. The second is valid by prefix closure, summing over the final letter. In particular $F_j(t)\le\binom tj$ with zero when $j>t$.

For every integer $h\ge1$ any interval of $2^h$ consecutive positive integers contains at most
$$
                   N_h=\sum_{j=0}^{h-1}F_j(h-1)
$$
permanent selected starts. Stop immediately before the cumulative clock first reaches or passes h. The selected prefix of length j has total $t<h$. Its entire cylinder, on the increasing source parameter z of FRONT (2), has endpoint $y+2\cdot 3^j z$. Requiring next gap $\ge h-t$ fixes z modulo $2^{h-t-1}$, by the divisibility of $3(y+2\cdot3^j z)+1$ by $2^{h-t}$. The surviving starts are in a single class modulo $2^h$. This includes $j=0$ with empty word and $y=1$.

Partition $[2^{71},\infty)$ into $[a2^h,(a+1)2^h)$ with $h\ge68$ and $8\le a\le15$. The left side of (3) is at most
$$
               \left(\sum_{a=8}^{15}\frac1a\right)
                     \sum_{h\ge68} 2^{-h} N_h .
$$
For $h\ge1200$ split the count at $j=3h/5$. The smaller j contribute at most $3^{3h/5}$ and the larger j at most $3^{h-1} 2^{-3h/5}$ by summing $2^j\binom{h-1}j$. After dividing by $2^h$ each bound is at most $(99/100)^h$. This proves the asserted power tail and gives the rational bound on the remainder used by [layers.py](layers.py) to verify (3).

Consequently, on summing over **every date in every escaping component**,
$$
            \sum \frac1{C_i}\le
              \sum_i\sum_{j\ge i}\frac{(3/4)^{j-i}}{B_j}
                   =4\sum\frac1{B_i}<\frac{356}{125}.                    \tag{4}
$$
Here the strict numerical bound uses Bařina to place every $q_i$ above the cutoff. Finiteness alone follows without external input by including the small terms in (3). By the same argument with exponent $1-\epsilon$ for some $\epsilon>0$, $\sum C_i^{-1+\epsilon}<\infty$. In particular $C_i\to\infty$ in both directions.

## 4. A bilateral real orbit and its integer strips

Set
$$
           b_i=C_i\left(1-\frac13\sum_{j\ge i}\frac1{C_j}\right).
$$
By (1) and (4),
$$
      \boxed{\quad
         2^{k_i}b_{i+1}=3b_i+1,\qquad C_i/20<b_i<C_i,\qquad
         \lim_{i\to\pm\infty}b_i=\infty.
             \quad}                                                       \tag{5}
$$
The inequality uses $1-356/375=19/375>1/20$. Without the numerical input the equation still holds, and strict positivity still holds on a positive-time tail.

All ordinary states on the component lie in the following strips:
$$
      \boxed{\qquad b_i\le \frac{x}{2^{d_i(x)}} \le C_i-2^{-d_i(x)}
                    \qquad(x\in L_i).\qquad}                             \tag{6}
$$
Indeed $x/V(x)=\exp(-\sum_{k\ge0}\log(1+1/(3S^k x)))$. The one-step identity
$$
             \frac{Sx}{V(Sx)}=\frac{x}{V(x)}+\frac1{3V(x)}
$$
telescopes to
$$
        \frac{x}{2^{d_i(x)}}=C_i\left(1-\frac13
                       \sum_{k\ge0}\frac1{V(S^k x)}\right).
$$
This is at least $b_i$, with equality exactly when the entire forward path from x stays on the binary envelope. The upper bound follows from $V(S^k x)\le(3/2)^k V(x)$, giving $V(x)-x\ge1$.

At each level with $k_i=1$, (6) contains an actual odd integer between $b_i$ and $C_i-1$. The normalized values at **all** levels satisfy
$$
        2^{k_i}\frac{Sx}{2^{d_{i+1}(Sx)}}
                    =3\frac{x}{2^{d_i(x)}}+2^{-d_i(x)}.
$$
Thus the binary clock records both a real orbit with constant forcing and a graph of dyadic values with forcing equal to the reciprocal denominator. The width $C_i-b_i$ can grow with i. A claim that it tends to zero would contradict the lower bound on $V(x)-x$ at contacts.

## Reproduction and open direction

Run [layers.py](layers.py) under Python 3.11 or later. It verifies the rational calculation for (3) and exercises the finite minimum construction on synthetic layers. The remaining issue is to use the exact integer contacts together with both directions of (5). Real trajectories with these two growth conditions alone are easy to produce by taking a sufficiently large initial scale in (1) with long-term drift away from the origin in both directions.
