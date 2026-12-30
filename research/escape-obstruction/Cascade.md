# The partition test for an extremal mask admits nested fluctuations

**Explore · PROPOSED countermodel.** Use the notation and
normalization of [Packets §§1–3][pack]. We construct explicit
binary masks satisfying its deterministic partition inequality
on **all partitions at once**, with the required flat profile
and few switches. We also realize its conditional parity biases
and ordinary sumset upper bound by actual families of words.
This does not realize the upper bound for their ternary sumsets,
or the common-address families whose existence would imply
the conditions in Packets.

Thus even a partition chosen with full knowledge of the mask
cannot by itself contradict the necessary conditions in
Packets §1. No claim of equality in the flat inverse bound
is made. The construction below uses no arithmetic estimates
from that source.

## 1. Claim

Use binary logarithms, $\gamma=\log 3$, and the shortcut
$T x=(3^e x+e)/2$, $e=x\bmod2$. Fix
$$
  r_0<r<1/\gamma,\quad 3^{-r_0}=r_0,\quad
  x=3^{-r},\quad p=(1-r)/(1-x),\quad
  a=\gamma-1,\quad b=1-\gamma x,\quad c=1-\gamma r .
$$
Write $\kappa=a+b=\gamma(1-x)$, so $\kappa p-a=c>0$.
Here $1/2<x<r_0$, $0<p<1$ and $0<c<b<1$.

There are binary masks of lengths $m\to\infty$ with $o(m)$
switches and active length $p m+o(m)$. Write $A(t)$ for the
cumulative active length, with linear interpolation, and
$C(t)=\kappa A(t)-at$. Then $C(t)=ct+o(m)$ uniformly, and
for **every finite partition** into intervals $J=[s,u]$,
putting
$$
      w_J=\max_{s\le v\le u}\big(C(v)-C(s)\big),
$$
we have
$$
      \boxed{\displaystyle
      \sum_J\big(A(s+w_J)-A(s)\big)\ \ge\ pc m-o(m).}          \tag{1}
$$
The error is independent of the partition, including its number
of cuts. The single interval $[0,m]$ gives equality up to
$o(m)$ by the uniform profile. The same proof allows any fixed
$a,b,p$ with $a>0$ and $0<(a+b)p-a<b<1$.

## 2. Four equal children

Take an integer $N\to\infty$, put $\delta=1/N$ and round
$p$ to the nearest multiple $p_N$ of $\delta$ in $[0,1]$.
Choose $H=N^3$, $R=N^2$ and $m=R4^H$. Begin with the
constant density $p_N$ on $[0,m]$. At each of $H$ stages
divide each cell into four equal children. Give the children
of a density $\rho$ strictly between zero and one the densities
$$
                  \rho,\quad \rho+\delta,\quad
                    \rho-\delta,\quad \rho
$$
in order. At zero or one keep the parent's density on every
child. Denote by $f_h$ the level-$h$ density, $0\le h\le H$,
and by $f=f_H$ the final fractional density.

Each cell keeps its mean density in all later refinements.
At any level, neighboring cells differ by at most $2\delta$
in density. This holds within a single parent, and across a
parent boundary the two outer children keep the original
difference. Also the normalized integral of $f_h^2$ increases
by $\delta^2/2$ times the fraction of the previous level that
is still strictly between zero and one. Since this fraction
is nonincreasing, the terminal set $E=\{0<f<1\}$ satisfies
$$
                    |E|/m\le 2/(H\delta^2)=2/N .
$$

Take the final active mask to be $1_{\{f=1\}}$ on the unit
dates. It is constant in each leaf of length $R$, hence has
at most $m/R$ switches. Its total active length differs
from $p_Nm$ by at most $|E|$.

## 3. Uniformity within each tested interval

