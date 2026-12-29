# Reading a label at nearby odd counts

**Explore · PROPOSED.** Use $T(2n)=n,\ T(2n+1)=3n+2$.
A label $f:\mathbb N_{>0}\to\{0,1\}$ is eventually invariant if
$f(Tn)=f(n)$ for all $n$ above some fixed cutoff. We use the
[scalar synchronization bounds (2) and (P)][pair] of PR 248, following
David Leen, and the contraction argument of [Reference §3][reference].
We give the specialization here because its uniformity under a later
choice of the odd count is important. Write
$$
 \gamma=\log_2 3,\qquad \alpha=1-\gamma/2,\qquad Rv=\{v+\gamma\}.
$$

Let $m$ be a positive integer tending to infinity, $v$ uniform on
$[0,1)$, $Z=2^{m+v}$ and $f_m(v)=f(\lfloor 2^{m+v}\rfloor)$.
Partition $[0,1)$ into half-open binary cells of length
$2^{-m-\lceil m^{2/3}\rceil}$. For any fixed $K,D>0$, $0<\xi<1$
and integer $|k|\le K\sqrt m$, the following holds outside cells of
total length $O(\xi)+o(1)$, uniformly in $k$.

* Throughout each retained cell $f_m(R^k v)$ is constant.
* For **all** $v$ in the cell, all integers $|j-\alpha k|\le\xi\sqrt m$,
  and all positive integers $z$ with $|z-3^jZ|\le m^D$,
  $f(z)=f_m(R^k v)$.

The implied constant on $\xi$ is absolute. The limiting error may depend
on $K,D,\xi$ and the cutoff. We do not claim a simultaneous bound over
all the centers $k$.

## 1. Simultaneous reading around an unnormalized center

Let $j_0$ be the nearest integer to $\alpha k$ (break ties upwards).
We first compare all the candidate $z$ to
$A=\lfloor3^{j_0}Z\rfloor$. Take
$j_* = j_0-\lceil \xi\sqrt m\rceil-2$.
At a sampled point use the anchor $W=\lfloor 3^{j_*}Z\rfloor$.
The variation of $3^{j_*}Z$ across its cell is $o(1)$, uniformly for the allowed centers.
Every candidate anywhere in the same cell, including $A$, is among
$$
       3^e W+c,\qquad 0\le e\le L=2\lceil\xi\sqrt m\rceil+4,
       \qquad |c|\le m^D+3^{L+1}.
$$
Use integer parameters. The anchor modulo $2^u$, $u=\lfloor m/3\rfloor$,
is within $o(1)$ in total variation of uniform. Indeed, before
rounding its density is proportional to $1/w$ on an interval of length
$2^{m-O_K(\sqrt m)}$ or larger. Group into periods of length $2^u$.

Here is the uniform merger calculation. On a uniform tape for $W$, after
$q$ bits have been read, each distinct affine label has the form
$3^p W_q+c_q$ in the unread quotient. With the center $\beta_0=0$ and
$\beta_{q+1}=(d+\beta_q)/2$ for the next bit $d$, use the residual
$B=c_q-3^p\beta_q$. It changes to $(3^aB+a)/2$ for the fresh parity
$a$ of that label. Hence its expected square root in absolute value
contracts by a factor $(1+\sqrt3)/(2\sqrt2)<1$ up to an additive constant.
Keep just one copy of each distinct affine label, and let $V_q$ be the
sum of $1+\sqrt{|B|}$ over these labels. At a fixed grade $p$ distinct
residuals differ by nonzero integers. Large residuals contract in this
weight by a fixed factor $\rho<1$ in expectation, and bounded residuals
have bounded aggregate weight per grade. Thus
$$
      \mathbb E V_{q+1}\le \rho\mathbb E V_q+C(1+L+q).
$$
Since $\log(2+V_0)=O(L+(1+D)\log m)$, after
$q_0=O(L+(1+D)\log m)$ dates we have
$\mathbb E V_{q_0}=O(1+L+q_0)$. Sort by grade at this date. For neighbors
at gap $g$, write the upper label as $3^g$ times the lower plus $c'$.
Then $c'/3^g=B_{\rm high}/3^g-B_{\rm low}$. Bound (2) in [Pair][pair]
gives conditional probability of failure to merge in state and grade
in the remaining $u-q_0$ steps at most
$$
      C(1+g+\sqrt{|c'|/3^g})/\sqrt{u-q_0}.
$$
Sum over neighbors, using that their gaps add to at most $L+q_0$.
The expected total is $O(\xi)+o(1)$. The constants multiplying $L$ here
are absolute. Every actual candidate has size $2^{m+O_K(\sqrt m)}$
and stays above the cutoff for $u$ dates since $Tz\ge z/2$.
If any two candidates in a cell have different labels, the simultaneous
merger must fail at **every** anchor sampled in that cell. This charges
whole bad cells to the same bound.

## 2. Returning to a common octave

For $l=\lfloor v+\gamma k\rfloor$ put
$C_k=\lfloor 2^{-l}3^k Z\rfloor$. We show $f(A)=f(C_k)$ outside
a set of measure $o(1)$. Simply moving the binary point in a rounded
integer by $O(\sqrt m)$ places could cost an order-$\sqrt m$ change
in the odd count. This explains the $\alpha$ in the statement.

On each of the at most two pieces where $l$ is fixed, consider a common
earlier real input $V$ and start one arm from $\lfloor V\rfloor$.
For $k>0$ take $V=3^{j_0}Z,\ s=l,\ p=k-j_0$. For $k<0$ take
$V=2^{-l}3^k Z,\ s=-l,\ p=j_0-k$. In both cases $s,p\ge0$,
$|p-s/2|\le2$, and the other arm starts from
$\lfloor3^p2^{-s}V\rfloor$. The case $k=0$ is immediate.
One can use a uniform fractional part of $V$ and independent uniform
low $s+u$ integer bits up to total error $o(1)$ in the two pieces.
Group full periods as above, charging the partial ends in absolute
measure even when one piece is short.

After $s$ steps from the earlier arm the two states have the forms
$3^{Q_s}w+c_1,\ 3^p w+c_2$, where $w$ is the unread quotient and
$\log(2+|c_1|+|c_2|)=O(s+1)$. The count $Q_s$ is binomial $(s,1/2)$
on the comparison tape. Apply [Pair (P)][pair] to the pair conditional
on the read bits and fractional part, oriented by grade. The displacement
after reorientation has logarithm $O(s+1)$, and the mean gap is
$O(\sqrt{1+s})$. Failure to join within $u$ more steps costs
$O(\sqrt{(1+s)/u})=o(1)$. All true inputs stay above the cutoff.
The value of $C_k$ is constant on each fine cell except on cells of
total length $O(2^{-m^{2/3}})$ by counting its floor discontinuities.
Together with §1 this proves both claims on the fine cells.

[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[reference]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/REFERENCE.md
