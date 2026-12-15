# A one-third obstruction for persistent records

**Proposed elementary theorem.** Follow one actual forward orbit through
a component, comparing it to all the winners from [RECORDS](RECORDS.md).
The other origins at a date may be much larger than the point on that
orbit. Nevertheless all departures from following the orbit must be
paid for by winners *strictly below one third* of the corresponding
integer on the orbit. This holds with the entire tie set, and already
at finite horizons. The comparison gives a dichotomy, not an exclusion
of either alternative.

## Statement for escape

Use the shortcut $T$, the toll $\phi$ and the dates of
[LINEAR](LINEAR.md). Fix an escaping orbit $z_j=T^j z_0$, with date
zero at $z_0$. Write
$$
  W(z)=\sum_{t\ge0}\phi(T^t z),\qquad P(z)=z\exp W(z),\qquad
  p_j=P(z_j)\exp(-M_j),
$$
where $M_j$ is the maximum of $W$ on dates at least $j$. Extending
any path by earlier even departures shows this is also the maximum
on date $j$. Thus $p_j\le z_j$, with equality exactly when $z_j$ is
a winner. At a strict drop $M_j>M_{j+1}$ let $x_j$ be the **largest**
winning origin at that date. This is an odd positive integer.

Call an odd $z_j$ **bad** if there is no strict drop at $j$ or if
$x_j\ne p_j$. For any starting date $i\ge0$,
$$
 \boxed{\displaystyle
 \frac{3(z_i-p_i)}{P(z_i)}
       +\frac16\sum_{j\ge i:\ z_j\ {\rm bad}}\frac1{P(z_j)}
     \ \le\
       \sum_{\substack{j\ge i:\ {\rm strict\ drop}\\x_j\le p_j/3}}
                                     \frac1{P(x_j)}.}              \tag{1}
$$
At every term on the right, **all** the winners are $<z_j/3$.
They have strictly more odd departures left than $z_j$ to a common
future endpoint at the same date. An odd-to-odd gap exceeding two
on the orbit has at least one bad endpoint. In particular
$$
 \sum_{\substack{j\ge i:\ z_j\text{ odd}\\v_2(3z_j+1)>2}}
       \frac1{P(z_j)}
 \ \le\ 9\!
       \sum_{\substack{j\ge i:\ {\rm strict\ drop}\\ x_j<z_j/3}}
       \frac1{P(x_j)} .                                           \tag{2}
$$
Either eventually the orbit itself wins at **every date**, with every
subsequent odd gap one or two, or the right side of (1) has infinitely
many terms. In fact if $z_i$ loses, there must already be a term at
some $j\ge i$. In applying this result one may choose any starting
orbit in the component. Uniform reciprocal packing in LINEAR makes
$P(v)$ comparable to $v$ with absolute constants.

## 1. The accounting rule, including finite horizons

For a finite path $z_j$ through date $h$ let $q_j$ count its remaining
odd departures to date $h$ and put
$$
 H_j=\min_{T^{h-j}x=z_h} 3^{Q_{h-j}(x)}x,\qquad
 p_j=3^{-q_j}H_j,\qquad
 P_j=2^{h-j}3^{-q_j}z_h.
$$
Thus $p_h=z_h$, $P_j=z_j$ times the exponential of the remaining
path toll, $p_j\le z_j$, and $p_j/P_j$ equals the exponential of the
negative maximum remaining toll. The notation $H_j$ here uses
**forward** dates, unlike the depth notation in RECORDS. A strict drop
at $j<h$ means $H_j<2H_{j+1}$. Again $x_j$ denotes the largest
minimizer then, and we use the same definition of bad on $j<h$.
Write
$$
 \epsilon_j=z_j\bmod2,\quad e_j=q_j-v_3(H_j),\quad
 K_j=v_3(H_j)-v_3(H_{j+1}).
$$
The unit part $s_j=3^{e_j}p_j$ is a positive integer prime to three.
At a strict drop write $r_j=v_3(x_j)$ and
$$
       E_j=e_j+r_j,\qquad x_j=3^{E_j}p_j .
$$
In particular $E_j=q_j-Q_{h-j}(x_j)$. When $E_j<0$ we have the
strict inequality $x_j<z_j/3$, since equality $p_j=z_j$ would
include $z_j$ among the winners.

The elementary relations we will need are
$$
\begin{split}
  P_{j+1}&=3^{\epsilon_j}P_j/2,\qquad
  e_{j+1}=e_j+K_j-\epsilon_j,\\
  a_j&=3\left(\frac{2p_{j+1}}{3^{\epsilon_j}}-p_j\right),\\
  &\begin{cases}
   K_j=a_j=0 & \text{without a drop},\\
   K_j\ge1+r_j,\qquad 0<a_j\le 3^{-E_j}
                                  & \text{at a strict drop}.
   \end{cases}
\end{split}                                                       \tag{3}
$$
Indeed removing the first odd step of the winning $x_j$ gives
$$
  0<2H_{j+1}-H_j\le 3^{v_3(H_j)-r_j-1}.
$$
This forces $K_j\ge1+r_j$ by divisibility. Dividing by $3^{q_j}$
and multiplying by three proves the bound on $a_j$.

Set $w_j=1/P_j$. The interval balance is
$$
  3\big((z_b-p_b)w_b-(z_i-p_i)w_i\big)
              =\sum_{i\le j<b} w_j(\epsilon_j-a_j).              \tag{4}
$$
It follows directly from $2z_{j+1}=3^{\epsilon_j}z_j+\epsilon_j$
and (3). At a drop $3^{-E_j}w_j$ is the reciprocal of
$P_j(x_j)=2^{h-j}3^{-Q_{h-j}(x_j)}z_h$. This is $x_j$ times the
exponential of its own remaining toll.

