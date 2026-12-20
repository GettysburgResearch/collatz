# A positive fraction pass both tests, even with specified continuation bits

**Proposed conditional theorem, 20 December 2026.** This is a written
argument using results proposed on two other branches. The new
deterministic restrictions and the computer-assisted estimate are in
[Late](LATE.md). The population statement has not been formalized.
It gives a limitation of finite tests, not a proof of permanent survival.

## 1. Statement

Let $p=\log_3 2$, $H=h_2(p)$ in bits and $M_n=2^{Hn}(1+n)^{-3/2}$.
Use [the shortcut map](CLOCK.md). For $0<y<2^n$ write $V=E_n(y)$.
For every sufficiently large $n$ consider these simultaneous conditions.

* $y\equiv1\bmod9$ is odd and $E_i(y)>y$ for $1\le i\le n$.
* **No** smaller positive integer reaches $V$ in **any** number of
  steps. This includes multiples of three and arbitrarily late arrivals.
* At the common endpoint $V$, the unrestricted unit optimizers at
  times $n,n+1,n+2$ are respectively $y,2y,(4y-1)/3$. Each therefore
  wins at every earlier date on its own path. These are all the
  comparisons of the [required run](RUN.md) up to the indicated endpoint.

There is an absolute $\delta>0$ such that, for any $b,s\ge0$ with
$b+s\le\delta n$, **each** prescribed string of $b$ leading bits of
the $n$-bit input and $s$ subsequent parities after date $n$ has

$$
                      \asymp 2^{-b-s} M_n                         \tag{1}
$$

such launches. All constants are uniform in the two strings. More
precisely, a single subset defined in §6 has mass $\gg M_n$ and its
cell counts equal $2^{-b-s}$ times its size with arbitrary inverse
polynomial relative precision on shrinking the allowed fraction.
This last relative precision is for the subset.

Setting the leading bits to zero puts the deadline a small linear
fraction beyond the available input bits. The lower bound has the
same order as the entire strict growth population in that cell.
The constants can be very small and the thresholds are ineffective.

## 2. Inputs and what changes

Use the following proposed estimates with their stated inputs.
All links here are frozen.

