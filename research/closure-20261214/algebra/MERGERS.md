# Exactly when a single elimination follows the positive trajectory

**Proposed written theorem.** Consider the union of all individual grade choices at the first elimination in [SYNCHRONIZED](SYNCHRONIZED.md). We can discard every choice whose negative trajectory uses more odd departures than there are factors of two at the output. What remains gives a direct graph equivalent to Collatz. There is at most one surviving edge per grade at a vertex. Keeping only the **largest** such grade still gives an equivalence.

The discarded edges have a separate quantitative property. Every one of them reduces the height
$$
                           P(y)=(3/2)^{v_2(y)} y
$$
by a factor greater than 16. This is the height reached after all immediately available odd departures from $y-1$, shifted by one. The proof includes an elementary bound for the negative first-visit tree.

## 1. The graph

Use the vertices $\mathcal B_*=\{y\ge4:y\text{ even},\ 3\nmid y\}$. As in SYNCHRONIZED, $P_j$ consists of positive m first reaching 1 under the negative-magnitude shortcut $S_-$ with j even departures. Let $r(m)$ be the number of odd departures up to this same hit. Keep the edges
$$
 \boxed{\qquad d=\frac{(3/2)^i y+m-1}{2^j}\in\mathcal B_*,
       \quad 1\le i\le v_2(y),\quad j\ge1,\quad m\in P_j,\quad
                            r(m)\le v_2(d).\qquad}                   \tag{1}
$$
In particular these are **individual choices** for a single elimination with a free output. No parity of a sum of paths is taken here. The theorem does not assert that every such term survives the other eliminations in K. The graph can be computed locally: $m\le 2^j$ by reversing its negative trajectory, so $2^j<(3/2)^i y/(d-1)\le P(y)/3$, and for given i and j there is only one possible m modulo $2^j$. The grade membership test of [LEADING](leading.py) terminates by the remaining-even-budget bound.

**Claim.** Every kept edge is a genuine positive merger. Its two inputs $y-1,d-1$ agree after $i+j+r(m)$ and $r(m)$ steps respectively. If they converge, the total remaining numbers of even departures to the first visit to one differ by exactly j. Ordinary Collatz is equivalent to each of the following statements separately.

* There is no infinite path of kept edges.
* There is no infinite path in the partial function taking the last kept edge (largest j).

The graph has no false positive infinite paths. The compression can skip over several odd runs without knowing any labels.

## 2. Identification on a single ordinary trajectory

Write $U(w)=3w/2$. In the shifted state $w=s+1$ the positive shortcut applies U at even w and $w\mapsto(w+1)/2$ at odd w. Negative inputs for T are governed by $T(-m)=-S_-(m)$.

In (1) the first i ordinary departures are odd. We arrive at
$$
                         U^i y-1=2^j d-m .
$$
The right side is congruent to $-m$ modulo $2^{j+r}$, where $r=r(m)$. The next $j+r$ parity bits therefore agree with those of $-m$. Their common affine multiplier is $3^r/2^{j+r}$, giving the endpoint $U^r d-1$. This is exactly the endpoint of r odd departures from $d-1$. It is at least three, so neither segment has seen 1. This proves the merger and even-count assertions.

After the j-th even departure on the ordinary trajectory from $y-1$, write $w_j$ for the shifted state and $a_j$ for the number of odd departures so far. Put $w_0=y,\ a_0=0$, and define
$$
          t_j=v_3(w_j),\qquad d_j=(2/3)^{t_j}w_j,\qquad q_j=a_j-t_j .
$$
These are defined for all j, since each run of consecutive odd departures from a positive integer is finite. The trajectory from $d_j-1$ meets this one by $t_j$ odd departures.

The last step of the negative first visit is even. Consequently (1) forces
$$
                       r(m)=t_j,\qquad i=q_j,\qquad d=d_j .          \tag{2}
$$
Here we used $3\nmid d$ and the particular endpoint just found. This proves uniqueness at each grade. Conversely (1) occurs at j if and only if
$$
              1\le q_j\le v_2(y),\qquad d_j\in\mathcal B_* .           \tag{3}
$$
To prove sufficiency take $i=q_j,\ d=d_j,\ m=1+2^j d-U^i y$. After the first i odd departures the next segment ending just after the j-th even departure has j even and $t_j$ odd steps. As $2^{t_j}\mid d$, subtracting $2^j d$ from its initial value preserves all these parities, taking its endpoint to $-1$. Its new start $-m$ must be negative. Its first hit of $-1$ is at the end because that step is even and $-1$ is odd and fixed. This gives $m\in P_j$ with $r(m)=t_j$, proving (3).

## 3. Why taking the largest grade suffices

On a trajectory missing one, $q_j\to\infty$. Indeed $w_j\le (3/2)^{a_j}y$ since the other operation never increases w, and $t_j\le\log_3 w_j$ while $a_j\to\infty$. If $d_j$ is odd then $t_j=0$ and the next departure is even, so $q_{j+1}\le q_j$. Thus at every strict future minimum, meaning $q_k>q_j$ for all $k>j$, $d_j$ is even. It is prime to three by construction, and cannot equal 2 on a failing trajectory.

