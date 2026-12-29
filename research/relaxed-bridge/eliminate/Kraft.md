# A positive fraction resist all one-edit meetings on a long initial run

**Explore · PROPOSED.** This strengthens the progression obstruction
in [Mixed](Mixed.md) to a positive proportion *inside each prescribed
dyadic cylinder*. It uses the signed calculation of
[Sharpness](Sharpness.md) and elementary counting. It makes no
density assumption about eventual ordinary convergence.

Let $T$ be the ordinary shortcut and let an edit permit one $3x+1$
at a raw even site. Count clocks in divisions, with $a$ the total
number of multiplications in the forward path. Put
$\alpha=\log_2 3$. Take $X\to\infty$ and an integer $B\ge1$ with
$J=X/2^B\to\infty$. Consider
$$
           X\le n<2X,\qquad n\equiv-1\pmod{2^B}.
$$
Fix $0<\epsilon<1$ and let
$D=\lfloor(1-\epsilon)\log_{57/20} J\rfloor$.

**Theorem.** At least a fraction $177/640-o(1)$ of these starts have
the following property, simultaneously at all $0\le b\le B$.
Take any forward word through $b$ divisions with at most one edit.
If its endpoint equals $T^L(m)$ for $0<m<n$, the ordinary word from
$m$ must use **more than $a+D$ odd inputs**, however large $L$ is.

Thus the obstruction still occurs after allowing logarithmically
many extra odd inputs. For $B\ge55$ the two-edit theorem supplies
a smaller meeting with at most ten odd inputs on the other side.
The one-edit obstruction concerns early meetings, not eventual
reachability or the eventual fate of the launch.

## 1. Compress the signed part

Write $N=n+1$. The initial $B$ slots without edits are odd. If there
is one edit at slot $t$, it is the block $UUUD$ starting from an odd
state. At every endpoint in the theorem the actual word is the same
as the word starting from $-1$, since the initial difference is
divisible by $2^B$. Write the endpoint as $3^a N/2^b-c$.
In magnitudes the signed ordinary map is
$S(2v)=v$, $S(2v+1)=3v+1$. Without the edit $c=1$, $a=b$.
With it $c=S^{b-t}(7)$, and $a=t+2+q$ where $q$ counts odd
departures in those $b-t$ steps.

Undo the ordinary comparator from the meeting backwards, stopping
at its first value below $n$. With at most $a$ inverse odd steps
this is impossible, by the $d\le0$ bounds in [Sharpness](Sharpness.md)
(including its no-edit argument). The same bounds apply to a putative
earlier stopping point. Peel exactly $a$ inverse odd steps, ending
immediately after the last one, including all intervening doublings.
For $a=0$ do nothing. This also works from the signed endpoint $-c$,
as each inverse odd step consumes only one available factor of three
in the difference. If the peeled part has length $L_0$, we arrive at
$$
        z=2^E N-M,\qquad E=L_0-b,\qquad S^{L_0}(M)=c
$$
with $M$ odd and positive. In the following bounds $E$ is independent
of the terminal date once the indicated data are fixed.

* **No edit.** Here $E$ is the number of even departures of $M$
  on the way to 1, fixed since $S(1)=1$. Each odd step does not
  decrease the magnitude. Thus $2^E\ge M$, with $E=0$ for $M=1$.
* **One edit.** Here $M\ge5$. Use $W(7)=50$ and $W(u)=u^2$
  otherwise. Along paths into the cycle $7,10,5$,
  $4W(Su)\ge 8^{u\bmod 2}W(u)$, with equality on the cycle
  as checked in [Sharpness](Sharpness.md). Hence
  $2^{2E}\ge 2^{t+6}M^2/50$. Moreover, continue both signed paths
  the same distance until $c$ becomes 7. If a path from $M$ to 7
  has length $l$ with $p$ odd departures, $e(M)=3p-2l$ is
  independent of the visit, because a circuit adds three steps
  and two odd departures. The path from 7 after the edit makes
  whole circuits. Subtracting its counts gives
  $e(M)=3(t+2)-2(E+t)=t+6-2E$.
  Thus $M,t$ fix $E$, and for each $M$ only one parity of $t$ occurs.

In either case $E\ge0$ and $z\ge 2^E n$. These compressions keep us
from paying separately for all forward dates or all reverse clocks.

## 2. A prefix-free count

From $z$ take another $d\le D$ inverse odd steps, grouping each with
the doublings just before it. The successive maps are
$z\mapsto (2^{h_i}z-1)/3$, $h_i\ge1$. The first crossing below $n$
must end on one of these steps. Before each step the value is at least
$n$, so its multiplicative cost is at least
$(2^{h_i}/3)(1-1/(2n))$. Therefore with $H_d=\sum_{i\le d}h_i$,
$$
       E+H_d-\alpha d\le\delta_X,
       \qquad \delta_X=-D\log_2(1-1/(2X))=o(1).
$$
Keep only the first prefix meeting this inequality, whether or not
it is the actual crossing. For each word of length $d$ the required
integrality gives a single residue of $N$ modulo $3^d$, since
$2^{E+H_d}$ is a unit there. Its relative frequency in our progression
is at most $3^{-d}+O(1/J)$ by coprimality.

For the $3^{-d}$ part, assign each letter $h$ the mass
$4^{\alpha-h}/3=3\cdot4^{-h}$. The masses sum to one. The
retained prefixes for a fixed $E$ are prefix-free. Each $3^{-d}$
is at most $4^{\delta_X-E}$ times the corresponding product mass.
Sum over the possible initial data.

1. With $M=1$ and no edit, an odd first $h$ requires $n\equiv2\pmod3$,
   costing at most $1/3+O(1/J)$ for **all** such words. Even first $h$
   have total letter mass $1/5$.
2. For odd $M\ge3$ without edits, the sum of $4^{-E}$ is at most
   $\sum_{l\ge2}2^{l-2}4^{-l}=1/8$ by grouping $2^{l-1}<M\le2^l$.
3. With the edit, summing $2^{-t}$ over positive $t$ of one parity
   costs at most $2/3$. Thus the sum of $4^{-E}$ is at most
   $$
    \frac{50}{64}\frac23
       \sum_{M\ge5,\ M\text{ odd}} M^{-2}
    \le \frac{50}{64}\frac23\frac18=\frac{25}{384},
   $$
   by telescoping with $1/(M^2-1)$.

The bad fraction from these terms is at most
$1/3+1/5+1/8+25/384+o(1)=1-177/640+o(1)$.

## 3. Integer sampling error

For $s=3/8$, the number of candidate words at length $d$ for each
initial datum is at most
$$
 s^{E-\delta_X}
 \left(\frac{s^{1-\alpha}}{1-s}\right)^d.
$$
This follows by summing $s^{H_d}$ over all words. The base is
$(3/5)(8/3)^\alpha<57/20$ by $\alpha<27/17$ and integer powering.
The sum of $s^E$ over all data converges. Indeed $E\ge\log_2 M$
without edits, and $E\ge\log_2 M+t/2$ with an edit, while
$-\log_2 s>1$. Thus all the $O(1/J)$ errors together cost
$O((57/20)^D/J)=o(1)$. This proves the theorem.
