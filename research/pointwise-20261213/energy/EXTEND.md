# A longer range at 128/27

**PROPOSED corollary.** Use the ordinary odd cycle and notation of
[the four-segment proof](README.md). If
$$
  8192\le \log_2 s\le 68\,745\,201 ,
$$
more than $p/32768$ distinct odd states exceed $128s/27$. For
$z\ge 2^{21}$ in this range the fraction improves to $1/16384$. The
part above $2^{21}$ **in the logarithm** is source-qualified
by the two middle list bounds in 171 rows of the
[PR 228 occupation receipts](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/coordinator/occupation_lattice_receipts.txt).
The part through $2^{21}$ uses the same fresh shifts as the main
theorem. There is no ceiling assumption.

## Distinguishing the two groups

Mark $x_i>128s/27-3$. In each group $TBB$ allow grade one only
in the first $B$, while in $TBBB$ allow it in the first two.
The second rule follows from [BLOCKS §1](BLOCKS.md), since the
threshold is below $81s/16$. For the short group, suppose an
unmarked one occurs in the second $B$ at date $i$. The three
windings are $122$ including the next $T$. The last two have
$c\le4$ whether or not they are marked. Hence
$$
 128s\le32Y_{i+3}=27x_i+9+6c_{i+1}+8c_{i+2}
              \le 27x_i+65\le128s-16,
$$
an impossibility.

This is case 3 of [transfer.py](transfer.py). For $g$ complete groups
covering $l'$ dates the number of long groups is $(l'-5g)/2$.
The full-group upper log cost is
$$
 \tfrac{3.907}2 l'+(.632+.970)g+.776(l'-5g)/2 .
$$
Here the coefficient of $g$ is negative. With
$g\ge.169924l'-2$ this is less than $2.285l'+1$.
In the partial-group check the two extra costs are 1 and 3.
Thus one may take $r=2.285$, $f=6$ in (2) of the main proof.

Use $t=13$ for the fresh range and $t=12$ for the upper range.
Put $\tau=2^{-t}$. If at most $\tau p/4$ states exceeded $128s/27$, the
marks would number at most $\tau p/4+2$, since the added interval
of length three contains at most two odd integers. This is less
than $\tau p/3$ by the clock bound. The
same more-than-half argument still works since $1/3+2\tau/3<1/2$.
[extend.py](extend.py) checks the strict comparison at this cost.

## Converting the older lattice inputs

The [stored suffix](upper_lists.txt) is copied from PR 228 above,
starting with the first upper endpoint at least $2^{21}$. The
source file has SHA-256
~~~text
cc83666add1ca1569ae8b0443edc8a9c36e189a081578ef806b11fac50a5ce48
~~~
Each row gives the upper endpoint $Z$ followed by two integer list
bounds in bits. Use its original $l=\lceil Z/(3\gamma)\rceil+3$
and $h=\lfloor4l\gamma\rfloor-Z-2$, one below the original
quantization exponent. The outer lists work as in the main proof
with $r+9\le h$. For either middle segment use the notation of
[the original list checker](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/creative/check_long_exact_four.py).
Specifically, for $M=2^u,\ R=3^v\bmod M$ the receipt supplies
the existence of a coprime approximant $w/q$ with $1\le q\le2^k$,
$k=u+3-h$, such that the recorded bound is
$$
 1+\max(0,k-(q_b-1))+
 1+\max(0,q_b+2+\max(d_0,e_b)-u)
$$
or larger. Here $q_b,e_b$ are the bit lengths of $q,|qR-wM|$,
and $d_0=r+1+\operatorname{bitlength}(2l)$.

The possible $y$ occupy fewer than $2^k$ consecutive integers, so
the first term bounds the log of the number of blocks of $q$
points. Within one such block the residues $Ry\bmod M$ are within
$|qR-wM|$ of a translated grid with spacing $M/q$. Our new diameter
satisfies $|D|<2^{d_0+1}<M/2$. Thus each $y$ has at most one $D$,
and at most
$$
 1+2q(2^{d_0+1}+|qR-wM|)/M
$$
grid points can contribute. The second term **plus one bit** covers
this count in logarithms. We charge that bit on each middle list.
This uses the previous approximant sizes only. Its two-grade energy
and source bounds are replaced throughout.
## A nine-step test reaching 19683/4096

**PROPOSED, same 171 prior list inputs.** For
$2^{21}\le z\le68\,745\,201$ more than $p/65536$ odd states
exceed $(19683/4096)s$. In particular this exceeds $4.8s$.
For $2048\le z\le2^{21}$ the stronger thresholds $5s$ or
$81s/16$ in [WIDE](../cycle/WIDE.md) and the
[main proof](README.md) give more than $p/131072$ above this
same threshold.

Mark only visits strictly above the new threshold. As in level
two of [BLOCKS](BLOCKS.md) an unmarked grade one can occur only
at the first two calendar ones of a group. Its true phase satisfies
$$
               \theta_i\le\log_2(19683/16384)=9\gamma-14.
$$
Use the same padded winding calendar as before. A calendar one
with nine preceding windings of sum 14 cannot have this grade,
since the true phase would exceed $9\gamma-14$ by the strictly
positive corrections. No extra data are needed to apply the test.

Consider the **second** one of a short group. Its next three
windings, including itself and the next $T$, are $122$.
Hence in any mechanical realization the phase $f_i$ at that
position is at least $5-3\gamma$. If $f_i\ge9\gamma-14$ then
its nine previous windings sum to 14 whenever available, since
$f_{i-9}=f_i-(9\gamma-14)$. Thus one may restrict a short group
to the level-one rule except at visits to
$$
                    [5-3\gamma,9\gamma-14)
$$
or when fewer than nine previous dates are available. Use the
level-two rule at such exceptions and in every long group.
Marked tags are still replaced by two as in BLOCKS.

The interval length is $\delta=12\gamma-19$. In $l'$ consecutive
dates of complete groups, the number of exceptional short groups
is at most $\delta l'+12+9$. Indeed put
$u_i=\{f_i-(5-3\gamma)\}$ and extend the mechanical orbit in
both directions. Its interval indicator is $\delta+u_{i-12}-u_i$,
so the error from summation is at most 12. The first nine dates
cover the missing past.

Use the weight vector of level two throughout. The extended
[integer check](extend.py) gives full-group extra cost at most
$1.003$ bits on restricted short groups, compared with $1.790$
on the others. With $g\ge .169924l'-2$ full groups their total
log cost is at most
$$
 \tfrac{3.907}{2}l'+(.632+1.003)g+
          .787\big((l'-5g)/2+\delta l'+21\big)
                                      <2.306l'+18 .
$$
Use the old level-two partial groups on at most twelve dates,
adding at most $2.5+12(2.366-2.306)$ bits beyond the new rate.
Thus $r=2.306,\ f=24$ suffice in the main proof. Take $t=14$.
For the prior list inputs the smallest margin is $29141869/16000$
bits. This proves the assertion with the same source qualification
as above.