If there is a failure, let $y-1$ be the least positive one. Then $y\in\mathcal B_*$, since the start must be odd, and if $3\mid y$ then $2y/3-1$ is a smaller positive predecessor. Also $d_j\ge y$ by the merger at $w_j$. Expanding the two shifted operations gives
$$
        d_j=(3/2)^{q_j}2^{-j}y+
               \sum_{b=1}^j (3/2)^{q_j-a_b} 2^{b-j-1}.
$$
If $q_j\le0$ at any $j>0$, then $d_j\le 2^{-j}y+1-2^{-j}<y$. Hence zero is a strict future minimum.

Now start from any failure with this last property. The least $q_j$ over $j>0$ is positive and at most $v_2(y)$ by testing $j=1$. Its last occurrence is a strict future minimum, so there is a kept edge by (3). Let J be the largest kept grade. Then J is a strict future minimum too. Otherwise the last occurrence of the minimum beyond J gives another edge by (3). Starting afresh at $d_J-1$ first makes $t_J$ odd departures to the old shifted state $w_J$. Its new adjusted counts after k even departures are therefore $q_{J+k}-q_J$. They are all positive for $k>0$. The maximal-grade rule continues indefinitely.

Conversely every infinite path implies failure by the strict decrease of the even count to 1 along any converging path. This completes both equivalences.
## 4. The size of the discarded choices

We prove first that
$$
                   \frac{2^j}{(3/2)^{r(m)}}\ge\frac{128}9
                \quad(m\in P_j,\ r(m)\ge2).                          \tag{4}
$$
Equality occurs at 15. The only finite calculation on integer dynamics here uses starts below $2^{17}$ on the **negative** side.

Fix such an m without the size restriction, and let $\mathcal E$ consist of all its departures before first visiting 1. They are distinct. Writing $r=r(m)$, we have
$$
        \frac{2^j}{(3/2)^r}=
                    m\prod_{\substack{s\in\mathcal E\\s\ {\rm odd}}}
                                 (1-1/(3s)).
$$
We bound the log loss by $\sum_{s\in\mathcal E,\ s\ {\rm odd}}1/(3s-1)$. For odd $3\le s<2^{40}$ this is at most $(1+39\log 2)/6$ by the harmonic sum.

For each $h\ge40$ consider the starts in $\mathcal E\cap[2^h,2^{h+1})$. They have distinct images under $S_-^h$. Indeed a start of this size needs at least h steps to reach one because no step reduces a value above one by more than a factor of two. Group by the number b of odd departures in those h steps. There are at most $\binom hb$ starts in this group by the parity dictionary on a period of length $2^h$, which holds equally for $S_-$ since its odd multiplier has odd numerator. Their images are positive and below $2\cdot3^b$ by the negative affine correction. Thus their total reciprocal sum over all groups is bounded by
$$
                        R_h=2^{-h}\sum_{b=0}^h
                              \min\left(\binom hb,2\cdot3^b\right).
$$
The exact partial sum for $40\le h<500$ is below $10.95$. For the tail split at $b=3h/5$. The smaller b give at most $3(3^{3/5}/2)^h$ by a geometric sum. The larger b give at most $((5/4)(2/3)^{3/5})^h$ by the binomial moment at $3/2$. Both bases are below $0.981$, giving total $\sum_{h\ge40} R_h<11$. Hence the entire log loss is at most
$$
               \frac{1+39\log2}{6}+\frac{11}{3-2^{-40}}<8.5 .
$$
Since $\exp(8.5)<5000$, this gives (4) at $m\ge2^{17}$. For smaller m, first visits and repetitions are checked directly with integer arithmetic in [mergers.py](mergers.py).

Suppose now that $y,d\in\mathcal B_*$ satisfy all the arithmetic conditions of (1) except that $r(m)>v_2(d)$. Then $r(m)\ge2$. Put $n=(3/2)^i y$. We have $n=2^j d-m+1>2^j(d-1)$, and therefore
$$
    \frac{P(d)}{P(y)}
        = (3/2)^{v_2(d)+i-v_2(y)}2^{-j}
                       \left(1+\frac{m-1}{n}\right)
        <\frac23\cdot\frac9{128}\cdot\frac43=\frac1{16}.
$$
This estimate separates single eliminations. Arbitrary chains of elimination through multiples of three have additional shifts, and a product alternating decreasing and increasing edges need not decrease. The graph equivalence in §§1–3 does not require (4).
## Replay

Run [mergers.py](mergers.py) under Python 3.10 or later. It checks the dyadic estimate and all negative starts below $2^{17}$, with 43,299 first visits using at least two odd departures. It compares (1) with (2)–(3) through $y=20000$, including 8,846 kept and 637 discarded choices.
