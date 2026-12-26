# Two parity branches suffice when the multiplier is part of the input

**PROPOSED, 26 December 2026.** This note and [LengthSelector](LengthSelector.md) build on [Mo Li, *P-complete prediction for one-dimensional generalized Collatz maps*, §§2–4](https://hexagonmath.org/pdf/2612.06924v1), dated 23 December 2026. Li uses three formulas chosen modulo four, one varying addend and a unary prediction time. We reuse the circuit placement and collision argument, explained below. Here we use exactly two formulas chosen by parity, vary only the multiplier, keep the odd addend equal to **one**, and query at the binary length of the launch. The argument relies on an implicit choice of the multiplier, with a parallel formula for constructing it.

## 1. Result

Write $\ell(X)$ for binary length and use only positive ordinary integers. Define, for positive odd $A$,

$$
 T_A(x)=\begin{cases}x/2&x\ \text{even},\\(Ax+1)/2&x\ \text{odd}.\end{cases}
$$

Given binary $A,X$, deciding $T_A^{\ell(X)}(X)\bmod 2$ is P-complete under deterministic logspace many-one reductions. The constructed instances have $n=\ell(X)=7H+5$, $\ell(A)\le n+1$, and exactly two odd steps in each aligned seven-step block through time $7H$. The same result holds for a separately supplied unary horizon. For any fixed rational $0<\epsilon<1$, we may require

$$
                   A\equiv3\pmod{2^{\lceil n^{1-\epsilon}\rceil}} .
$$

In particular the ordinary shortcut and the instance map agree on at least the first $\lceil n^{1-\epsilon}\rceil$ departure bits **for every starting integer**. Agreement follows by induction, losing at most one binary digit per step while the two parities agree. Section 6 shows that one can arrange that $A$ depends only on the input size of the source problem.

On general inputs the bit length grows by at most $O(1+\ell(A))$ per iteration. Consequently both decision problems belong to P. The claim for the congruence restriction means that the reduction lands in it. It can also be enforced as part of the language, using ordinary integer powering to test the ceiling.

**Scope.** This is a family of maps. $A$ is fixed through each orbit. The proof gives no P-hardness for $A=3$, no descent assertion for this family and no claim that $A$ is close to 3 in real magnitude. The companion treats the two simultaneous deadlines in a different family.

## 2. Routing the circuit

Start from topologically ordered circuit value using Boolean sources, unary NOT and binary NOR with distinct parents. This version of the standard P-complete circuit value problem follows by constant gate replacement and merging duplicate inputs of the same NOR. Append two NOT gates to leave a unary output gate while preserving the answer. Normalize every fan-out greater than one by replacing copies with a chain of splits. A split sends the same signal to two unary NOT gates, then negates each again. Deliver the first restored value to its consumer, and split the second for the remaining consumers if necessary. Thus each vertex with two children has two unary children of equal value. Put copies immediately after their producer, ordered by rank of consumer. A logspace transducer can count uses, compute ranks and reindex by rescanning the circuit. The output remains last and has one parent.

Use a set of strictly increasing integer labels $a_i$ with unique sums of three labels up to order, allowing repetitions. For $g$ vertices numbered from 0 through $g-1$ one choice is

$$
                 a_i=i+Li^2+L^2i^3,\qquad L=3g^3+1.
$$

No carries occur in a triple sum in radix $L$. The first three power sums determine the multiset by Newton's identities. Two-term uniqueness follows by adjoining a common label.

Multiply the labels by an even integer $b\ge4$ and translate together so the last one is at $H\equiv63\bmod64$ with all locations nonnegative. For example take $H=64\lceil(ba_{g-1}+1)/64\rceil-1$. Write $t_i$ for these slots. All are odd. Define $D$ to contain the delay $t_k-t_j$ for each wire from $j$ to $k$. The delays are distinct by two-term uniqueness. In all formulas $D$ is nonempty since the final gate has a parent.

A true vertex broadcasts one pulse to every delay. At a vertex, $t_i+t_k=t_l+t_j$ and $j\ne k$ force $i=j,k=l$, giving exactly the true incoming wires. At an unused slot, two arrivals require

$$
                   t_i+t_k+t_{j'}=t_{i'}+t_{k'}+t_j.
$$

Here $j\ne i$ or else the slot would be a vertex, and $j\ne k$. Triple uniqueness gives $j'=j$ and $\{i,k\}=\{i',k'\}$ with multiplicity. There are at most two possible arrivals. If there are two, the senders are the two children of $j$ and have equal truth values. Mark the unused locations $t_i+t_k-t_j$ of these sibling pairs. Ordinary unused slots see zero or one pulse. Marked slots see zero or two. An unused slot never broadcasts. The hypothetical final gate is observed without broadcasting. This placement is the part borrowed from Li.

## 3. A two-odd-step slot

Put $q=128/A^2$. In this argument an odd denominator is invertible modulo every power of two. A prescribed pair of odd positions $0\le r<s<7$, counted from zero, has offset

$$
             p(r,s)=2^r A+2^s,\qquad
             T_A^7(x)=(A^2x+p(r,s))/128 .
$$

Its input condition is exactly $A^2x+p(r,s)\equiv0\bmod128$. Necessity follows by iteration and sufficiency by uniqueness of the residue for each parity word. Indeed lifting the initial value by $2^j$ preserves $j$ departures and adds an odd amount to the resulting state. This proves the residue property by induction.

Use the following offsets.

| Name | Odd positions | Offset |
|---|---|---|
| $p_0$ | 0, 1 | $A+2$ |
| $p_1$ | 2, 3 | $4A+8$ |
| $p_2$ | 0, 5 | $A+32$ |

Let $w=p_2-p_1=3(8-A)$ and $S(q)=\sum_{d\in D}q^d$. Choose the multiplier to satisfy

$$
                   2(A-3)=(8-A)S(q) \pmod{2^{n+2}}.           \tag{1}
$$

The consequence we need is $p_0-2p_1+p_2=-wS(q)$ at this precision. In the scaled coordinate $Z=A^2x$, the update across a slot is $(Z+p)/q$. Use a digit $C$ with $z$ received pulses as $C-wz$. Set $C$ to the following values.

| Location | $C$ | $z$ |
|---|---|---|
| Vertex | $w-p_1$ | 0, 1 or 2 |
| Ordinary unused | $-p_1$ | 0 or 1 |
| Paired unused | $-2p_1$ | 0 or 2 |

A false input source is initialized with one pulse. A true one has none. This convention is implemented in the launch, without evaluating inner gates.

At a vertex with $z=1,2$, the offset $p_z$ cancels the digit exactly. With $z=0$, adding $p_0$ gives $-wS(q)$, divisible by 128 and broadcasting exactly the required pulses after division by $q$. At ordinary unused slots use $p_1,p_2$ respectively. At paired unused slots use $2p_1,2p_2$ respectively, valid because shifting the two odd positions one place still fits in the slot. Thus no unused slot fires. Every step is an ordinary parity-based iteration with the *same* $A$.

Sum the initial digits at $j=0,\ldots,H-1$, including the false-source adjustments, as $\sum q^j C_j$. Use zero at the output slot $H$. Let $R$ be its quotient by $A^2$ modulo $2^{n+1}$. For a launch $X=R+2^{7H}k$ the first $H$ slots follow the circuit. This is an induction on the remaining digit sum modulo $2^{7(H-j)+6}$, with the scaled high lift carried along. Each division by $q$ loses seven bits. Terms strictly past $H$ vanish at final precision. Writing $z\in\{0,1\}$ for the last gate's incoming count, we get

$$
                  T_A^{7H}(X)\equiv A^{2H} k-(w/A^2)z
                                      \pmod {64}.             \tag{2}
$$

In particular no unknown high part of the launch is computed using a circuit answer.

## 4. The actual binary-length deadline

Let $d=\min D$. Section 5 gives $v_2(A-3)=7d-1$, so at this precision $A$ is 3. Since $H\equiv63\bmod64$, the two coefficients in (2) are $57$ and $23$ modulo 64. Over the next five steps parity at the final date is exactly the ordinary five-step parity tested on that residue. The following are all the residues of $k$ modulo 64 for which the parity is 1 at $57k$ and 0 at $57k-23$.

$$
       1,3,4,8,10,12,20,21,22,26,29,31,32,34,38,39,48,51,55 .
$$

Their largest cyclic gap is 10. Write $r=R\bmod 2^{7H}$. Test the 16 possibilities $X=r+c2^{7H}$ with $16\le c<32$. They give 16 consecutive values of $k=c-\lfloor R/2^{7H}\rfloor$. One works for **both** possible answers of the final gate. Each launch has exactly $7H+5$ bits. This completes the reduction subject to constructing $A$.

## 5. Solving for the multiplier without evaluating the circuit

One may iterate $A\mapsto 3+(8-A) S(128/A^2)/2$ on odd integers modulo $2^{n+1}$, computing $S$ with one extra digit. The map preserves oddness and improves a congruence by at least $7d-1$ digits. Hence it has a unique fixed residue, which satisfies (1). Since the smallest delay occurs exactly once, the valuation of $S$ is $7d$, giving $v_2(A-3)=7d-1$ even on the least positive representative. Sequential iteration alone does not show that the reduction is in logspace.

Here is a parallel formula. Write $P(u)=\sum_{d\in D} 2^{d-1}u^d$ and $f(u)=(3+8P(u))/(1+P(u))$. Then (1) holds exactly in the ring of 2-adic integers at $A=f(u)$, $u=64 f(u)^{-2}$. In formal power series let $u=t f(u)^{-2}$. Both $f$ and $f^{-2}$ have 2-integral coefficients, so $u(t)$ and $f(u(t))$ do as well, recursively. Evaluating at $t=64$ converges. The Lagrange inversion formula gives

$$
 A=3+\sum_{j\ge1} \frac{5\,64^j}{j}
 [u^{j-1}]\, P'(u)(1+P(u))^{2j-2}(3+8P(u))^{-2j}.          \tag{3}
$$

Terms with $6j\ge n+1$ vanish by integrality of the coefficient before multiplication by $64^j$. For a completely finite calculation, expand the positive and negative binomial powers. For $a,b\ge0$, $a+b\le j-1$, the term inside the sum becomes

$$
  \frac{5\,64^j {2j-2\choose a}{2j+b-1\choose b}(-8)^b}
       {(a+b+1)3^{2j+b}}\,[u^j]P(u)^{a+b+1}.
$$

This follows from differentiation of a power of $P$. Cancel powers of two in the denominator against $64^j$. All other denominators are odd. A reciprocal of an odd $d'$ modulo $2^m$ is the finite geometric sum of $(1-d')^i$ through $i=m-1$.

There are polynomially many terms. Extract coefficients of $P^l$ by packing the nonnegative coefficients in a power-of-two radix larger than $P(1)^l$, raising the packed integer to the $l$th power and extracting a digit. For example $2^{(n+2)^3}$ suffices throughout. Every integer used in these operations has polynomial bit length. Binomial coefficients follow from factorials and exact division. The same arithmetic handles the initial digit sum. All are constant layers of uniform threshold arithmetic by [Hesse, Allender and Barrington](https://doi.org/10.1016/S0022-0000(02)00025-9). Evaluating such circuits requires logarithmic space. The topology and slot indices are logspace computable, and logspace functions are closed under composition. This supplies a deterministic logspace reduction. Formula (3) is used to construct the map parameters only. The orbit is on positive integers.

## 6. How much of the multiplier can be held fixed?

Take $b=4(g+1)^c$ in the slot construction. Then $H=O((g+1)^{c+9})$ and $\min D\ge b$. Choosing an integer $c$ with $c>(1-\epsilon)(c+9)$ proves the promised low-digit bound. A constant padding handles finitely many small sizes.

For an assignment-only version, use any fixed deterministic polynomial-time machine deciding a P-complete language, unroll it for its polynomial clock on inputs of length $m$ and use a fixed layout at each size. One can use a single tape and a constant Boolean circuit per cell to compute the next cell from its neighbors, including a head-state marker. Put the decision at the origin by a return sweep and freeze. The cell layout, wires, number of gates and normalization then depend only on $m$. Only source bits vary. Thus $A$ depends only on $m$, even if the original P-complete language allowed variable circuit descriptions. This argument does **not** fix $A$ across all lengths.

## 7. Checks and the gap at 3

[check_broadcast.py](check_broadcast.py) checks the deadline table, compares the Lagrange expansion with the fixed point at three small delay sets modulo $2^{192}$, and runs the two-branch orbits on 14 ordinary integers, through 1,342 input bits. The small pilots use shorter checked triple-sum labels. These checks do not certify the general reduction.

For $A=3$ exactly the second difference of the offsets is zero. The true gate then emits no signal at all. The congruence guarantee postpones the first possible distinction from ordinary Collatz, but does not remove this missing signal. The companion [LengthSelector](LengthSelector.md) concerns a different extension of the same source.


### Additional regression in the script

The B test in the script also keeps a shorter, earlier variant of [LengthSelector](LengthSelector.md). It uses Li's five-step offsets at one odd position and has $B\equiv-1\bmod16$. It has weaker low-digit agreement. Here $q=32/3$ and $B=2^{n+11}+((-1-16\sum_{d\in D}q^{d-1})\bmod 2^n)$ with $n=5H+8$. The first step uses the exceptional branch. The five-step slot patterns and a terminal seven-step test follow it. The precompensated forced firings on even slots work just as in the nine-step proof, with a necessary extra cancellation at $H+1$. In this variant pulses one slot past $H$ still contribute to the final residue modulo 256. They come from the forced even slots, so the compensating count is $|D|$. Omitting this term failed the small tests. The 22 B examples are regression checks only. The main simultaneous two-deadline theorem uses the nine-step construction.
