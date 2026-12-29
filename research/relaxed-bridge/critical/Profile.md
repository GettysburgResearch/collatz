# A bounded-error formula for the entire output population

**Explore · PROPOSED, source-qualified.** This uses [PR 251,
Flux][rec] and [Octaves §§1–2][oct] including their inputs.
We work at all physical output integers at once. No hypothesis
is imposed on any individual trajectory. In particular a ray
in the formula can be a cycle or can escape at any speed.

## 1. The decomposition

Let $T$ be the ordinary shortcut. Take $L=2$ and define
$\sigma_y$ as in [Parity](Parity.md), the first positive score
$11t-20Q_t(y)>0$. For $y>2$ let $H(y)$ be the limiting
incoming strict record weight from Parity (4).
Partition these integers into

* $\mathcal N$, where $\sigma_y$ is finite and $T^{\sigma_y}y>2$,
* $\mathcal Y$, all the others, the last record values above 2.

This **partition** needs only $O(\log y)$ ordinary steps at
each $y$. Indeed a next record above 2 requires
$y\ge3\kappa^{-\sigma_y}$ for the absolute $\kappa<1$
in Flux (5). Separating $\mathcal Y$ into failures and
successes is a different problem.

Write $\delta_z$ for an atom at $z$. Define
$$
 D=\sum_{y\in\mathcal N} H(y)\sum_{j<\sigma_y}\delta_{T^j y},
 \qquad
 R_n=\sum_{y\in\mathcal Y} H(y)\sum_{j=0}^n\delta_{T^j y}.
$$
All date sums start at zero unless specified. Use
$B_n\sim{\rm Bin}(n,1/2)$ only for the scalar profile
$P_n(z)=\Pr(3^{B_n}\ge z)$. In this note $B_n$ denotes that
binomial, separate from the signed sum of Parity.

For the full output population in harmonic weights,
$$
 M_n=\sum_{1\le x\le 2^n}\frac{\delta_{T^n x}}x,
 \qquad
 \boxed{\displaystyle\sum_{z\ge1}
            |M_n(z)-R_n(z)-P_n(z)D(z)|\ll1.}                     \tag{1}
$$
The total input mass is $n\log 2+O(1)$. The error is absolute,
even for a test changing with $n$ on the entire positive axis.
The first main term has mass $(n+1)g$, $g=\log(2/\sqrt3)$,
by Flux (1). The second has mass $n\log(3)/2+O(1)$. Its
spatial weight satisfies $D(z)\ll z^{-c}$ for some $c>0$,
$\sum_{2^k\le z<2^{k+1}}D(z)\ll1$, and thus $D\in\ell^p$
for every $p>1$. It has the exact balance
$$
                   T_*D-D=\sum_{y\in\mathcal Y}H(y)\delta_y .   \tag{2}
$$
This balance sends the same terminal weights into the long
orbits that occur in (1). One can also restrict (1) to $z>2$
to obtain the killed version.

## 2. Bounds on short excursions

Use $k=\lfloor\log_2 y\rfloor$. Uniformly for all $k,j\ge0$,
$$
      \sum_{\substack{y\in\mathcal N,\ 2^k\le y<2^{k+1}\\
                       j<\sigma_y}} \frac1y\ll e^{-cj}.          \tag{3}
$$
Indeed $j\ll k+1$ on these terms by strict contraction.
The first $\min(j,k)$ bits are exactly fair in the octave,
and survival to that date needs odd fraction at least $11/20$
when it is positive. Apply a binomial upper tail.

Since $|\log_2(T^j y/y)|\le j$, at most $2j+3$ input
octaves matter for any given output octave at date $j$.
This gives the octave bound for $D$ by (3) and $H(y)\ll1/y$.
For a single large $z$, dates $j>\tfrac14\log_2 z$ have
power-small contribution by the same argument. At earlier
dates there are at most $2^j$ preimages of size at least
$z/2^j$, costing $O(4^j/z)$ at each $j$. This proves the
pointwise estimate. Telescoping each finite excursion in
$T_*D-D$ gives (2) by Flux (8), since for every $z>2$ the
weight of next records at $z$ equals $H(z)$. Both input
and output measures are locally finite by the bounds just
proved.

## 3. A moving input cutoff

Here is a stronger form of (1). Allow any real $0\le m\le n$
and write $\gamma=\log_2 3$. For $B_t$ binomial of parameters
$t,1/2$, put
$$
 \begin{aligned}
  P_{n,m}(z)&=\Pr(2^{m-n}3^{B_n}\ge z),\\
  W_t(m)&=\Pr(t-\gamma B_t\le m),\\
  R_{n,m}&=\sum_{y\in\mathcal Y}H(y)
                \sum_{t=0}^n W_t(m)\delta_{T^{n-t}y}.
 \end{aligned}
