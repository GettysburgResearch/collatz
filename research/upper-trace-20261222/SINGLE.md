# One signed sum, one length and two input classes

**PROPOSED.** This is the shortest endpoint of the upper-trace calculation. The reduction is elementary. The remaining one-sided inequality is **OPEN**. The discrete version is the theorem UpperDiagonal.single_criterion in [Diagonal.lean](Diagonal.lean).

Use the positive shortcut map $T(2x)=x$, $T(2x+1)=3x+2$. An input v is **allowed** here if
$$
              v\equiv7\pmod8\quad\text{or}\quad v\equiv21\pmod{32},
                    \qquad v>0.                                    \tag{1}
$$
All such v are odd. Write $j=3v+1$, $Q_m(x)$ for the number of odd departures of x in m steps and $b_x$ for the indicator of never visiting 1.

## 1. Explicit finite test

For $s\ge1$ take $m=7s$, $M=2^m$. As in [Diagonal (1)](DIAGONAL.md), take the chronological length-m words w with at least $4s$ ones. Their affine map is $x\mapsto(Px+D)/M$ and $r_w=[-D/P]_M$. Use
$$
 \begin{split}
 A_s(h)&=M^{-1}\sum_{w:\ |w|_1\ge 4s}e(hr_w/M),\qquad
                   e(u)=\exp(2\pi i u),\\
 F(u)&=(1-e(u))\big(1-e(-23(a+1)/32)\big),
             \qquad (2a+1)/64\le u<(2a+3)/64,\quad 0\le a\le30.
 \end{split}
$$
Set F to zero elsewhere on the circle. Its modulus is at most four and its support avoids the interval of radius $1/64$ about zero. Use the same filter and the **same integer modulation j** at every s. Then
$$
 \begin{split}
 R_s(v)&=\sum_{h=0}^{M-1} F(h/M)e(-jh/M) A_s(h)\\
       &=\mathbf1_{\{Q_{7s}(3v+1)\ge4s\}}-
         \mathbf1_{\{Q_{7s}(3v)\ge4s\}}\\
       &=\mathbf1_{\{Q_{7s}(v)>4s\}}-
         \mathbf1_{\{Q_{7s}(3v)\ge4s\}}
                  \ \longrightarrow\ b_v-b_{3v}.                  \tag{2}
 \end{split}
$$
Every finite sum is a real integer in $\{-1,0,1\}$. The last limit is eventually exact for each fixed v. The one-sided target is
$$
 \boxed{\qquad \text{Collatz}
      \iff \forall\,v\text{ allowed},\quad
                        \limsup_{s\to\infty} R_s(v)>-1 .\qquad}     \tag{3}
$$
In particular one needs arbitrarily late nonnegative values for each v. No rate and no joint choice of s for different v are required.

### Exact filter identity

For $f(x)=\mathbf1_{\{Q_m(x)\ge4s\}}$, the transform of $f(x)-f(x-1)$ is $(1-e(h/M))A_s(h)$ by the [parity bijection](TRACE.md). The cell computation in [Diagonal §2](DIAGONAL.md) works with 32 in place of 8, and 23 in place of 5. Namely insert the missing cell with zero coefficient. On summing over the 32 cells the only residues that survive have $x-j$ equal to 0 or 23 modulo 32. The former gives exactly $f(j)-f(j-1)$ by the sum over offsets within one cell. For the latter the difference vanishes identically.

Indeed for $v=7\bmod8$ one has $j=6\bmod8$, hence $x=5\bmod8$. The inputs $4,5$ reach 2 with one odd departure in three steps. For $v=21\bmod32$ one has $j=0\bmod32$, hence $x=23\bmod32$. Here the merging lists are
$$
 \begin{array}{rrrrrr}
       22&11&17&26&13&20\\
       23&35&53&80&40&20 .
 \end{array}
$$
Both counts are three. Equal counts and endpoints give the same endpoint for all common lifts by multiples of 8 or 32 respectively, by the affine formula. This proves the first equality after the sum in (2), including its normalization. The second uses $T(v)=T(3v+1)$ with opposite first parities. The last assertion is exactly the count bound proved in [Diagonal §3](DIAGONAL.md).

