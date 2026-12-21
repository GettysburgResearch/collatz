# Compiling a polynomial list of conditional exchanges

**PROPOSED.** This gives a reconstruction of the controlled exchange in [Stérin's 19 December post](https://tristan.st/blog/computing_with_collatz_2), [draft, Proposition 1](https://tristan.st/computing_with_collatz_2/collatz_logspace.pdf). Credit for the moving affine records, the exact switch, separation of the selected pair, and simultaneous absorption of the copies belongs to that draft, attributed there to GPT-6.3-Astra. Here the common continuation is never rescaled by a power of three. We bound a canonical history's additive errors in the same random block that merges copies, eliminating a separate hold. We also obtain explicit separation of the exponents of successive programmable terms.

The two inputs to this argument are [directional steering](../logspace_audit/STEERING.md) and [pair absorption](../logspace_audit/PAIR.md). All statements use $T(x)=(3^e x+e)/2$ with $e=x\bmod 2$. During the construction we evaluate finite prefixes in $\mathbb Z[1/3]$, where $e$ is the residue modulo two. Taking a sufficiently precise ordinary positive representative at the end implements the same finite branches.

## 1. Statement

There are $m$ ordered slots, initially containing the labels $0,\ldots,m-1$. Fix a list of $g\ge1$ neighboring slot pairs, repeated pairs allowed. For each pair a bit specifies whether to exchange its two occupants. Take $w$ sufficiently large with $w\ge\max(2m,g)$. All polynomial bounds below have absolute exponents.

There are positive integers $U=w^{O(1)}$, $D=U^{11}$, $F=U^{14}$ and a clock $K=g(F+O(U^{12}))$. For a free continuation $H_K$, pack the initial common variable as
$$
 H_0=C+\sum_{j=1}^g 2^{t_j}3^{-a_j}\epsilon_j+2^K H_K.                 \tag{1}
$$
Here $C\in\mathbb Z[1/3]$, $t_j$ counts steps before the $j$th programmable block, and $a_j\ge0$. Each $\epsilon_j$ is either the requested bit or its complement, chosen separately for the position. The times, exponents, orientation choices and $C$ are independent of the bit settings. All constants in the formula have polynomial binary description. For every input label $i$, if it finishes in slot $l$ then
$$
 T^K(3^{iD}H_0)=b_l+3^{A_l}H_K,\qquad Q_K(3^{iD}H_0)=A_l-iD,          \tag{2}
$$
where $Q_K$ counts odd departures. The $b_l\in\mathbb Z[1/3]$ and nonnegative integral $A_l$ are independent of the bits. They satisfy
$$
 |A_l-K/2-lD|\le U,\qquad
 b_j-3^{A_j-A_i}b_i\in\mathbb Z\quad(i<j).
$$
In particular the final exponents strictly increase. Successive programmable terms satisfy
$$
 t_{j+1}-t_j=F+O(U^{12}),\qquad
 a_{j+1}-a_j=F/2+O(U^{12}).                                             \tag{3}
$$
Hence $a_{j+1}>a_j$ and $(a_{j+1}-a_j)\log_2 3\le t_{j+1}-t_j-4$. The statement concerns nonuniform advice. We prove existence of the choices for each fixed list.

## 2. Bookkeeping and scales

After $t$ steps each slot has a record $X=b+3^aH$. For a block of $k$ steps substitute $H=r+2^kH'$ for $r\in\mathbb Z[1/3]$. The first $k$ branch choices are fixed on each record. Indeed a difference divisible by $2^k$ loses at most one factor two at each step. With $u$ odd departures,
$$
 2^kT^k(X)=3^u X+G,\quad 0\le G\le3^k-2^k,\qquad
 X'=T^k(b+3^a r)+3^{a+u}H'.
$$
The bound follows by appending even or odd branches. The **position** is $p=a-t/2$ and changes by $u-k/2$. Only positions are centered. The actual exponent $a$ never decreases along a record.

At the start and end of each gate the records are the same in slot order for every history. For any two records in a single history, write $X,Y$ in increasing order of exponent, with gap $d\ge0$. Then
$$
 Y=3^d X+c,\qquad c=B_Y-3^d B_X\in\mathbb Z,                           \tag{4}
$$
where the $B$'s are the additive contributions $G/2^t$ measured from time zero. The dependence on $H_0$ cancels by the exponent counts and the initial forms. The difference is both a dyadic rational and in $\mathbb Z[1/3]$, proving integrality. To bound $c$ for a common slot list, it suffices to track $B$ on one fixed history, say all preceding switch digits zero.

Choose an even length $L=w^{O(1)}$ provided by the steering lemma. We use just the following consequence. With at most $w$ records of exponents bounded by a fixed power of $w$, separated by more than $L$, for each vector $v$ there is a common $L$-bit choice with position increment vector $z$ satisfying
$$
 v\cdot z\le-\|v\|_2,\qquad |z_i|\le L/10.
$$
Apply the lemma to the negative direction, using $\sqrt L/16\ge1$ and $3\sqrt{L\log w}\le L/10$. At $v=0$ choose any direction.

Take $U$ a sufficiently large fixed power of $w$, with $U\ge(w L)^{10}$. Use the additional scales
$$
 R=U^2,\qquad A=U^8,\qquad D=U^{11},\qquad B=U^{12},\qquad F=U^{14}.
$$
All estimates hold for sufficiently large $w$. Choose the power defining $L$ first. All subsequent exponents are at most $O(wF+wD)$ by the costs below. Thus one fixed polynomial bound in the steering lemma suffices throughout the induction, including partial gates.

### Tracking target positions

For $m$ distinct records move their target vector by at most $1/4$ in Euclidean distance per block, keeping target separations at least $R$. Start on the targets or within Euclidean distance $U$. At each block choose the direction $v$ equal to current positions minus current targets. If the target motion is $\eta$, the next squared error is bounded by
$$
 \|v+z-\eta\|^2\le \|v\|^2-\|v\|+10w L^2.
$$
The bound $\|v\|\le U$ is preserved. For example the maximum of the right side as a function of $\|v\|\in[0,U]$ is at an endpoint. The separations are at least $R-2U>L$, so all block choices are valid. A linear interpolation between ordered vectors with gaps at least $R$ has this separation throughout. It takes at most $\lceil4\|\text{change}\|_2\rceil$ blocks.

## 3. Bringing two neighbors together

At a gate boundary suppose $\|(p_i-iD)_i\|_2\le U$ and every $B_i$ in the fixed history is at most $2^{2L}+2F^2$. This holds initially. Move just the two selected target positions from $iD,(i+1)D$ to the two points at distance $R$ on either side of their midpoint. The other targets remain at their old grid points. Tracking costs $O(DL)=O(U^{12})$ steps. The selected exponent gap is $2R+O(U)$. All other separations are $\gg D$.

In each tracking block the additive contribution updates by
$$
 B'_i\le (3^{0.6}/2)^L B_i+(3/2)^L.
$$
Since $3^3<2^5$, this preserves the stated boundary bound. Hence (4) for the selected pair has $\log_2(2+|c|)=O(R)$.

Here are exact rules to convert the pair to two equal-exponent records differing by one. Let $x,y$ be the parities of $X,Y$ in (4). We may choose $x$ freely using one bit of $H$, and $y=x+c\bmod2$. Before reordering, whenever $d'=d+y-x\ge0$,
$$
 c'=(3^y c+y-3^{d'}x)/2.
