# A uniform count for pairs of folded tags at any rational ratio

**PROPOSED, elementary count.** We use [the exact-ratio
notation](RATIO_WORDS.md). This argument concerns paired continuations
at a prescribed rational ratio. It sharpens the trivial backward
bound when a multiplier is arbitrarily close to a power of two in
the 3-adics. It does **not** suffice by itself to exclude recurrent
ratios in the fourfold cycle problem.

Write $\gamma=\log_2 3$, $1<q=A/B<4$ in lowest terms, where
$A,B$ are prime to six. Write $\delta=\log_2 q$ and
$m=\|\delta\|_{\mathbb R/\mathbb Z}$. For an arbitrary phase z let
$$
 \begin{split}
  z_i&=\{z+i\gamma\},\quad b_i=\lfloor z_i+\gamma\rfloor,\quad
  b'_i=\lfloor\{z_i+\delta\}+\gamma\rfloor,\\
  k_i&=\lfloor z_i+\delta\rfloor .
 \end{split}
$$
Consider two binary tag strings $w,w'$ of length n. Require
$w_i\le w_{i+1}$ if $b_i=1$, and $w'_i\le w'_{i+1}$ if $b'_i=1$,
on all internal edges. Fix any terminal $D_n\in\mathbb Z_3$
and require solvability backwards in $\mathbb Z_3$ of
$$
  2^{b_i}D_{i+1}=3D_i+B2^{k_i}(1+w'_i)-A(1+w_i)
             \qquad(0\le i<n).                                    \tag{1}
$$
Here $\mathbb Z_3$ denotes the 3-adic integers. A terminal residue
modulo $3^n$ suffices.

Let $\varphi=(1+\sqrt5)/2$, $a=\log_2\varphi$. The number of such
pairs is at most $2^{(h+o(1))n}$, where
$$
 \begin{split}
 h&=a+(1-a)\min\{m,\gamma-1-\min(2-\gamma,m)\}\\
   &\le a+(1-a)(\gamma-1)/2 < 0.784.                              \tag{2}
 \end{split}
$$
The error is uniform in z and the terminal residue for **fixed** q.
We can also delete $o(n)$ dates and apply the argument on the
remaining pieces, if the missing tag data and corrections in
(1) are fixed, and the calendars on the remaining dates agree
with the indicated rotation. In that version each deleted date
has an arbitrary fixed additive term and a fixed binary power
in place of the corresponding terms of (1).

## 1. A lag for each free choice

Read (1) backwards, numbering the letters $t=1,\ldots,n$, with
$i=n-t$. Let $\epsilon_t\in\{1,-1\}$ be the sign congruent to
$A/(B2^{k_i})$ modulo three. Write
$$
   w'_i=(1-\epsilon_t)/2+\epsilon_t w_i+d_t,\qquad
   r_t=v_3(A-\epsilon_t B2^{k_i}).
$$
Each $d_t\in\{-1,0,1\}$ is determined by the current residue
modulo three. When $d_t\ne0$ both bits are fixed. When $d_t=0$
one bit is free before using the tag restrictions. All $r_t$
are positive and finite, since q is not a signed power of two.

At a free date, the choice of bit first affects the residue
test at **date $t+r_t$**. Indeed the new discrepancy is obtained
by dividing by three, so the bit coefficient has 3-order $r_t-1$
after that step, and every further backwards step multiplies
it by a unit divided by three. To be precise one can leave
each free bit as an unassigned variable after fixing $d_t=0$.
In all subsequent equations substitute the displayed expression
for the corresponding second bit. Until the scheduled date
its coefficient in every tested residue is zero. At its scheduled
date that coefficient is a unit. Thus at date t first assign
the pending bits scheduled for t, then determine $d_t$ and
schedule a new bit if free. Ignore all tag monotonicity
restrictions in this first count.

Give a branch weight $\varphi^u$ when u bits remain pending.
Let l be the number assigned at a given step. If $l=0$ the
weight increases by at most a factor $\varphi$. If $l\ge1$,
at most $2^{l-1}$ of the assignments permit a new free bit,
because fixing all but one pending bit leaves a unit coefficient
on the last one **among those assigned now**. The total weight
multiplier is therefore at most
$$
          \varphi^{-l}2^{l-1}(1+\varphi)
                  =\varphi(2/\varphi)^{l-1}.
$$
The possible k are two consecutive integers. At most one of
them can have lag greater than one, since $2\not\equiv\pm1$
modulo nine. Hence at most two bits can be assigned at a step.
The number of steps with two is bounded by the smaller of the
two calendar counts, $(m+o(1))n$ by equidistribution. If the
two lags coincide there are no such steps. At termination at
most $\max r_t=O_q(1)$ bits still await assignment. This proves
the first entry of the minimum in (2).

## 2. Combining the two triangle restrictions

Independently, keep an edge $i,i+1$ when at least one winding
there is one. For a connected run of j vertices the number of
backwards continuations is at most the Fibonacci number $F_{j+2}$
with $F_1=F_2=1$. Indeed a vertex has at most two bit pairs.
If there are two, the two possibilities differ on both tracks.
On a kept edge, one of them has zero on a restricting track and
so allows at most one pair at the preceding vertex by (1).
This proves the Fibonacci recursion, starting from bounds
one and two on lengths zero and one. Additional restrictions
can only decrease the count.

Use $F_{j+2}\le(2/\varphi)\varphi^j$ for $j\ge1$, by induction.
The fraction of kept edges is the length of the union of
two circular intervals of length $2-\gamma<1/2$ displaced by
$\delta$, up to $o(1)$. It is
$2-\gamma+\min(2-\gamma,m)+o(1)$. Multiplying over runs proves
the second entry of the minimum. The two entries meet at
$m=(\gamma-1)/2<2-\gamma$, giving (2).

With deleted dates the second bound loses at most two edges
per deletion. For the first bound one can simply keep
backward time moving, with the same propagation of coefficients
through each prescribed equation. No free bits are created
at a deletion. Even allowing a factor four for assignments
there changes the log count by $o(n)$.

## 3. Application to shifted columns

On a primitive positive cycle with odd states $s\le x_i<4s$
the folded pairs in [RATIO_WORDS §1](RATIO_WORDS.md) have (1)
at a hit $x_{i+h}=q x_i$. On any $O(\log s)$ dates before
or after the hit the calendars differ from the fixed rotations
in $o(\log s)$ places, uniformly in phase, by the phase argument
there. At a forward endpoint the integer D has size $O_q(1+n)$
for n steps from the hit. Indeed $D_0=0$ there and every
partial product of $3/2^{b_i}$ over the window is bounded by
the folded height ratio and the positive corrections. The tag
increments are bounded. Thus the additional terminal values cost
only $2^{o(n)}$ possibilities on intervals of length comparable
to $\log s$. One can record the exceptional positions and their
finite tag data at the same subexponential cost.
The bound applies on either side of a hit, also on subintervals
with either end specified. In the latter case a prescribed
initial discrepancy needs a size bound to use the terminal
count, as in this application.

For the last numerical comparison in (2), use
$\gamma<1.585$ and $a<0.6943$, verifiable by powering
$3^{200}<2^{317}$ and $\varphi^{10000}<2^{6943}$ using the
Fibonacci recurrence. The unconditional comparison
$0.784<\gamma/2$ leaves a small margin. A further estimate
on how many words can occur in the same cycle is needed to
exploit this margin.