* [#252, Relative (1)][relative] gives joint equidistribution of a
  prescribed leading cell and a fixed number of trits while retaining
  the middle pair record. [Pairs §§2,4][pairs] give the signed
  comparison and early localization of a successful deletion.
* [#252, Floor (2),(9)][floor] controls the least incoming launch
  at **each** remaining time, with a constant uniform in the forced
  prefix length as specified there. [Profile (2)][profile] transfers
  a finite table and the unrestricted ancestry flag to the desired
  cells. [Ancestors §3][ancestors] explains the last entrance argument.
* [#248, Tail (1)][tail] bounds starts remaining above half their
  value through an additional $d$ steps by
  $O(M_n\exp(-c\min(d,n)))$ in the $n$-bit range. Its unlimited
  ancestry lower bound is not needed here.

The scale of the prefix is important. We force a **constant** run of
ones, pay for the whole suffix by a bounded reciprocal sum, and use
a trit sieve with a mass bound independent of the late cutoff. Thus a
constant fraction survives before the large-clock estimate is applied.
The fixed prefix also makes the sufficient conditions in §6 visible in
the polynomial table.

## 3. Deterministic construction

Let $X=2^r u-1$ have $r$ initial ones. Take a suffix of length $m$ and
write $A_i=3^{r-i}u-1$, $Y=E_m(A_0)$, $q_0=Q_m(A_0)$. Call
$i\in[0,r]$ successful if $E_m(A_i)=Y$ and $Q_m(A_i)=q_0+i$.
Take the greatest successful $h$, put $R=r-h$, $y=2^R u-1$, $A=A_h$.
Then $t=R+m$, $E_t(y)=Y$ and $Q_t(y)=r+q_0$.

Write $b_l=b_l(Y)$ as in [Late](LATE.md) and $C=\sum_{l=0}^m 1/b_l$.
It is sufficient that

$$
 R\ge1024,\quad \min_{l\le m} b_l>y,\quad
             1+(A+1)(e^{C/3}-1)<(4/3)^R.                         \tag{2}
$$

We show (1)–(2) of Late, including the comparison against nonunits.
For $E_m(W)=Y$ let $\mathcal R(W)=2^mY/3^{Q_m(W)}-W$.
Telescoping along the path from $W$ gives
$0\le\mathcal R(W)\le W(e^{C/3}-1)$. Thus

$$
 \frac{2^tY}{3^{Q_t(y)}} =
 y+1+(2/3)^R(\mathcal R(A)-1)<y+1+(8/9)^R .
$$

For completeness, adapt the signed argument of Pairs to the summed
bound. Suppose $E_t(w)=Y$, $Q_t(w)=Q_t(y)-j$ with $j\ge0$, and
$w<3^j y$. Put $v=3^j(y+1)-w>3^j$ and $v_i=-T^i(-v)$ using the
integer extension. The first $R$ parities agree for $w$ and $-v$.
Let $b$ be the number of zeros there, $d=b-j$, $W=E_R(w)$. Then

$$
 W=3^{-d}(A+1)-v_R,\quad Q_m(W)=Q_m(A)+d,\quad
 3^d v_R=1-\mathcal R(A)+3^d\mathcal R(W)
       \le 1+(A+1)(e^{C/3}-1).
$$

If $v_i$ never reaches 1 through $R$, a one multiplies the magnitude
by at least $4/3$ and a zero halves it. This gives
$3^d v_R>(3/2)^b(4/3)^{R-b}\ge(4/3)^R$, impossible.
Thus $v_R=1$ since 1 is fixed for the magnitude map. Also
$1\ge v/2^b>3^j/2^b$, so $0<d\le R$. This makes $h+d$ successful
since $W=A_{h+d}$, a contradiction. This proves the capped comparison.
The deadline lemma and the trit sieve now apply. The first $R$ steps
grow and every subsequent value through $Y$ is at least the
corresponding $b_l>y$.

## 4. A lower bound independent of the fixed late cutoff

Take $m=n$, keep $X<2^n$ at word length $N=n+r$ by prescribing $r$
leading zeros, and require a strictly positive suffix word of length
$n$ following the $r$ initial ones. Positivity here means
$Q_i\log_2 3-i>0$ on every nonempty prefix of the suffix. Use the
following selection order.

1. Choose a fixed $D\ge2$ so large that, for each fixed $r$ and
   sufficiently large $n$ depending on it, the fraction failing

   $$
      b_l \ge A_* (1+\min(l,n-l))^2 / D,\quad
      A_*=(3/2)^r X,\quad 0\le l\le n                              \tag{3}
   $$

   is below $1/200$, by Floor (9) including its uniformity in the
   fixed $r$ for the first error term.
2. Choose fixed $r$ sufficiently large depending on $D$. Since
   $A_h\ge b_n$ and $A_h+1=3^{-h}(3/2)^r(X+1)$, one has $3^h\le2D$
   on (3). Put $R_0=r-\lceil\log_3(2D)\rceil$. Take $R_0\ge1024$,
   $(3/2)^{R_0}>4D$ and $(4/3)^{R_0}>1+6D$. Indeed (3) gives
   $C\le4D/A_*$, so $e^{C/3}-1\le 2C/3$ and $A+1\le2A_*$.
   Thus (2) holds. The same numerical choices work with any
   $R\in[R_0,r]$ as the initial length and $h=0$.
3. For **any** fixed $K$ require $y$ to be in the good residues of
   Late §2 for cutoff $K$. We justify that this retains at least
   $1/50-o(1)$ of the population **before discarding** failures of
   (3), even though $h$ depends on the trajectory.

Here are the details for step 3. The largest success $\widehat h$
detected by fusion on the initial eighth of the suffix agrees with
$h$ off a negligible set by Pairs §4. Indeed use its first iid
Bernoulli-$p$ segment argument over the whole suffix, with no final
change of bias and no arbitrary post-horizon segment. Each $i\le r$
is fixed. The initial gap is $i$, the second state is
$3^{-i}(A_0+1)-1$, and fusion means equality with count difference
$i$. All early tests use only the binary prefix, since division by
three is defined on binary residues. The exceptional probability
under the iid law is smaller than any inverse power. Conversion to
counting on positive words loses at most $O(n^{3/2})$ by their
per-word probability $\ge2^{-Hn}$ and the ballot lower bound.
The fixed leading condition costs only another constant.

The positive suffix condition is readable from the pair record up to
$o(M_n)$ exceptions by the pair-start truncation of Floor §4.
Specifically, keep the visible positive tests and require all hidden
pair starts to have height greater than two relative to the suffix
origin. This guarantees positivity in the pairs. The missing positive
words cost $O_r(M_n N^{-1/2})$. The initial forced ones and the
early tests are visible. Apply Relative (1) on positive words of
length $N$. On each retained record the transformation
$X\mapsto (X+1)2^{-\widehat h}-1$ permutes residues modulo
$3^{\max(K,2)}$. Thus the good fraction in the specified leading
cell is at least $1/50-o(1)$. Here all $r,D,K$ are fixed as $n$
grows. The error can depend on them. This uses no independence
assumption about the floor event. Finally discard failures of (3)
by subtraction, and bounded values of $y$ if necessary.

By Floor §4 or the same leading-cell calculation the starting
population has order $2^{-r}M_n$. Each $y$ has at most $r+1$
preimages. Hence at least $c_* M_n$ distinct $y<2^n$ remain,
with $c_*>0$ independent of the fixed $K$, for sufficiently large
$n$ depending on $K$. Since $t=n+R$, excluding a smaller launch
through $t+K$ at $Y$ excludes one through $n+K$ at $V=E_n(y)$ by
appending $R$ steps. The map $y\mapsto V$ is injective on this set.

## 5. Removing the incoming deadline

Choose $K$ so large that the loss below is less than $c_* M_n/2$ for
large $n$. If a smaller start arrives at $V$ by $2n$, take the least
positive such start $z$ among arrivals by $2n$. Its arrival time is
$n+d$ with $K<d\le n$. It stays at least $z$ through arrival,
since a smaller state would itself qualify. For each $d$, $(z,d)$
determines $V$, hence $y$. Tail (1) summed over $d$ bounds this loss
by $O(M_n e^{-cK})$.

Discard also $y$ not going below $y/2$ by time $2n$, costing
$O(M_n e^{-cn})$. If a smaller launch reaches $V$ but none does so
by $2n$, let $v$ be the last state below $y$ on this incoming path.
It has remaining length $j>2n$, satisfies $y/2\le v<y$ and stays
at least $y$ after leaving $v$ through arrival. Following $V$ along
the original path now takes it below $v$ within $n$ further steps.
Thus the first drop below $v$ determines $j$ up to at most $n$
possibilities. Each $(v,j)$ determines at most one $y$, and Tail (1)
at $2n$ bounds the loss by $O(n M_n e^{-cn})$. This proves the
unlimited claim at the bit horizon. The order of choosing $K$ and
$n$ avoids interchanging a limit with a sieve over unbounded trits.

## 6. A sufficient event visible in the incoming table

On the strict growth population at length $n$, impose unlimited
least ancestry of $V$, $y\equiv1\bmod9$, and for **some**
$R_0\le R\le r$ impose an initial run of $R$ ones and

$$
 b_l(V)\ \ge\ (3/2)^R y\, (1+\min(l,n-R-l))^2/D
                \qquad(0\le l\le n-R).                            \tag{4}
$$

This event contains the launches retained in §5. Indeed append $R$
steps to each arrival at $V$ to apply (3) at $l+R$ for $Y$.
The new distance to the nearer end is no larger, and
$(3/2)^R y\le(3/2)^r X$.

Conversely this event suffices. In §3 start anew at $X=y$ with
$r=R$ and $m=n-R$. A successful deletion $i>0$ would give the
smaller launch $2^{R-i}u-1$ reaching $V$ at $n-i$. A zero launch
cannot reach positive $V$. Unlimited least ancestry therefore forces
$h=0$. By (4) and the numerical choices of §4, (2) holds, so
[Late §1](LATE.md) gives the required three minima.

All these tests are visible to Profile (2). The short initial run is
in the revealed prefix. The threshold in (4) is a rational multiple
of $y$ with polynomially bounded numerator and denominator, since
$D,r$ are fixed integers. Absence of any launch strictly below it
is one of the table tests, summed over all trits and odd counts.
The residue of $y$ and the unrestricted ancestry flag are retained.
Apply Profile (2) to this event of positive relative mass. This
proves the stated relative precision in every fixed leading and
continuation cell, using the parity bijection for the bits of $V$.
The corresponding upper bound on all growth survivors follows
from Relative (1). This completes the conditional argument.

**Limit.** The continuation word is prescribed after the comparisons
end. Its presence does not extend optimality or growth through that
word. The theorem does not give any fixed positive integer that wins
forever, and the least permanent winner of [Run](RUN.md) need not
itself be the least ordinary ancestor.

[tail]: https://github.com/GettysburgResearch/collatz/blob/99af3aa00e7ccfb089d7abb5fa3eb3bbe6671c5c/research/complexity-20261220/growth/TAIL.md
[relative]: https://github.com/GettysburgResearch/collatz/blob/193c852b2d0d3f1ca1057d91326c3bf1bd060c7f/research/survival-mixing-20261220/RELATIVE.md
[pairs]: https://github.com/GettysburgResearch/collatz/blob/193c852b2d0d3f1ca1057d91326c3bf1bd060c7f/research/survival-mixing-20261220/PAIRS.md
[floor]: https://github.com/GettysburgResearch/collatz/blob/193c852b2d0d3f1ca1057d91326c3bf1bd060c7f/research/survival-mixing-20261220/FLOOR.md
[profile]: https://github.com/GettysburgResearch/collatz/blob/193c852b2d0d3f1ca1057d91326c3bf1bd060c7f/research/survival-mixing-20261220/PROFILE.md
[ancestors]: https://github.com/GettysburgResearch/collatz/blob/193c852b2d0d3f1ca1057d91326c3bf1bd060c7f/research/survival-mixing-20261220/ANCESTORS.md
