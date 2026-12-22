# One even departure admits one binary gate

**PROPOSED, with a small finite check.** Compare [Delay](Delay.md), where every slot has one odd departure. Here each slot has one **even** departure, at a position $a$ numbered from 0. We require a common width $k\ge8$ and use $T(2x)=x,\ T(2x+1)=3x+2$.

Suppose the launch is affine in independent input bits modulo the power of two covering the trace. On every assignment, let the first $n$ slots have exactly one even step each.

1. Each whole slot trace depends on at most two raw bits. If a slot depends on two, every later slot depends on the very same two. There is at most one pair of raw variables available to genuinely binary gates anywhere in the trace.
2. This is sharp. For any such $k$ and any finite number of slots there is an affine launch with direct AND and XOR readings in the first slot and with the two variables still controlling every subsequent slot, after choosing input polarities and allowing complementation of the readings.
3. For stationary exact offset identities on every finite history, with arbitrary integer offsets, a nonconstant response is possible only from the current letter. No previously arrived raw bit can affect a slot.

The conclusions concern this fixed count and direct observations. Allowing other parity patterns or decoding many readings by an external computation goes beyond these statements.

## 1. Slot corrections and two possible carries

Write $N=2^k,\ Q=3^{k-1}$ and $u_j=(2/3)^j$. A slot with even step $a$ satisfies

$$
                  NT^k(z)=Qz+C_a,\qquad C_a=Q-N+Q u_a.
$$

This follows by composing the $a$ odd steps, one even step and $k-1-a$ odd steps. Conversely the congruence $Qz+C_a\equiv0\bmod N$ forces the indicated trace, since every prescribed parity word occurs on exactly one residue class modulo $N$. The latter property follows by successively lifting through one more bit, which toggles the next parity while leaving all earlier ones fixed.

For four inputs $x,y,z,w$ with $x+y=z+w$ componentwise over the integers, take their signed correction sum $F_i$ with signs $+,+,-,-$ in slot $i$. As in [Delay §1](Delay.md),

$$
                  \sum_{i=0}^{n-1}N^iQ^{n-1-i} F_i\equiv0\bmod N^n.
$$

Consequently $h_0=0$, $h_{i+1}=(Qh_i+F_i)/N$ are integers, by removing successive base-$N$ digits from the congruence. The same conclusion holds for stationary offset identities, since the anchors also enter affinely.

We show that the only possible carries $h_i$ are $0,\pm1$. Write the positive and negative index pairs at a slot as unordered pairs. With carry zero they are identical unless, up to reversing the signs, they are

$$
                (k-3,k-3)\quad\text{versus}\quad(k-2,k-1).             \tag{1}
$$

This exceptional transition gives carry $+1$ with signs as displayed. With carry $+1$ the pairs must be

$$
                (k-2,k-2)\quad\text{versus}\quad(0,k-1),                \tag{2}
$$

and the new carry stays $+1$. Reverse the signs for $-1$.

Indeed the test for integrality is $h_i+u_a+u_b-u_c-u_d\equiv0\bmod N$. For $h_i=0$ cancel equal indices. Since $u_j$ has valuation $j$, the smallest remaining index $p$ must occur twice on the same side. Suppose that is the positive pair. Then $2u_p$ has valuation $p+1$, so the negative pair needs exactly one $p+1$ and a larger index. The other index must be $p+2$, because $2u_p-u_{p+1}=4u_p/3$. The remaining difference is $8u_p/9$, of valuation $p+3$. Thus $p=k-3$, and multiplication by $Q$ gives exactly $N$.

For $h_i=1$ reduce first modulo 256. One of $c,d$ must be zero. This is the only finite enumeration in the argument. The possible indices are $0,\ldots,8$ with 8 standing for every larger one. The following check tests the assertion.

~~~python
from itertools import combinations_with_replacement as pairs
u = [pow(2*pow(3, -1, 256), j, 256) for j in range(9)]
for a, b in pairs(range(9), 2):
    for c, d in pairs(range(1, 9), 2):
        assert (1+u[a]+u[b]-u[c]-u[d]) % 256
~~~

Cancel $u_0=1$. In $u_a+u_b\equiv u_d\bmod N$, different $a,b$ would force $d=\min(a,b)$ by valuation and leave a nonzero term. Equal $a=b$ force $d=a+1$. Now $2u_a-u_{a+1}=4u_a/3$ gives $a=k-2$ and again the numerator of the carry is exactly $N$. This proves (2) and completes the induction.

## 2. Why two inputs are the limit

Relabel the four distinguished indices as follows.

$$
   f(k-1)=0,\quad f(k-3)=1,\quad f(k-2)=2,\quad f(0)=4.
$$

Give every other index a distinct unused power of two larger than 4. In each of (1),(2) the two sums of labels agree over the integers. Thus in every slot the label as a function of the raw bits is affine, by zero mixed differences on all input squares.

