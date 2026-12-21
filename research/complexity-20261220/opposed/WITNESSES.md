# How far apart must the two clocks be?

**PROPOSED.** We quantify the opposite merger requirements of
[PR 249, Clocks][clocks]. One side uses elementary parity
counting only. The sharper negative side assumes the uniform
inverse estimate described below. Neither side needs a
computational cutoff.

Use the shortcut $T(2a)=a$, $T(2a+1)=3a+2$, and
$Q_r(y)$ the odd departures among the first r steps.
For any meeting $T^a y=T^b x$ set
$$
 U_x(y)=Q_a(y)-Q_b(x),\qquad V_x(y)=a-b,\qquad E_x(y)=V_x(y)-U_x(y).
$$
Write $M=\log_2 X$, $\gamma=\log_2 3$, $\kappa=\gamma-1$,
$B=2-\gamma$. Put $\beta_*=a_*-\gamma=0.05683162\ldots$ where
$$
  a_*\log_2 a_*-(a_*-1)\log_2(a_*-1)=\gamma,\qquad a_*>1 .
$$
This notation for $a_*$ is local to this note and
[Images](IMAGES.md). The inverse assumption is that for every
fixed $a>a_*$, at every sufficiently large d, every positive odd
unit modulo three admits an odd ancestor d odd returns earlier
using $\lfloor ad\rfloor$ shortcut steps. This follows from
[PR 230, Supplied (1)][supply] **under its block and supplied-state
hypotheses**. It is used on the negative side below. Its hypotheses
are not checked here.

## 1. The restrictions

In any escaping component and for every sufficiently large
integer X use the same odd witnesses as Clocks
$$
 X\le x_+<3X/2,\quad x_+\equiv3\pmod4,\qquad
 X\le x_-<16X/3,\quad x_-\not\equiv2\pmod3 .
$$
Subscripts $+$ and $-$ on clock differences denote these launches.

**Theorem.** For each fixed $\epsilon>0$ there is a set
$\mathcal B_X\subset[1,6X]$ of $O_\epsilon(X^{1-c_\epsilon})$
integers, $c_\epsilon>0$, independent of the component and of
the witnesses. For **every** member y of the component in that
interval outside $\mathcal B_X$, at all meetings,
$$
\begin{aligned}
        U_+(y)&\ge (1/\kappa+1/B-\epsilon)M,\\
       -U_-(y)&\ge (1/\beta_*-1/B-\epsilon)M.                     \tag{1}
\end{aligned}
$$
The corresponding bounds on $V_+,-V_-$ and $E_+,-E_-$ hold
with the leading constants multiplied by $\gamma$ and $\kappa$
respectively before subtracting $\epsilon$. The leading odd-clock
constants are $4.118932\ldots$ and $15.186417\ldots$.
In particular this applies to smaller partners of either witness,
including even launches. For just
$$
                   U_+\ge4M,\qquad -U_-\ge15M                     \tag{2}
$$
one can take $c=5\cdot10^{-9}$. These are differences of clocks.
A lower bound on the time to the first meeting alone would be
weaker.

The exceptional count is absolute. If also using the positive
ordinary density of an escaping component in
[Staircase §2](../orbit/STAIRCASE.md), the proportion lost within
each fixed component has a power saving too. No such density
input is needed for (1) or (2).

Without exceptions the two witnesses themselves satisfy
$$
   U_{+}(x_-)
       \ge (1/\kappa+1/\beta_*-o(1))M=(19.305349\ldots-o(1))M.
                                                                    \tag{3}
$$
Thus their total and even clock gaps are at least
$(30.598255\ldots-o(1))M$ and $(11.292905\ldots-o(1))M$.
A second consequence is a test on **one trajectory**. For every
fixed $\beta>\beta_*$,
$$
       T^r x_-\gg_\beta X 2^{-\beta Q_r(x_-)}
                   \qquad\text{at every } r\ge0 .               \tag{4}
$$
To reach a fixed bounded set would require at least
$(1/\beta_*-o(1))M$ odd departures. This uniform statement
allows arbitrarily large excursions before the first drop.

## 2. Deterministic bounds at any observed small iterate

Number the phases by integers as in [Clocks §1][clocks]. At
each odd departure the phase i increases by one, and at each
even departure it stays fixed. In a meeting $U_x(y)=i_x-i_y$.
Let $m_i$ be the least positive integer of each phase. It is
odd. With L,R the leftmost and rightmost indices where $m_i<X$,
the witnesses are the least $m_i$ to the right of R and the
least to the left of L respectively. Thus for any $z<X$ in
the component, $i_-<i_z<i_+$.

The odd return gives $m_{i+1}+1\le(3/2)(m_i+1)$. The inverse
assumption gives, uniformly for $d\ge0$,
$$
                 m_{i-d}\le C_\beta 2^{\beta d}m_i.
$$
Indeed if $3\mid m_i$, first replace it by $4m_i+1$, which has
the same next odd iterate, then use the ancestor with
$a=\gamma+\beta$. Its actual size is bounded by the
multiplicative part of the inverse formula. At bounded depths
use the elementary adjacent bound $m_{i-1}\le16m_i/3+1$.