## 2. Charging one block of even dates

Group each run of even states with the following odd one $z_f$,
including an empty run if necessary. The first block may start at
any date in the run. On such a block $B$ we have
$$
     \sum_{j\in B}w_j(\epsilon_j-a_j)
      \ \ge\ \tfrac16 w_f\,1_{\{z_f\ {\rm bad}\}}
       -\sum_{\substack{j\in B:\ {\rm strict\ drop}\\E_j<0}}
                                         3^{-E_j}w_j .             \tag{5}
$$
To prove this, remove the $a_j$ terms with $E_j<0$ by (3).
Consider the first remaining even date $k$ with a drop, if any.
Since $E_k\ge0$, we have $e_{k+1}\ge E_k+1\ge1$. Then $e_j\ge1$
through date $f$ inclusive, by (3). Thus all remaining $a_j$
after this first drop cost at most $1/3$ apiece in units of $w_j$.
The weights double at each even departure. The total charge through
the odd date is therefore at most
$$
        w_f\left(2^{k-f}+\tfrac13(2-2^{k+1-f})\right)
                       \le \tfrac56 w_f .
$$
If there was no such $k$, only the final odd date costs anything.
At a bad odd date its remaining cost is at most $w_f/3$, and at
any other odd date it is at most $w_f$. This proves (5).
For a finite horizon the terminal incomplete run of even states
cannot contain a drop with $E_k\ge0$, since the same argument would
give $e_h\ge1$ whereas $e_h=-v_3(z_h)$. It is therefore covered
by the negative sum alone.

Sum the blocks in (4) to $b=h$. This proves (1) on any finite
path, with sums stopping just before $h$ and with the finite
$P_j,P_j(x_j)$ of §1. No hypothesis on its final endpoint or
absence of repeated vertices is needed.

## 3. Passage to infinite paths

On an escape, for each fixed date the maximum remaining toll to
$z_h$ eventually equals $M_j-W(z_h)$ as in LINEAR. At positive
drops the whole minimizing set eventually stabilizes by RECORDS.
Consequently $p_j$ in §1 eventually equals the $p_j$ in the statement,
and the integers $e_j$ stabilize too, since they are determined by
the unit part of $p_j$. In (3)–(5) take $P_j=P(z_j)$, satisfying
the same scaling. At a drop $P(x_j)=3^{E_j}P(z_j)$.
Sum through odd dates tending to infinity. The end term
$(z_b-p_b)w_b$ tends to zero since it is between zero and
$1-\exp(-M_b)$. This proves (1) without interchanging limits and
infinite sums over winners. The right side is finite since at a
drop
$$
  \frac1{P(x_j)}
       =3^{-E_j}w_j,\qquad
  \frac1{P(x_j)}\le\frac1{x_j},
$$
and the $x_j$ have distinct dates and therefore distinct $k$-step
images for every fixed $k$. Use the octave bound in LINEAR (4).

Take consecutive odd sites at $f,g>f$. If both are good,
$e_{f+1}\ge1+E_f-1=0$. The intermediate dates are even. A drop
there would make $e_g\ge1$, impossible since $E_g=0$. Thus these
are consecutive records, $e_g=r_g=0$, and the later origin is a
unit. This forces $g-f\le2$ by RECORDS. Directly, if $g-f>2$ a
legal odd predecessor of the unit $x_g$ at gap one or two would
give a strictly better toll at an intervening date. If $g-f>2$
the weights obey $w_f=3\cdot 2^{f-g}w_g\le 3w_g/8$. Each bad
odd site can therefore be charged at most $(1+3/8)w_j$ by large
gaps. This gives (2) using (1), even with constant $33/4$.
Finitely many terms on the right of (1) force $p_i=z_i$ and no
bad odd sites on a whole tail, proving the dichotomy.

## 4. Periodic version

Take $z_j$ periodic of period $L$ and odd count $Q$, and consider
the winning sets at each fixed $j$ for endpoints $z_h$ with $h$
large. These stabilize. Indeed all sufficiently deep maximizers
must use the unique preceding cycle edge for their **last** step.
Any other predecessor has a bounded incoming toll by simple-path
packing, whereas the cycle can supply arbitrarily high toll.
This argument works at all cycle vertices. Increasing $h$ by one
therefore multiplies $H_j$ by $3^{\epsilon_h}$ while increasing
$q_j$ by $\epsilon_h$, preserving $p_j$ and all the winners.
The data $p_j,e_j,E_j$ and the drops are periodic by shifting
both dates by $L$.

Use any $P_0>0$ and the first recurrence in (3). Then
$w_{i+L}=(2^L/3^Q)w_i>w_i$ by the positive lap toll. For a period
ending just after an odd date, (4)–(5) give
$$
   3(z_i-p_i)(w_{i+L}-w_i)
      +\tfrac16\!\!\sum_{i\le j<i+L:\ z_j\ {\rm bad}}\!\! w_j
       \ \le\
     \sum_{\substack{i\le j<i+L:\ {\rm strict\ drop}\\E_j<0}}
                                    3^{-E_j}w_j.                   \tag{6}
$$
If there is no negative $E_j$ at a drop then all odd dates are
good and every gap is at most two. There is equality $p_i=z_i$
at every date immediately after an odd. Each even run ending at
a good odd date has no drop, by the argument in §2 and the
assumption. Thus equality holds at every date. Conversely, if
any periodic date loses, the component has a strict record whose
entire set of winners lies below one third of the cycle vertex
at that date. Such a winning origin cannot itself lie on the
cycle, since two distinct cycle sites do not meet synchronously.

[check_undercut.py](check_undercut.py) replays the finite inequalities
with exact integers and rational weights.