$$
For $d>0$ do the following.

* If $c=0$, take $x=y=1$ to make it nonzero.
* While $c$ is nonzero even, take $x=y=0$ to halve it.
* At odd $c$, take $x=1,y=0$ to decrease $d$ by one. In the single dangerous case $(d,c)=(1,1)$, take instead the path $(1,1)\to(2,2)\to(2,1)\to(1,-1)\to(0,-1)$.

Throughout, $|c|$ stays bounded by the maximum of its initial magnitude and $3^{d_{\rm initial}+1}$. Each level costs $O(R)$ steps. At $d=0$ orient to $c>0$, halving even $c$ as before. For odd $c>1$ take $x=1,y=0$ and exchange orientation. This gives $(1,(1-3c)/2)$. Strip powers of two from its negative offset, then take $x=1,y=0$ in the new orientation to reach a tie of absolute offset at most $(3c+1)/4<c$. This costs $O(R^2)$ steps in total, since each odd reduction for $c\ge3$ has ratio at most $5/6$. No other slot can have collided with these two, since each other exponent gap changes by at most one per step and $R^2=o(D)$.

## 4. The programmable seven steps

The selected pair is now $b+3^a H,b+1+3^a H$ in order of offset. Take
$$
             H=(74+\epsilon-b)3^{-a}+2^7 H'.
