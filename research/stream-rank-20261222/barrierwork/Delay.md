# One odd departure per slot gives exactly a delay

**PROPOSED.** This is a separate, elementary classification. It requires no hypothesis on the offset memory, its size, or which histories are forgotten. The assumption that every slot has exactly one odd departure is essential here.

Use the positive shortcut map $T(2z)=z$, $T(2z+1)=3z+2$. The slot trace means the full word of departure parities. If it has length $k$ and one odd departure, its sole odd position $a$ is numbered from 0 through $k-1$.

* For a launch affine in independent raw bits, any prescribed partition of the path into one-odd slots gives, in each slot, a trace depending on **at most one** raw bit. This holds even if the slot widths differ. It rules out computing a nonlinear Boolean gate at a single specified observation in such a trace.
* For stationary exact offset identities with $k$ steps and one odd departure per incoming bit, the only nonconstant possibility is a delayed copy. After a fixed initial segment the entire trace in slot $i$ depends solely on $x_{i-D}$ by the same two distinct codewords in every such slot.
* If the identities work on every finite input and $D\ge1$, the **exact minimum width** for this delay is
  $$
                         k_{\min}=2\cdot 3^{D-1}+1 .
  $$
  Even arbitrary history dependence cannot reduce it.
* For any fixed input horizon $n>D\ge1$, the same delay works at width **two**, with offsets distinguishing all histories having the same recent $D$ raw bits. This is a concrete reason not to infer an all-history lower bound for finite launches without checking the horizon and the memory assumptions.

## 1. A two-sum property

Put $N=2^k$. If the sole odd step from $z$ occurs at position $a$, direct composition gives

$$
                    NT^k(z)=3z+2^a .
$$

Conversely $3z+2^a\equiv0\bmod N$ implies exactly that parity trace. Indeed the valuation of $z$ is $a$, and after the odd step the required number of even divisions remains possible.

The digits $\mathcal C_k=\{2^a:0\le a<k\}$ have the following property. Equal sums of two digits modulo $N$ are equal as integers, since each sum belongs to $[2,N]$. Binary expansion then shows the unordered pairs are identical, including repeated digits. In particular, if two digit differences are equal modulo $N$ then they agree as integers. A nonzero difference identifies the ordered pair.

Let the launch be $X(x)$, affine modulo $2^{k_0+\cdots+k_{n-1}}$ in the independent bits $x$. Consider slots $i=0,\ldots,n-1$ with fixed positive widths $k_i$ and one odd departure each on **all** inputs. Put $b_i=\sum_{j<i}k_j$ and $C_i(x)=2^{a_i(x)}$. Composing the slots gives

$$
             3^n X(x)+\sum_{i=0}^{n-1}2^{b_i}3^{n-1-i}C_i(x)
                              \equiv0\pmod{2^{b_n}}.                  \tag{1}
$$

For four inputs satisfying $x+y=z+w$ coordinatewise over the integers, take the corresponding signed sum of (1). The affine term cancels. At the earliest nonzero digit sum difference, reduction modulo $2^{b_{i+1}}$ and division by $2^{b_i}$ makes that difference zero modulo $2^{k_i}$. The odd coefficient cancels. The two-sum property contradicts nonzero difference. Thus for every slot the unordered pairs of its digits on $x,y$ and $z,w$ coincide.

In particular each digit has zero mixed differences on every two-dimensional face of the input cube. The difference on an edge is independent of the other coordinates by changing them one at a time. If two coordinates had nonzero edge differences, on their square with corners $00,01,10,11$ the unordered pair at $00,11$ would have to match that at $01,10$. The value at $00$ would then agree with one of its two neighbors, a contradiction. Each digit, hence each full slot trace, is constant or depends on just one input bit.

The argument works with any known counts per slot if the admissible additive corrections for each slot have the same unordered-pair property modulo its power of two. In that extension the coefficients $3^{n-1-i}$ become products of the later slot multipliers' numerators, still odd. The trace is determined by the correction at a fixed count, since the starting residue then follows uniquely and determines the whole parity word.

## 2. Stationary identities force a common delay

Allow arbitrary integer offsets $p_i=p(x_0\cdots x_{i-1})$ with a fixed $p_0$. Suppose every slot satisfies

$$
             T^k(A_{x_i}+p_i)=B_{x_i}+p_{i+1},
             \qquad A_{x_i}+p_i>0
$$

with one odd departure. Write $N=2^k$, $J_c=3A_c-NB_c$ and $C_i$ for the slot digit. The exact recurrence is

$$
                Np_{i+1}=3p_i+J_{x_i}+C_i .
$$

In particular,

$$
          3^n p_0+\sum_{i=0}^{n-1}N^i3^{n-1-i}(J_{x_i}+C_i)
                         \equiv0\pmod{N^n}.                           \tag{2}
$$

The contributions besides the digits are affine in the input bits, so §1 applies.

For a unit input at position $j$, compare the digits with their values on all zeros and denote the differences by $d_i^{(j)}$. They vanish for $i<j$ by causality. Subtract (2) on the two inputs, divide by $N^j$ and obtain

$$
      3^{n-1-j}(J_1-J_0)+
      \sum_{r=0}^{n-1-j}N^r 3^{n-1-j-r}d_{j+r}^{(j)}
                                       \equiv0\pmod{N^{n-j}} .
$$

This is the same congruence as for a unit at position 0 on the shorter horizon $n-j$. The difference digits in such a congruence are unique, by the earliest nonzero comparison and the two-sum property of §1. Hence $d_{j+r}^{(j)}=d_r^{(0)}$.