$$
Then
$$
 \boxed{\displaystyle
 \left\|\sum_{1\le x\le 2^m}\frac{\delta_{T^n x}}x
                     -R_{n,m}-P_{n,m}D\right\|_1\ll 1.}          \tag{4}
$$
Here $P_{n,m}D$ denotes pointwise multiplication. Setting
$m=n$ gives (1). The endpoint convention for $2^m$ is arbitrary
at this precision.

### Incoming weights and the launch size

Let $H_{t,q}(y)$ be as in Flux, giving each strict incoming
record of length $t$ and grade $q$ weight $1/x$ at launch
$x$. This includes the empty record. Put $K_t(q)=\Pr(B_t=q)$,
zero off its range. Flux (7) gives the exact expansion
$$
 H_{t,q}(y)=\sum_{i=0}^t\sum_{a=0}^i E_{i,a}(y)K_{t-i}(q-a),
 \qquad H(y)=\sum_{i,a}E_{i,a}(y),                                \tag{5}
$$
where $E_{0,0}(y)=1/y$ and for $i>0$ the errors are the
differences of $H_{i,a}$ from
$(H_{i-1,a}+H_{i-1,a-1})/2$. For any fixed $A$,
$$
          \sum_a\sup_{y>2} y|E_{i,a}(y)|\ll_A(1+i)^{-A}.
$$
An extra factor $i+1$ to move the supremum inside the sum
is harmless. Every such launch has
$$
              \log_2 x=\log_2 y+t-\gamma q+O(1)                  \tag{6}
$$
by Flux (6). Thus to bound the incoming mass from $x\le2^m$,
sandwich it between the two grade sums with the right side of
(6) without the error at most $m\pm C$, for $C$ fixed large.
Use (5) on each bounding sum. The sandwich is taken **before**
the signed expansion.

Apart from $x=1,2$, split the launches by their most recent
strict record above 2 by time $n$. If it occurs at time $t$
with value $y$, write $j=n-t$ and $z=T^j y$. For terminal
$y\in\mathcal Y$ all $j$ are possible. For $y\in\mathcal N$
one must have $j<\sigma_y$. These conditions are sufficient
as well by the record property in Flux §2.

### Terminal contribution

In either bounding sum couple $q=a+B_{t-i}$ in (5) to
$B_t$ by appending $i$ fresh trials. The launch test and
the one defining $W_t(m)$ agree except possibly when
$$
          |t-i-\gamma B_{t-i}-m|\le C'(1+i+\log y).
$$
For a walk $s-\gamma B_s$ with positive drift, the sum over
$s\ge0$ of its probabilities of belonging to any interval of
length $R$ is $O(1+R)$, uniformly in the location. For each
unit interval stop at its first visit. Conditional expected
further visits are bounded by summing the probabilities of
a displacement of size at most one, exponentially small at
large lags by a binomial tail. Cover the interval by unit
intervals to conclude.

Sum the possible mismatch over all $t\ge i$ by this estimate.
The terms with $i>t$ in $H(y)W_t(m)$ have at most $i$ dates.
Thus the errors for each $y$ cost $O((1+\log y)/y)$, summable
over $\mathcal Y$ by Flux (3). This proves the terminal part
of (4) in total variation, since each $y,t$ places both
measures at the very same output.

### Nonterminal contribution

For $y\in\mathcal N$ couple $a+B_{t-i}$ to $B_n$ by appending
$i+j$ trials. Since $|\log_2(z/y)|\le j$, either bounding test
can differ from $P_{n,m}(z)$'s test only when
$$
     |\log_2 y+n-m-\gamma B_{t-i}|\le C'(1+i+j).
$$
For each fixed binomial outcome this allows $O(1+i+j)$
octaves. By (3) their total $1/y$ weight at that $j$ is
$O((1+i+j)e^{-cj})$. Integrate over the binomial variable
and sum with the uniform error coefficients of (5). This
costs $O(1)$ even summed over all $i,a,j$.

For the omitted $i>t$ terms in $H(y)P_{n,m}(z)$ at $j\le n$,
only $z\le3^n$ matters. There are at most $O(1+n+j)$ input
octaves since $y\le2^j z$. By (3),(5) the errors are bounded
by a constant times
$$
       \sum_{j=0}^n (1+n+j)e^{-cj}(1+n-j)^{-3}=O(1).
$$
The terms of $P_{n,m}D$ at $j>n$ cost
$O(\sum_{j>n}(1+n+j)e^{-cj})$ likewise. This proves (4).


[rec]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/FLUX.md
[oct]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/OCTAVES.md