Now for **any** y in the component use $z=T^r y<X$, $q=Q_r(y)$.
The preceding estimates give
$$
\begin{aligned}
 U_+(y)&\ge q+\kappa^{-1}\log_2((X+1)/(z+1)),\\
 -U_-(y)&\ge -q+\beta^{-1}\log_2(X/(C_\beta z)).
\end{aligned}                                                      \tag{5}
$$
The first inequality uses only forward propagation. Adding for
a fixed small y with $r=0$ proves (3) on taking
$\beta\downarrow\beta_*$. Taking $y=x_-$ proves (4).
For the total and even clocks use
$$
    V_x(y)-\gamma U_x(y)=\log_2(y/x)+O(1)
$$
from [Clocks §2][clocks] or [Staircase §1](../orbit/STAIRCASE.md).
Only a uniform finite correction is needed. In (1) remove also
$y<X^{1-\eta}$ with fixed $\eta$ sufficiently small and start
with smaller $\epsilon$.

## 3. A finite set of exceptional prefixes

Here is an elementary construction, to make the power and the
one-partner version of the obstruction explicit. Fix
$0<\theta_-<1/2<\theta_+<1/\gamma$, $0<\delta<1$, and put
$$
 L_0=\lfloor\delta M\rfloor,\quad d=1-\gamma\theta_+>0,\quad
 I=1-\max(h_2(\theta_-),h_2(\theta_+)),
$$
where $h_2$ is binary entropy in bits. Define
$D_r=r-\gamma Q_r(y)$, and mark every record where this exceeds
all earlier values, including zero as a record. Reject y if
at any record
$$
 r\le(2+1/d)M,\qquad D_r<M-L_0,
$$
some length $dL_0\le n\le L_0$ has
$Q_n(T^r y)/n\notin[\theta_-,\theta_+]$.
Among all $y\in[1,6X]$ this rejects at most
$$
                        O(M^4 X^{1-I d\delta}).                  \tag{6}
$$

Indeed at a record with $Q_r=q$ and $z=T^r y$,
$$
          y=2^{D_r}z-\tfrac13\sum_{i<r:T^iy\text{ odd}}2^{D_i}.
$$
Each summand is at most $2^{D_r}$. In particular
$z\le6X2^{-D_r}+r/3\le7X2^{-D_r}$ for large X because
$X2^{-D_r}>2^{L_0}$. Each z has at most
$(r+1)2^{D_r}$ such preimages for these fixed r,q. For fixed n
the parity bijection modulo $2^n$ and the binomial tail bound
leave $O(X2^{-D_r}2^{-I n})$ bad z, since a full period fits.
Summing over the $O(M^2)$ pairs r,q and $O(M)$ lengths gives
(6). This proof applies before any choice of a component.

For a nonrejected y, start at record zero. Until $D_r\ge M-L_0$,
take the date maximizing the drop in the next $L_0$ steps.
It increases the drop by at least $dL_0$, by the grade at
$L_0$, hence has length at least $dL_0$ because each step adds
at most one. It is a new record. This stays within the tested
dates since at most $M/(dL_0)+1$ blocks are needed. Every selected
block has odd fraction in $[\theta_-,\theta_+]$, hence so does
their concatenation. At the resulting record
$$
 M-L_0\le D_r\le M,\qquad
 \frac{\theta_- D_r}{1-\gamma\theta_-}\le q\le
 \frac{\theta_+ D_r}{1-\gamma\theta_+}.
$$
If y lies in an escaping component, $z\ll X2^{-D_r}$ by the
bounded correction and the exact multiplier for corrected height,
so $z<X$ for large X. Alternatively the affine estimate gives
$z\ll M X2^{-D_r}$, costing only $O(\log M)$ in (5).
Substitution in (5) yields lower coefficients
$$
 (1-\delta)\left(\frac1\kappa+\frac{\theta_-}{1-\gamma\theta_-}\right),
 \qquad
 (1-\delta)\left(\frac1\beta-\frac{\theta_+}{1-\gamma\theta_+}\right)
$$
up to $o(1)$ when both are positive. Sending the proportions
toward one half, $\beta$ toward $\beta_*$ and $\delta$ toward
zero proves (1). For (2) take
$(\theta_-,\theta_+,\delta,\beta)=(.498,.502,.004,.0569)$.
Then $d>.20$, $I\ge 2(.002)^2$ by the second derivative of
binary entropy, and the coefficients exceed 4 and 15.
See [exact comparisons](check_witnesses.py).

## 4. What would suffice

On unboundedly many scales one may cover **either** candidate
interval from §1, with its stated residue filter, by giving
each candidate x one smaller partner y outside the rejection
set of §3 for (2), with a meeting violating its respective
inequality in (2). The choice of interval may depend on the
scale. This suffices to exclude escape, allowing violations
even when all three clock **signs** agree with Clocks. It
is enough instead to find more than $X^{1-4\cdot10^{-9}}$
distinct smaller violating partners per candidate without
testing their records. The implied large-scale threshold is
ineffective under the inverse assumption.

The simpler pointwise bounds (5) are useful too. For example,
many y generated as nearby inverse branches of x inherit part
of its unusual path, and cannot be treated as random draws.
No such covering sequence or forced violation is proved.

[clocks]: https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/CLOCKS.md
[supply]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/SUPPLIED.md