There can be at most one nonzero date $D$ of the response to a unit at 0. Otherwise two such dates $D<E$ would make the digit at $E$ depend on both $x_0$ and $x_{E-D}$. If there is no such date the entire trace is input-independent. Otherwise every slot from $D$ onward changes by the identical nonzero difference $r$ on flipping $x_{i-D}$ from 0 to 1. This fixes the same ordered digit pair $(2^{a_0},2^{a_1})$ throughout. In particular $r=2^{a_1}-2^{a_0}$. Before $D$ the trace is input-independent. These conclusions apply equally on any finite horizon.

The unit congruence now gives

$$
               J_1-J_0\equiv -r N^D/3^D\pmod{N^n}                    \tag{3}
$$

for every horizon $n>D$ on which the identities hold. Denominators are odd.

## 3. The exact all-history cost

If the same identities work for all finite histories, a nonconstant trace has a fixed $D$ and $r$ by consistency of prefixes. The congruence (3) at all precisions forces the exact equality $3^D(J_1-J_0)=-rN^D$. Thus $3^D$ divides $r$. For $D\ge1$ this requires $|a_1-a_0|$ to be a multiple of $2\cdot3^{D-1}$. Indeed, writing $m=|a_1-a_0|$, divisibility of $2^m-1$ by 3 forces $m$ even and

$$
                     v_3(4^{m/2}-1)=1+v_3(m/2).
$$

For completeness, a power with exponent prime to 3 preserves the valuation of $x-1$ when $x\equiv1\bmod3$, by the geometric sum. Cubing increases it by one, since $x^2+x+1$ has valuation one for such $x$. Starting at $x=4$ proves the formula. This gives $k\ge2\cdot3^{D-1}+1$.

To attain equality take this very $k$, $a_0=0$, $a_1=k-1$, $r=2^{k-1}-1$, and put

$$
         \mu=3/N,\qquad V=rN^{D-1}/3^D,\qquad
         p_i=-V\sum_{t=0}^{D-1}\mu^t x_{i-1-t}.
$$

Negative input indices mean zeros. All offsets are integers by the divisibility just proved. Choose an arbitrarily large $A$ with $3A+1$ divisible by $N$ and let $B=(3A+1)/N$. Choose $A$ large enough that $A+p_i>0$ throughout, possible since the sum is bounded. Set $A_c=A,\ B_c=B+Vc$.

All terms of $p_i$ except the oldest are multiples of $N$, and the oldest equals $-r x_{i-D}/3$. Therefore $3(A+p_i)+1+r x_{i-D}$ is divisible by $N$. The trace digit is exactly $1+r x_{i-D}$ by §1. The shift of the finite sum gives

$$
        p_{i+1}=\mu p_i+(r/N)x_{i-D}-Vx_i
               =T^k(A+p_i)-B_{x_i}.
$$

This proves attainment. Reading the last departure in each slot recovers the delayed bit. All steps are ordinary integer steps.

## 4. A width-two construction at any finite horizon

Fix $n>D\ge1$. Put $k=2$, $\mu=3/4$ and $v=4^{D-1}/3^D$. Choose the positive representative $V$ of

$$
                    V\equiv v\pmod{4^{n-1}} .
$$

Take $p_0=0,\ A_c=2,\ B_c=2-Vc$ and update exactly by $p_{i+1}=T^2(2+p_i)-2+Vx_i$. We claim the two departure parities in every slot $i<n$ are

$$
                           (x_{i-D},1-x_{i-D}).
$$

To check this, the offset before slot $i$ has the expression

$$
 p_i=(V-v)\sum_{t=0}^{i-1}\mu^t x_{i-1-t}
                  +v\sum_{t=0}^{D-1}\mu^t x_{i-1-t}.                \tag{4}
$$

The first term is zero modulo 4 when $i<n$, since $V-v$ is divisible by $4^{n-1}$ in the ring of rationals of odd denominator. In the second term all coefficients except the oldest are divisible by 4 and the oldest is $1/3$. Thus $2+p_i$ is congruent to 2 or 1 modulo 4 according to the indicated delayed bit. These give respectively even-odd and odd-even departures. The update is $\mu p_i+Vx_i-x_{i-D}/4$, which advances (4) by direct substitution. Starting from $p_0=0$ the offsets are nonnegative integers, since $T^2(z)\ge2$ on the two indicated residue classes for $z\ge2$. This proves the claim by induction.

For every fixed suffix of $D$ bits, the offset still retains all earlier bits at a fixed history length. Indeed the first sum in (4) distinguishes binary words of the same length, since a nonzero signed difference cannot vanish at $3/4$. To see this, clear the denominator via the highest occurring power of $3/4$ and reduce modulo 2. The prefactor $V-v$ is nonzero. This gives $2^{i-D}$ distinct offsets at length $i\ge D$ for each fixed $D$-bit suffix.

Finally this is realizable on one ordinary launch with no slot interventions. With $\rho=4/3$, take the positive representative of

$$
              X\equiv 2+\sum_{j=0}^{n-1}\rho^{j+1}Vx_j\pmod{4^n}.
$$

Writing the analogous tail sum starting at each $i$, the orbit at date $2i$ equals $2+p_i$ plus the remaining tail sum, modulo $4^{n-i}$. Each tail is divisible by 4 in the odd-denominator ring. The two-step lifting identity with one odd departure multiplies the tail by $3/4$, feeding exactly $Vx_i$ into the next offset. This proves the assertion. In fact the residue also simplifies to the launch for a preselected delay of the raw bits.

The construction concerns a delay only. No nonlinear gate is obtained. The accompanying integer checks exercise both horizon regimes and the two-sum argument on small slots.