### The original joint cut

Alternatively use $m=7k^2$, $L=k^3$, $n=m+L$ and replace $A_s$ in the sum by $A_{n,m}$ from [Window (2)](WINDOW.md). Multiply the sum by **two**. Its limit is the same $b_v-b_{3v}$, with error $O_v(k^{-3/2})$ for large k. Indeed [Diagonal §5](DIAGONAL.md) drops the prefix intercept at exponentially small cost for any $m=o(L)$. The replacement depends only on the count, so the 32-cell identity applies. Apply Window (7) at the two fixed positive starts. On hits the centered count is bounded and on misses it grows at least linearly. The normal tail on a miss is exponentially small in k, while on a hit the answer is $1/2+O_v(1/\sqrt L)$. This real-cut variant need not be an integer at finite k.

## 2. A directed descent using precisely these two classes

By (2), the right side of (3) says that whenever an allowed v visits 1, so does $3v$. We need only this direction. The descent uses the minus-one identities of [PR 146, Directed Tripling §1][directed]. We include the full proof for the two classes.

* **Lower a power.** A hit at $8h-1$ implies a hit at $4h-1$. In fact $8h-1$ is allowed, $T(3(8h-1))=4(9h-1)$, and $4h-1$ reaches $9h-1$ by the exchanges $T(2z-1)=3z-1$ twice.
* **Start a power.** Let u be prime to 3 and already known to hit. For every $t\ge0$ put $z=2^t 4u$. Either $32z$ or $64z$ equals 1 modulo 3. Call that value y. Then $w=(y-1)/3$ is 21 modulo 32, since $32\mid y$. Also $T(w)=y/2$, so w hits. Consequently $3w=y-1$ hits by the second allowed class. Repeatedly lower the power by the first rule to get a hit at $z-1$.
* **Remove the remaining factors.** For $h=3^a u$ with $3\nmid u$, a hit at u gives one at $2^a4u-1$ by the preceding rule. Apply $a$ ordinary exchanges to get $4h-1$.

Strong induction proves convergence. Evens halve and $4h+1>1$ reaches $3h+1$ in two steps. At $4h-1$ we have $u\le h<4h-1$, so the last rule applies. Conversely if every positive integer hits, all limits in (2) are zero.

[directed]: https://github.com/GettysburgResearch/collatz/blob/f431078244e868dc699fad011044f0d5e7f76437/research/upper-bit-mergers/DIRECTED_TRIPLING.md

## 3. Why a single zero cannot certify the limit

For a hit x at its first time $\tau$, write $g(x)=2Q_\tau(x)-\tau$, and set $g(x)=+\infty$ on a miss. Put $\alpha=10368/10000$. If $\alpha^s>3v$ then
$$
            R_s(v)=\mathbf1_{\{g(v)>s\}}-
                    \mathbf1_{\{g(3v)>s-2\}} .                      \tag{4}
$$
To see this, take $x=v$ or $3v$. For $\tau\le7s$ the subsequent alternating pair gives $Q_{7s}(x)=\lceil(7s+g(x))/2\rceil$ exactly. Before the first hit, the inequality in Diagonal §3 forces $Q_{7s}(x)>4s$. If the hit comes later, $g(x)\ge\delta\tau-2\log x/\log(10/3)>s$ by the same inequality at $\tau$ and $\delta=2\log2/\log(10/3)-1>0$. The last strict inequality uses $\alpha^s>x$. On a miss it is automatic.

Thus after this explicit starting scale the nonzero values form **one interval of scales**, possibly empty or infinite, with constant sign. Total variation there is at most two. If $v$ hits and $3v$ misses, the negative interval lasts forever. There is no upper bound here on its length when both hit. For instance $v=21$ gives $R_s=-1$ throughout $1\le s\le11$ yet both starts hit. At $v=181$ the adverse sign occurs at $s=1,2$, disappears at 3 and returns at 4. These small-scale values precede the guaranteed interval regime. [The checker](check_diagonal.py) verifies these controls directly.