$$
For starts $74,75,76$ the seventh outputs are $17,16,17$ and each itinerary has three odd departures. Thus the two outputs are $16+3^{a+3}H',17+3^{a+3}H'$ in one order or the other. Choose $\epsilon$ to realize the requested permutation, accounting for the known orientation. The two output forms are independent of the switch bit.

Give the lower offset the lower slot index. In the pair $(0,1)$ of gap and offset, two steps choosing $x=0$ give $(1,2)$ and then $(1,1)$. Repeating increments the gap until $(R,1)$ is reached. This costs $2R$ steps and gives the desired order of the selected slots. For every other slot retain both records from the two settings. At the instant before the seven steps their input difference was exactly $3^{a_i-a}$, with $|a_i-a|=O(wD)$. Their current exponent gap is at most $7+2R$. Distinct groups other than the selected pair remain separated by $\gg D$.

## 5. Separating the selected pair and controlling the copies

Raise the target selected gap from $R$ to $A$ by at most $1/4$ per block. This takes $O(AL)=o(D)$ steps. Denote the actual selected gap minus its target by $f$. In every other slot let $d_i$ be the signed exponent difference between the copies, and $g_i=d_i-\operatorname{clamp}(d_i,-4R,4R)$ its signed excess beyond the interval. Use the score
$$
                 V=f^2+\sum_i g_i^2 .
$$
Initially $V=0$. At a block include the selected pair and both copies in every slot with $g_i\ne0$. Their exponent separations exceed $L$ whenever $\sqrt V\le U$. Indeed the selected gap is at least $R-U$, the included copy gaps exceed $4R$, and the other gaps between groups remain $\gg D$ by the step budget. There are at most $2m\le w$ records.

For each included difference use weights $(f,-f)$ or $(g_i,-g_i)$, ordered to match its sign convention. The total squared norm is $2V$. Use steering on this vector. Bounding each new squared distance to the interval by the squared distance to its previous nearest point gives
$$
 V_{\rm next}\le V-2\sqrt{2V}+\tfrac12\sqrt V+10wL^2.
$$
Each omitted pair contributes at most $L^2$ to the quadratic bound and zero to the linear term. The middle positive term accounts for motion of the selected target. The score therefore stays at most $U^2$ by the same endpoint argument as before. At the end the selected gap is $A+O(U)$ and each copy gap at most $4R+U$.

## 6. One common block to absorb the copies

Sample $F$ independent fair bits of the shared continuation, then keep one successful setting. The marginal odd count of each record in a fresh length-$l$ block is binomial $(l,1/2)$ since the slope of the next unread digit is always odd. This holds on either switch setting. All events below use the same sampled bits.

First expose $B$ of the $F$ bits. With probability $1-o(1)$ all odd counts in these $B$ steps differ from $B/2$ by at most $U^{25/4}$ by Hoeffding and a union bound. Fix this prefix. Consider one untouched slot, with its two copies indexed so that the flip from the first to the second changed the input **at the beginning of the seven-step switch** by $\delta=\pm3^{a_i-a}$. Reorder as needed so their odd counts from that instant up to the cut are $q_1\ge q_0$, respectively for the second and the first. The gap is $s=q_1-q_0=O(U^{25/4})$, including the pre-exposure gap. Write $l=B+O(R+AL)$ for the common length since the switch began. At the cut their values satisfy
$$
    Y-3^s X=d=2^{-l}(3^{q_1}\delta+G_1-3^sG_0).                        \tag{5}
