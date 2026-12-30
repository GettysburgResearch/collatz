# A joint bound on the correction of every high cycle

**Explore · PROPOSED · elementary plus a finite integer check.**
Use the ordinary shortcut $T(2x)=x$, $T(2x+1)=3x+2$.
A simple path here has no repeated vertex. We give explicit
constants in a reciprocal packing bound. This is a different
goal from the improved, ineffective asymptotic exponents in
[PR 237, Floor §3][floor]. Let $B=2^{34}$. For any finite
or infinite simple path $\mathcal P$ of positive integers
staying at least $B$,
$$
  \sum_{x\in\mathcal P,\ x\text{ odd}}
    \log(1+1/(3x))
   \ \le\sum_{x\in\mathcal P,\ x\text{ odd}}\frac1{3x}
                     <.186 .                                     \tag{C51}
$$
The logarithm is natural. The same bound holds on a **union**
of vertex-disjoint cycles and infinite simple rays above this
floor provided all their vertices are prime to three. Starting
the rays after their first odd departure suffices for that condition.
The union can include every nonstandard cycle simultaneously.

This last application uses the separate [floor replay](REVIEW.md)
to exclude nonstandard cycles with a low vertex. For any
nonempty finite collection of nonstandard cycles of shortcut
periods $p_i$ and odd counts $q_i$, it follows that
$$
  0<\sum_i(p_i\log2-q_i\log3)<.186,
     \qquad \sum_i p_i=
           \left\lceil(\log_2 3)\sum_i q_i\right\rceil .        \tag{C52}
$$
Indeed the correction telescopes around each cycle and
$.186<\log 2$. In particular $\{(\log_2 3)\sum_i q_i\}>.73$
since $.27\log 2>.186$. For example, the expansion of
$2\operatorname{artanh}(1/3)$ through the cubic term gives
the latter strict inequality. The simultaneous restriction
does not yet contradict the possibility of even one new cycle.

## 1. Charging only a future excess

Write $x_t$ for successive vertices, $u_t=1/x_t$ and
$e_t=x_t\bmod2$. Put $c=7$. Define
$$
 v_t=\sup_{r\ge t}
           \left(c u_r-\sum_{i=t}^{r-1}e_i u_i\right)
$$
where $r$ ranges over the available dates. Extend a cycle
periodically for this definition and sum over one lap.
On a finite path use zero as the next value of $v$ after
the last vertex. Then
$$
 v_t=\max(cu_t,v_{t+1}-e_t u_t),\qquad
 d_t:=v_t-v_{t+1}+e_tu_t=((c+e_t)u_t-v_{t+1})_+ .                 \tag{C53}
$$
On an infinite simple ray $v_t\to0$ because the vertices are
distinct positive integers and $v_t\le c\sup_{r\ge t}u_r$.
Thus on any of the stated paths $\sum e_tu_t\le\sum d_t$
by telescoping, with equality around a cycle.

For a date having at least $H\ge1$ further steps, set
$r_i=u_{t+i}/u_t$. Then
$$
  d_t/u_t\le
       \left(\min_{1\le s\le H}\left(
        c+\sum_{0\le i<s}e_{t+i}r_i-c r_s\right)\right)_+ .
                                                                    \tag{C54}
$$
Already the $s=1$ term shows this positive part is below $c$,
using $r_1\ge 2/(3+1/B)$.

For $0\le a\le c$ start $z_0=c-a$ and iterate through the
parities of this site by the rules
$$
        z_{i+1}=\begin{cases}
             z_i/2 & e_{t+i}=0,\\
             (3+1/B)(z_i+1)/2 & e_{t+i}=1 .
        \end{cases}                                                \tag{C55}
$$
If the right side of (C54) is greater than $a$, every
$z_s$ for $1\le s\le H$ is above $c$. In fact the same
iteration with $3+u_{t+i}$ instead of $3+1/B$ gives exactly
$(c-a+\sum_{i<s}e_{t+i}r_i)/r_s$ at date $s$. All quantities
are nonnegative and (C55) dominates this iteration.