A real affine function on bits with values among zero and powers of two can use at most two variables. Complement individual variables to make its nonzero coefficients positive. On a square involving two of them the minimum and maximum have the same sum as the two middle values. Binary expansion forces the middle values to coincide, the minimum to be zero and the maximum to be twice a middle value. A third active variable would give such a square with strictly positive minimum by setting that third variable to 1. This is impossible.

If two variables occur, the pair of middle values agrees on one diagonal and the other two values differ. The two unordered pairs of original indices on this square therefore differ. By §1 a nonzero carry is then forced or continued, and in every later slot the same square has unequal pairs by (2). In particular both variables still occur. This proves claim 1.

To attain the bound, on two bits $x,y$ put the positive pair of (1) at inputs $01,10$, and the negative pair at $00,11$ in the displayed order. Use (2) in every subsequent slot with the same order and signs. For each assignment choose the unique launch residue with the prescribed traces, namely

$$
                 X=-\sum_{i=0}^{n-1}N^i Q^{-i-1} C_{a_i}\pmod{N^n}.
$$

The signed sum of these four residues vanishes by the carry calculation. Therefore the four residues are those of an affine function of $x,y$. Choose positive representatives. In the first slot the complement of the parity at $k-3$ gives XOR, and the complement of the parity at $k-1$ gives AND. No intervention is made between slots.

## 3. Stationarity rules out a delayed response

Let $A_c,B_c$ be stationary anchors, $p_i$ the offset before raw bit $x_i$ and $J_c=QA_c-NB_c$. The update is

$$
                 Np_{i+1}=Qp_i+J_{x_i}+C_{a_i}.
$$

If $\Delta=J_1-J_0=0$ the entire trace is input-independent by reduction modulo $N$ and induction. Otherwise let $D$ be the largest integer with $N^D\mid\Delta$.

Change just $x_j$ from 0 to 1. No slot before $j+D$ changes its trace. Indeed, before any trace change the contribution to the recurrence numerator at $j+s$ is $Q^s\Delta/N^s$, divisible by $N$ for $s<D$. The correction is unique modulo $N$ because the traces give distinct residues. At $s=D$ a changed trace is forced, in every input context. Thus every slot $i\ge D$ uses its fresh variable $x_{i-D}$. It cannot use two variables, because §2 would preserve both in the next slot while a third variable would have to enter. Earlier slots are input-independent.

In particular the chosen flip causes no further trace changes after date $j+D$. If $r$ is its correction difference there, the recurrence on arbitrarily long continuations forces

$$
                           Q^D\Delta=-N^D r .
$$

Indeed after this date an offset difference propagates by the multiplier $Q/N$ forever, so integrality makes that difference zero. But for two distinct indices $a<b$ the valuation $v_3(C_a-C_b)=k-1-b$ is strictly less than $v_3(Q)$. Thus $D\ge1$ is impossible. This proves claim 3.


**The stationary conclusion also holds at every width $3\le k<8$.** Here is a direct replacement for the use of §2 in this case. The zero-carry computation (1) in §1 holds for every $k\ge3$. Put $d=-Q^D\Delta/N^D\bmod N$, which is nonzero. In every slot $i\ge D$, changing the fresh variable changes the correction by $d$ modulo $N$ in every context. The ordered index pair for this change has at most two possibilities. Indeed two different pairs for the same nonzero difference give the exceptional relation (1). Calling the three involved indices $p=k-3,j=k-2,l=k-1$, the two possibilities must be $(j,p),(p,l)$ or both reversed, allowing $j,l$ to exchange roles. There is no third pair since every pair has to share this same exceptional relation, and $d$ in the two-pair case equals $\pm 3\cdot 2^{k-3}$ modulo $N$, distinct from its negative.

If the fresh-variable pair at some slot varies with an earlier bit, choose a square in those two coordinates where the pair changes. Such a square exists by following a path between two different contexts one coordinate at a time. Later bits cannot influence this slot by the definition of $D$. Every earlier slot is independent of that fresh variable, so the square enters with carry zero. Its two different ordered pairs force the exceptional relation and send carry $\pm1$ to the next slot.

At that next slot hold its own fresh variable fixed. Across the square the available corrections now take at most two values, differing by $\pm d$ modulo $N$ if there are two, by the ordered-pair description. Their signed sum is therefore one of $0,\pm d,\pm2d$ modulo $N$. It must instead be $\pm Q$ to accept the incoming carry. This is impossible by parity when $k\ge4$, and for $k=3$ the residues $0,\pm3,\pm6$ modulo 8 exclude $\pm9$. Thus every slot depends only on its fresh variable if it has one. The same integrality and valuation argument as above rules out $D\ge1$. At $k=2$ the model coincides with one odd step, and [Delay §3](Delay.md) already rules out positive delays at that width.

The coefficient restriction and the stationary restriction here have different scopes. In particular the finite affine launches of §2 need no stationary realization on unbounded histories. The accompanying checker verifies the modular enumeration and positive launches for a range of widths and lengths.