$$
Here $G_i$ are the integer affine numerators for the corresponding words. The difference $\delta$ is independent of the remaining digits, as all substitutions after the switch are shared. We have $q_1\ge B/3$ and $|a_i-a|=O(wD)=o(B)$. Thus $3^{q_1}\delta$ is an ordinary integer. The right side is dyadic and the left side belongs to $\mathbb Z[1/3]$, so $d$ is integral. Its log magnitude $\log(2+|d|)$ is $O(B)$ by the numerator bound.

The lower record is uniform in the remaining binary digits. Apply the pair estimate (P) conditionally with initial gap $s$ and displacement $d$. Its failure probability at time $F-B$ is
$$
 O\left(\frac{1+U^{25/4}+\sqrt B}{\sqrt{F-B}}\right)=O(U^{-3/4}).
$$
There are at most $w$ such pairs, so the probability they all absorb tends to one. Equality of state and exponent means equality of the entire affine records in the unread variable. In particular this is exact for every suffix, including the choices for later gates. No probabilistic independence across slots is required.

Separately, with probability $1-o(1)$ every odd count during the entire $F$ steps differs from $F/2$ by at most $U^{15/2}$. All intergroup gaps remain positive at the end, with the selected gap at least $A/2$, since $U^{15/2}=o(A)$. This suffices even if their positions changed order during the block. An irreversible coalescence would also be visible at the end.

We must additionally keep the additive contributions in (4) under control for the next gate. Follow each slot in the fixed history. Before the random block there were at most $O(U^{12})$ steps since the gate boundary, so $\log_2(2+B_i)=O(U^{12})$ even with maximal growth. Its multiplier over the fair block is at most $3^{0.6F}/2^F$ on the preceding count event, making its carried contribution smaller than one. Starting the additive term at zero just for this block, its expectation is $F/4$. Indeed with a fresh fair branch $e$, the recursion $b'=(3^e b+e)/2$ has conditional expectation $b+1/4$. By Markov and the union bound, with probability $1-o(1)$ every such new term is at most $F^2$. The end contributions are then at most $1+F^2$. Intersect these events with absorption and the two count events to obtain a single admissible word of $F$ bits.

## 7. Restoration and packing

The slot list is now shared by both settings. The actual position vector is ordered with gaps at least $A/2$, and its displacement from the original grid has norm $O(\sqrt w D)$. Indeed the approach cost can be charged to its tracked target motion, normalization moves each position by $O(R^2)$, separation costs $O(AL)=o(D)$, and the chosen random block moves each position by at most $U^{15/2}$. Interpolate from these actual positions to the original grid with the tracking procedure. This takes $O(\sqrt w DL)=O(U^{12})$ steps, maintains the additive bound from Section 3 and gives the next gate boundary. Induction over the gates proves the cost and position bounds. Empty tracking segments are allowed.

Every block used a substitution $H=r+2^kH'$. Outside the seven programmable steps its $r$ is fixed. Taking ordinary representatives on all common blocks, and the explicit rational term in Section 4 on each switch, gives (1) by substitution. At gate boundaries the entire ordered list is independent of all previous bits, so every later choice of constants depends only on the prescribed list. This argument does not require computing the previous permutation. The denominators of the rational residues divide three to a polynomial power. For an explicit size bound, each update is $b'=(3^u(b+3^a r)+G)/2^k$. At a switch $r=(74+\epsilon-b_{\rm sel})3^{-a_{\rm sel}}$. The maximum exponent in the denominators increases by at most $O(K+wD)$ per switch, and the maximum logarithmic real magnitude grows by at most $O(K+wD+1)$ per block. Over at most $K$ blocks these are polynomial bounds. Equation (2) follows by counting exponent increments. The terminal integrality follows from (4).

Immediately before the $j$th seven-step substitution, the selected pair has the common exponent $a_j$. Its centered position differs from the corresponding grid index times $D$ by $O(D)$, by tracking and the $O(R^2)$ normalization cost. Thus $a_j-t_j/2=O(wD)=O(U^{12})$. There is one block of length $F$ between switches, plus $O(U^{12})$ other steps. This proves (3), completing the construction.

The argument simulates a finite list with adjustable seed digits. None of its selection steps supplies fresh bits to a fixed positive orbit after its seed has been chosen.
