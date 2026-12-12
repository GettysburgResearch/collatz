# Polynomial prediction fails even after supplying the odd counts

**Proposed written theorem.** Write $T(2v)=v,\ T(2v+1)=3v+2$.
Take positive integers $x_i=T^i x_0$ for $0\le i<N$, all distinct,
and let $Q_i$ count the odd departures before i. Put
$$
                L_i=3^{Q_i}2^{-i},\qquad H_i=x_i/L_i .
$$
Here $H_i$ is the finite corrected height, using the actual clock
of this particular path. It begins at $x_0$ and is nondecreasing.
All logs below are binary unless a base is given.

Fix $B\ge1$ and $0<\eta<1$. There is a constant $c>0$, depending
only on these parameters, such that for **every** real piecewise
polynomial P with
$$
              \sum_{\text{pieces}}(1+\deg P_{\rm piece})
                         \le N^{1-\eta}
$$
on the time interval $[0,N)$,
$$
 \boxed{\quad
 \#\{i<N:x_i\le N^B,\ |x_i-L_i P(i)|\le N^c\}
                              \ll_{B,\eta} N^{1-c} .\quad}          \tag{1}
$$
Use degree zero for a zero piece. Pieces are intervals with any
fixed assignment at cuts. One can choose P **after** seeing the
whole trajectory, with no bound on its coefficients. The actual
odd counts are used in $L_i$ whether or not they are predictable.
There is no upper bound on the other states, not even on $x_0$.

For example if all states are in $[S,CS]$, $C$ fixed and $CS\le N^B$,
the accumulated correction
$$
 H_i-x_0=\sum_{\substack{t<i\\x_t\text{ odd}}}
                       \frac{1}{3L_t}
$$
cannot be fitted to error $N^c/(2C)$ by any such P except at
$O_{B,\eta}(N^{1-c})$ dates. Indeed $L_i\le C$ and adding $x_0$
takes no extra coefficients. This applies to a lap of a primitive
shortcut cycle in this range. The conclusion concerns fluctuations
of the correction in **time**. [Deviation](../cycles/DEVIATION.md)
has much stronger exponents in its more restricted rank setting.

The key for (1) is that an approximation at an arbitrary small
state can be used at a later local minimum. There the beginning of
a short interval with too many odd departures gives a sparse
residue restriction. We use an exponential sum estimate for a
polynomial times a rotation evaluated inside one turn. In the
terminology of [Conditional moves §1](../cycles/ConditionalMoves.md),
the multiplier q can now vary on each progression, and we estimate
the number of visits to a whole list of arcs.

## 1. An exponential sum on many polynomial pieces

Put $\alpha=\log_3 2$. To give one choice of constants take
$a=\eta/40$. We use
$$
             \|h\alpha\|\gg h^{-3}\qquad(h\in\mathbb N_{>0}).
                                                                    \tag{2}