For any nondegenerate interval $J\subset[0,m]$ let
$\rho_J=|J|^{-1}\int_J f$. We claim that every subinterval
$J'\subseteq J$ satisfies
$$
       \left|\int_{J'} f-\rho_J |J'|\right|
                              \le 30\delta |J| .                \tag{2}
$$
Choose the finest level $h\le H$ whose cell length
$L=m4^{-h}$ is at least $|J|$. On $J$ the function $f_h$
takes at most two values up to endpoints, within $2\delta$
of each other. If $h<H$, then $L<4|J|$ and
$$
 \left|\int_{J'}(f-f_h)\right|
   \le 2\delta\sum_{i=h}^{H-1}m4^{-i}
   \le (8/3)\delta L .
$$
Indeed $f_{i+1}-f_i$ integrates to zero on every whole
parent, has absolute value at most $\delta$, and only two
partial parents can occur. The same estimate applies to
$J$ itself. At $h=H$ no refinement error occurs. Comparing
first to the mean of $f_h$ on $J$ proves (2).

In particular $A(t)=pt+O(\delta m)$ uniformly by taking
$J=[0,m]$ and allowing for $E$. For the partition inequality
use $0\le w_J\le b|J|$, and the endpoint lower bound
$$
  w_J\ge \max(\kappa\rho_J-a,0)|J|-\kappa|E\cap J| .
$$
Apply (2) on the prefix of length $w_J$ and remove the
fractional cells. The contribution of $J$ to (1) is at least
$$
       |J|\,\rho_J\max(\kappa\rho_J-a,0)
           -30\delta |J|-(1+\kappa)|E\cap J| .
$$
The function $\rho\mapsto\rho\max(\kappa\rho-a,0)$ on $[0,1]$
is convex, being the maximum of $0$ and $\kappa\rho^2-a\rho$.
Its argument has length-weighted mean $p_N$. Jensen's
inequality therefore gives (1) with an error $O(\delta m)$.

The uniformity here concerns the *relative length of the parent*
in (2). At the final scale almost the entire mask has resolved
into cells that are completely active or completely inactive.

## 4. Families of ordinary parity words on these masks

We can give every inactive date letter 1, and use a product
of uniform fixed-grade laws on active leaves. In a leaf of
length $R$, take $k$ nearest to $xR$, $x_R=k/R$, and keep
the words with grade $k$ and
$$
         \max_{0\le j\le R}|Q_j-x_R j|\le R^{2/3}
$$
where $Q_j$ counts the ones before position $j$ in the leaf.
The logarithm of their number is
$R H_2(x_R)+O(\log R)$ for binary entropy $H_2$.
Indeed under independent letters of bias $x_R$ the grade
$k$ is a binomial mode, of probability at least $1/(R+1)$.
The probability of any violation of the prefix condition
is at most $2R\exp(-2R^{1/3})$ by the bounded independent
sum inequality of Hoeffding and a union bound. Each word
of that grade has probability $2^{-R H_2(x_R)}$.

Let $V$ be uniform on the resulting family. Its entropy
is $pH_2(x)m+o(m)$, and the sum over active dates $j$ of
$$
       \mathbb E\big|\Pr(V_j=1\mid V_{<j})-x\big|
$$
is $o(m)$. In fact each leaf's divergence from the independent
law of bias $x_R$ is $O(\log R)$, so the chain rule, Pinsker's
inequality and Cauchy–Schwarz give the claim. All words have
the same total grade and satisfy, uniformly through time $m$,
$$
           Q_t=t-(1-x_R)A(t)+O(R^{2/3})=rt+o(m).
$$
Each word is realized by the shortcut on a positive integer
by the parity bijection, with no trajectory claim beyond the
specified length.

Finally use the chronological numerator
$$
       D(V)=\sum_{j:V_j=1}2^j3^{Q_m-Q_{j+1}},
       \qquad \mathcal D=\{D(V)\}.
$$
For each fixed integer $K\ge1$ its ordinary $K$-fold sumset
satisfies
$$
                         \log|K\mathcal D|\le p m+o(m).         \tag{3}
$$
The contribution of every leaf is its own numerator multiplied
by a common integer, since all leaf grades are fixed. Inactive
leaf contributions are deterministic. In an active leaf the
log size of every nonzero numerator term is at most
$R+O(R^{2/3})$ by $\gamma x_R<1$ and the discrepancy bound.
Thus there are at most $2^{R+O_K(R^{2/3}+\log R)}$ ways to
sum the $K$ contributions from that leaf. Multiply over
active leaves to obtain (3).

In contrast, for
$\mathcal Z=\{[2^{-m}D(V)]_{3^{Q_m}}\}$ with least residues,
we have **not** shown the cyclic sumset estimate
$\log|K\mathcal Z|\le p\gamma r m+o(m)$ of Packets (5).
That estimate concerns a different projection. This example
does not show the arithmetic extremal problem has a witness.

[check_cascade.py](check_cascade.py) checks finite masks,
the worst integral partition by dynamic programming, and
small fixed-grade leaves.

[pack]: https://github.com/GettysburgResearch/collatz/blob/6f306cac595ebc5741d269ac1c06cdcf44970d02/research/cycle-obstruction/Packets.md
