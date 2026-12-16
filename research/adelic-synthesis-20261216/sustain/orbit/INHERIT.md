# The two new temporal families persist for one more trit

**Proposed theorem.** For the centered row of
[Reciprocity](../dual/RECIPROCITY.md), put $m_j=2\cdot3^{j-1}$.
At every unit endpoint, every temporal character of order
$3^{q-2}$ or $2\cdot3^{q-2}$ is present at depth $q\ge4$.
Together with [Time §2](../dual/TIME.md), this gives
$$
 \boxed{\qquad
   \operatorname{rank}\big(e_q(z,i+j)\big)_{i,j\bmod m_q}
                   \ \ge\ m_q-m_{q-2}=\tfrac89m_q .
 \qquad}                                                       \tag{1}
$$
The rank is over $\mathbb Q$. Over a splitting field the same
bound holds for the slice rank of the three-variable time tensor,
by the diagonalization argument in [Poles §2](../dual/POLES.md).
These older modes concern the **time** variable. The endpoint
variable of the centered row has only the newest spatial characters.

## 1. Transporting one frequency

Write $s=q-1$, $Q=3^s$, $N=3^{s-1}$, so $m_s=2N$ and
$m_q=6N$. Let $\xi$ have order $N$ or $2N$ and define, for
$r=s,q$,
$$
         F_r(z)=\frac1{m_r}\sum_{k\bmod m_r}\xi^k e_r(z,k).
$$
Use (3) of [Mellin](MELLIN.md). The preceding-depth input to the
recurrence for $F_s$ has zero Fourier coefficient at this frequency.
Thus $F_s(z)=\xi F_s(2z)$ on units, so
$$
            F_s(z)=F_s(1)\chi(z),\qquad \chi(2)=\xi^{-1},
$$
where $\chi$ is the indicated character on units modulo Q,
extended by zero on nonunits. By Time, $F_s(1)\ne0$. Define
$f(z)=F_q(z)/(F_s(1)\chi(z))$ on units modulo $3Q$.
It still has sum zero on the three lifts of a unit modulo Q.
The next step of the recurrence gives
$$
       f(z)-f(2z)={\bf1}_{2z\equiv1\bmod3}\,
                \chi(2)\chi\left(\frac{y}{1+3y}\right),
                         \qquad y=(2z-1)/3                       \tag{2}
$$
on the indicated branch, with zero right side on the other branch.

Along one full period of doubling write the right sides of (2)
as $g_i$, starting at $2^i z$ for $i=0,\ldots,m_q-1$. Both the
$f$ values and the $g_i$ sum to zero. Summing
$f(2^i z)=f(z)-\sum_{j<i}g_j$ now gives
$$
    f(z)=-\frac{1}{m_q}\sum_i i g_i
         =-\frac{\chi(2)}{m_q}
               \sum_{u\in(\mathbb Z/Q)^\times} i_z(u)\chi(u).
                                                                    \tag{3}
$$
Indeed $y$ traverses all residues modulo Q and $u=y/(1+3y)$ is
a permutation. Equivalently $i_z(u)$ is the unique index
$0\le i<m_q$ satisfying
$$
                      2^{i+1}z=(1-3u)^{-1}\pmod{3Q}.
$$

## 2. A vanishing sum would prescribe the top digit

Write $i_z(u)=e+2j(u)$ with fixed parity e, so $0\le j(u)<Q$.
Let $a=j(0)$, using the same formula at zero. Then
$$
                        4^{-(j(u)-a)}=1-3u\pmod{3Q}.             \tag{4}
$$
In particular $j$ bijects all residues u modulo Q with the integers
in $[0,Q)$, and units correspond to $j\not\equiv a\pmod3$.

Suppose the sum in (3) vanishes. Put $\epsilon=\chi(-1)$.
It follows that
$$
                      j(u)+\epsilon j(-u)                        \tag{5}
$$
is constant on each triple of unit lifts from $Q/3$ to Q.
To see this, write each unit uniquely as $\pm4^h$ with
$h\bmod N$. The constant parity drops out of the character sum.
The resulting polynomial of degree less than N in $\chi(4)$
has coefficients (5) at $u=4^h$. Since $\chi(4)$ has order N,
divisibility by $1+t^{N/3}+t^{2N/3}$ makes these coefficients
equal on triples $h\bmod N/3$. They correspond to the lift triples,
and changing sign gives the same property on the other triples.

By (4), $u\mapsto u+N$ changes $j(u)$ by a fixed nonzero multiple
of N modulo Q. Indeed the ratio of the right sides is $1-Q$
modulo $3Q$, of order three. Thus $j(-u)$ changes by the opposite
amount. When $\epsilon=-1$, this already contradicts (5). This
case, corresponding to order $2N$, works even at $s=2$.

If $\epsilon=1$, the low digits of each of $j(u),j(-u)$ remain
fixed modulo N on the triple, while their top digits each run
through $0,1,2$. A constant sum forces the top digits to add to
two, by averaging. We next show this is impossible for $s\ge3$.

## 3. The next digit gives the obstruction

Define $L(j(u))=j(-u)$ and put $H=N/3$. Equation (4) gives
$$
             4^{-(L(j)-a)}=2-4^{-(j-a)}\pmod{3Q}.
$$
Choose $0\le j<H$ with $j\not\equiv a\pmod3$. This is possible
since $s\ge3$. For $h=0,1,2$ all $j+hH$ still correspond to units
and have top digit zero. Consequently each $L(j+hH)$ would have
to lie in $[2N,3N)$.

On the other hand let $v=4^{-(j-a)}$. Then
$$
     L(j+hH)\equiv L(j)+d hH\pmod Q,\qquad
     d\equiv-\frac{v}{2-v}\equiv -1+6(j-a)\pmod9.                \tag{6}
$$
Indeed $w=4^{-H}-1$ has ternary order $s-1$ by repeated cubing,
so $w^2=0$ modulo $3Q$. On dividing the equations for $j+hH$
and j, the right-side ratio is $1-hwv/(2-v)$, equal modulo $3Q$
to $(1+w)^{dh}$. The order of 4 modulo $3Q$ is Q, proving (6).

Now $d=2$ or 5 modulo nine. The three residues $0,d,2d$ cannot
fit into any three consecutive residues modulo nine. But (6) puts
the three values $L(j+hH)$ at those offsets, in units of H, while
the required interval $[2N,3N)$ has length $3H$. This contradiction
proves survival for order N as well and hence (1).

The cutoff on s matters. At $q=3$, the order-three mode is absent
at some units, for instance $z=4$. Moreover the modes $1,-1$ have
the sparse support of [Mellin §1](MELLIN.md) at all depths.
The argument here does not classify transport over more than one
additional trit.

[check_inherit.py](check_inherit.py) with `--depth 7` checks the
two cyclotomic division tests at all units for depths three through
seven. At depth three it finds the order-three mode absent exactly
at $4,8,11,19,23,25$.