$$
This follows from the external exponent bound in
[Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079),
whose reported formalization has not been replayed here. Only
a finite exponent is needed. With $\|h\alpha\|\gg h^{-D}$ for
any fixed $D\ge3$, as follows from
[Baker–Wüstholz](https://jcobosmeta.github.io/lean-matveev-theorem/Matveev/BakerWustholz.html),
take $a=\eta/(10(D+1))$ and replace $4a$ by $(D+1)a$, $5a$ by $(D+2)a$, and $8a$
by $2(D+1)a$ in all scale comparisons below.

Take a real piecewise polynomial G with the preceding complexity
bound. For $U\in[N^{1/2}/4,20N^B]$ let
$\mathcal I=\{0\le t<N: U\le G(t)<2U\}$. There is $\sigma>0$
such that uniformly over all this data and real
$N^{-a/16}\le|\omega|\le1$,
$$
 \left|\sum_{t\in\mathcal I\cap\mathbb Z}
       e\big(\omega G(t)\,3^{-\{\alpha t\}}\big)\right|
                 \ll_{B,\eta} N^{1-\sigma},
                 \qquad e(w)=\exp(2\pi\mathrm i w).                \tag{3}
$$

Choose $1\le h\le N^a$ by Dirichlet approximation. Write
$\alpha h=d+\delta$ with integer d and
$N^{-4a}\le \Delta=|\delta|\le N^{-a/2}$, using (2) and taking
N large. Let k be least with $U\Delta^k\le N^{-a/16}$. Then
$$
 3\le k\le K:=\lceil 4(B+2)/a\rceil,\qquad
 \Delta^{5/4}\le \lambda:=|\omega|U\Delta^k\le N^{-a/16}.           \tag{4}
$$
Indeed $U\Delta^2\gg N^{1/2-8a}$ and
$\lambda\ge\Delta N^{-a/8}\ge\Delta^{5/4}$.

Cut $\mathcal I$ at all original endpoints, crossings of U and
$2U$, and zeros of the nonzero derivative polynomials up to
order $K+1$ on each piece. There are $O_K(N^{1-\eta})$ cuts
by the sum of degrees. Retain only interiors at distance
at least $(K+1)D_0$ from the cuts, with $D_0=N^{\eta/2}$.
This loses $O_K(N^{1-\eta/2})$ integer dates. There
$$
                   |G^{(j)}|\ll_K U D_0^{-j},\qquad 1\le j\le k.
$$
For each derivative use the preceding derivative bound on both
sides at distance $D_0$ and monotonicity of the derivative being
estimated, obtained from the sign of the next derivative.
Apply the mean value theorem on each side. This induction only uses
an additional margin $D_0$ per order.

Split each retained interval by residues modulo h, writing
$t=t_0+hx$, and split further at the wraps of
$\{\alpha t_0+x\delta\}$. Between wraps the kth derivative with
respect to x of the phase in (3) has constant sign and absolute
size comparable to $\lambda$. Indeed the term with all k derivatives
on the exponential has this bound. Relative to it all terms with
derivatives on G contribute
$O_K(h/(D_0\Delta))=o(1)$ by the derivative estimates and
$h/\Delta\le N^{5a}$. Assign grid points at a wrap to the side
starting at fractional part zero, extending the smooth formula
to that endpoint.

There are $O_K(N\Delta+hN^{1-\eta})$ pieces in x. Discarding
those of length below $\Delta^{-3/4}$, measured by number of
integers, loses at most
$$
                 O_K(N\Delta^{1/4}+N^{1-\eta+4a})
$$
terms. On any remaining piece of length M, difference $k-2$
times with shift bound $J=\lfloor N^{a/(32K)}\rfloor$.
This means using the translated square inequality in
[Deviation §2](../cycles/DEVIATION.md) successively with
normalizer M. Each final sum has a phase with second derivative
of constant sign and magnitude comparable to
$\lambda'=\lambda\prod_l j_l$, for shifts $1\le j_l<J$,
by integrating the kth derivative over a box.
The [second derivative test](https://assets.cambridge.org/97805213/39278/excerpt/9780521339278_excerpt.pdf)
therefore gives a normalized bound
$$
 O_K\big(\sqrt{\lambda'}+(M\sqrt{\lambda'})^{-1}\big)
     \ll_K N^{-a/64}+\Delta^{1/8}.
$$
Here $\lambda'\le N^{-a/32}$ and $M\sqrt{\lambda'}\ge\Delta^{-1/8}$.
Each of the boundedly many square roots going back to the original
sum retains a fixed power saving since $J^{-1}$ does as well.
Adding over all pieces proves (3).

## 2. Restricting the next m parity bits

Fix a saving $\sigma$ from (3). Set
$b=\min(a/32,\sigma/4,1/8)$ and $c=b/1000$.
Let m be the largest multiple of five not exceeding $b\log N$,
and $D=2^m\asymp N^b$. We first count the dates i on which

* $\sqrt N\le x_i\le N^B$ and $|x_i-L_iP(i)|\le2N^c$,
* there are at least $3m/5$ odd states from i through $i+m-1$.

For large N the number of such dates is $O(N^{1-2c})$, even if
we double the polynomial budget. Indeed the parity word of length m
corresponds bijectively to the residue mod D. For a fixed word the
difference of the final states is the difference of the initial
states times an odd number divided by D. Thus the D starting values
from 1 to D give different words, and each word determines a
unique residue. The allowed list $\mathcal R$ of residues has size
at most
$$
          (5/2)^m/(3/2)^{3m/5}<29^{m/5}<D^{0.98},