Let $Z_H$ denote the integral over $z_0\in[0,c]$ of the
probability that (C55) stays above $c$ at all of dates
$1,\ldots,H$ under fair independent bits. The preceding
inequalities bound $d_t/u_t$ by the corresponding integral
of the survival indicator on its **own** parity word.
Only after summing over all possible residues do we use the
fair law.

## 2. Summing the charges

Use $H=k-4$ on the octave $2^k\le x<2^{k+1}$, $k\ge34$.
For each residue $b\bmod 2^H$ there is one parity word
of length $H$, all words occurring once by the parity
bijection. The possible sites have the form $r2^H+b$ for
$16\le r<32$, with $0\le b<2^H$. Excluding multiples of
three omits one class of $r$ modulo three. Therefore the
sum of $1/x$ on these sites is at most $2^{-H}L$, where
$$
                L=\max_{j\bmod3}\sum_{\substack{16\le r<32\\
                      r\not\equiv j\ (3)}} \frac1r .
$$
Every site is used at most once, including for a union
of disjoint paths. The contribution to $\sum d_t$ is thus
at most $L Z_H$ on this octave for the dates covered by
(C54) and the trit restriction.

On a single simple path the initial vertex could be a
multiple of three. No image
of an odd vertex is a multiple of three, and halving a unit
leaves a unit. If the path began with a string of multiples
of three, each of the preceding even dates has zero charge
by (C54) at $s=1$. Thus at most **one** nonterminal charge
on a multiple of three needs to be paid, at the first odd
departure if that vertex is a multiple of three, at cost $8/B$. This
observation also explains the unit hypothesis in the
union assertion. In applying that assertion to disjoint
rays one should discard initial halvings and the first odd
departure, if necessary.

On a finite path an omitted date with $s$ remaining steps
has $k-4>s$, so $u_t\le\min(1/B,2^{-s-5})$. Summing this
upper over $s\ge0$ costs at most $36/B$ in reciprocal
weight. Thus in all cases
$$
           \sum e_t u_t\le L\sum_{H\ge30} Z_H+320/B.            \tag{C56}
$$

## 3. A finite bound with a proved tail

For $z>c$ the expected change of $\log_2 z$ in one fair
step of (C55) is at most
$$
           -1+\tfrac12\log_2((3+1/B)(1+1/c))<-1/10 ,
$$
by raising the argument to the fifth power and comparing
with $2^9$. At the first exit from $(c,\infty)$ the value
is at least $c/2$. Summing the drift up to exit or a fixed
horizon and then letting the horizon grow bounds the mean
time to exit by $10\log_2(2z/c)$.

The script [check_packing.py](check_packing.py) is the finite
part of the proof. It uses integer arithmetic with grid unit
$1/q$, $q=256$, and 150 dates. Split $[0,c]$ into $cq$
equal parts and start one copy from the right endpoint of
each. Apply both moves, rounding each output **up** in grid
units and then up to a multiple of a power of two depending
on its size. Delete rounded states at most $c$. By monotonicity
any real survival is still counted, including on the first
step of the process.

At date $i$ an integer count divides by $q2^i$ for the
integrated upper. The variable `total` in the check has
common denominator $q2^{150}$ at the end and covers dates
30 through 150. At a surviving rounded endpoint $r/q$
use the additional upper
$$
        10\left(1+\operatorname{bitlength}
                    (\lfloor r/(cq)\rfloor)\right)
$$
on the remaining expected survival time, by the preceding
drift estimate for the unrounded dynamics. This handles
every $H>150$ and requires no assertion of negative drift
for the rounded process.

Run `python3 -B check_packing.py`. The result is
$L=1320502466431/2674139868400$ and the right side of
(C56) divided by three is bounded above by
$185507413/10^9$. This proves (C51). The computation is
independent of any verification below $B$.

[floor]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/FLOOR.md