$$
by weighting words by $3/2$ for each odd departure and 1 otherwise.

The integer $r_i=Q_i-\lfloor\alpha i\rfloor$ takes just
$O_B(\log N)$ possible values on these dates. In fact
$$
 \log_3 x_i=\log_3 x_0 + Q_i-\alpha i+
         \sum_{\substack{t<i\\x_t\text{ odd}}}\log_3(1+1/(3x_t)).
$$
The sum is $O(\log N)$ by distinctness and the harmonic bound.
This controls the range even for very large initial height.

For each such value r put $G(t)=3^rP(t)$. At a date in that group,
$$
              f(i):=G(i)3^{-\{\alpha i\}}=L_iP(i).
$$
Use dyadic $[U,2U)$ for G on the range $[\sqrt N/2,6N^B]$.
On each we may now count **all** dates of $\mathcal I$ with f
within $2N^c$ of one of the residues modulo D, dropping the
restriction $r_i=r$. This permits (3).

For $u\in\mathcal R$ use the nonnegative majorant
$$
   \frac{2}{J^2}\left|\sum_{j=0}^{J-1}e\big(j(f(i)-u)/D\big)\right|^2,
                    \qquad J=\left\lfloor D/(32N^c)\right\rfloor .
$$
At a hit every summand inside has real part above $1/\sqrt 2$.
The constant coefficient is $2/J$, the sum of absolute coefficients
is 2, and all nonzero frequencies in f meet the hypotheses of (3).
Summing gives at most
$$
     O_{B,\eta}\left((\log N)^2D^{0.98}
                         (N/J+N^{1-\sigma})\right)
                          \ll_{B,\eta} N^{1-2c}
$$
such dates, as claimed. The factor two allowed on the polynomial
budget changes only implicit constants in §1.

## 3. Finding and transporting to a record

Let $\gamma=\log_2 3$ and $\kappa=(1-3\gamma/5)/2>0$.
Choose a fixed integer R with $R\kappa b>B+1$.
Discard starts t within $(R+1)m$ of the end and starts for which
some state in $[t,t+(R+1)m]$ is below $\sqrt N$.
There are $O_{B,\eta}(\sqrt N\log N)$ such starts by distinctness.

Suppose t is an undiscarded hit of (1).
There is $0\le j\le Rm$ such that
$$
 x_{t+j}=\min_{0\le v\le j}x_{t+v},\qquad
 x_{t+j+m}>2^{-\kappa m}x_{t+j}.                                  \tag{5}
$$
If every record through $Rm$ dropped by at least this factor after
m steps, moving to the minimum through that endpoint would give
R successive record drops, ending below 1. This is impossible.
The second part of (5) implies at least $3m/5$ odd departures
starting at $t+j$, since the logarithmic gain otherwise is at
most $-2\kappa m+O(m/\sqrt N)$. The record is at most $N^B$.

Compare the actual path from t with $y_v=L_{t+v}P(t)$.
The latter has the same multipliers $1/2$ or $3/2$ with no
additions. At any update with multiplier A and addition $0\le E\le1$,
$$
  \frac{|Ax+E-Ay|}{Ax+E}\le \frac{|x-y|}{x}+\frac{1}{Ax+E}.
$$
Multiply the iterated estimate by the final height. At a record
each height ratio is at most one, so
$$
          |x_{t+j}-L_{t+j}P(t)|\le N^c+j\le 2N^c
$$
eventually. For each fixed j, apply §2 to $P(i-j)$ extended by
zero on $[0,j)$. Its budget grows by at most one.
Each target i determines t for fixed j. Summing over
$O_{B,\eta}(\log N)$ shifts, and restoring the discarded starts,
proves (1).

[Trend.lean](Trend.lean) proves the finite minimum search, the
error transport and the two rational margins in the word count.
[check_trend.py](check_trend.py) replays finite examples with
exact arithmetic. The exponential sum and asymptotic arguments
are written proofs. There is no upper bound here on the complexity
of the actual correction on a hypothetical infinite trajectory.
