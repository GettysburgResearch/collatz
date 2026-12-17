# Full column rank of short clock and offset matrices

**D10, PROPOSED written elementary proof.** This is a test for
**linear recurrences** on an ordinary trajectory. No height bound
is imposed on their coefficients. No conjectural Diophantine
inequality is used. It is different from the multiplicative
rank tests in [Moment rank](MOMENTRANK.md).

Let $X=x_0$ be a large positive odd integer and take the odd
returns
$$
  2^{a_j}x_{j+1}=3x_j+1,\quad A_j=\sum_{i<j}a_i,\quad
  C_j=2^{A_j}x_j-3^j X.
$$
For a sequence u write
$\mathcal H(u;L,m)=(u_{i+j})_{0\le i<L,\ 0\le j<m}$.
Use binary logs. Fix $0<\delta,\eta\le1$ and put
$$
 H=\log X,\quad \sigma=\min(\delta,\eta),\quad
 D=\lfloor\sigma H/8\rfloor,\qquad
 L=\lceil(1+\delta/2)H\rceil,\qquad
 m=\lfloor\sigma^2 H/256\rfloor .
$$
For sufficiently large H in terms of the two parameters,
$$
 \boxed{\quad
 x_j\ge X^\eta\ \ (0\le j\le D)
  \quad\Longrightarrow\quad
 \operatorname{rank}\mathcal H(2^{A_j};L,m)
  =\operatorname{rank}\mathcal H(C;L+1,m)=m .\quad}             \tag{1}
$$
For $\eta=1$ one may increase m to $\lfloor\delta H/64\rfloor$.
All ranks are over the rationals. The matrices use at most
$(1+\delta)H$ odd steps. They are full column rank at every
sufficiently large minimum of a future tail on an escape.
The same conclusion for C holds when using the prefix offsets
of the **original launch** starting at that minimum, without
recomputing the offsets from the new launch.

The argument is related to the clock-rank question of
[Shortcut §1](../bridge/SHORTCUT.md). Here the hypothesis is an
early lower bound on the actual states. There is no periodic
extension or classification of solutions of a recurrence.

## 1. Small coefficients from a recurrence

Write S for forward shift. The following observation will also
be used for the [paired clocks](PAIRRANK.md). Suppose a sequence
of integers $b_i$ satisfies $Q(S)b_i=0$ for $0\le i<L$, where
$Q\in\mathbb Q[t]$ has degree $d\ge0$. Suppose
$$
  |b_i|\le B\quad(0\le i<D+d),\qquad B\ge1,
  \qquad 1\le D<L.
$$
If an integer $T\ge1$ satisfies
$$
     (T+1)^{D+1} > (1+2(D+1)TB)^d,                              \tag{2}
$$
there is a nonzero integer polynomial P of degree at most D,
coefficient height at most T, with
$$
               P(S)b_i=0\quad (0\le i<R),\qquad R=L-D.
$$
Indeed try coefficients from zero through T and record the
first d values of the filtered sequence. Subtract two choices
with the same values. For the resulting $u_i=P(S)b_i$,
$Q(S)u_i=0$ holds for $0\le i<L-D$, since the operators
commute and use only the observed equations. Thus d initial
zeros propagate by the nonzero leading coefficient of Q.
In fact they extend to all $0\le i<L-D+d$. This also works
for $d=0$.

## 2. Removing the geometric factor

Suppose more generally that $p>q\ge2$ are coprime integers,
and there is an integral track
$$
                    q z_{i+1}=p z_i+b_i .                          \tag{3}
$$
Given P as above, suppose
$$
 (D+1)T\max_{0\le i\le D}\{|b_i|,|z_i|\}<q^R .                 \tag{4}
$$
Then one can take P still nonzero with the same degree and height
bounds, such that
$$
       P(p/q)\ne0,\qquad P(S)b_i=0\quad (i<R),\qquad P(S)z_0=0. \tag{5}
$$
For if $P=(qt-p)U$, Gauss's lemma gives an integer U, and its
coefficient height is at most T. Starting with $u_{-1}=0$ use
$p u_i=q u_{i-1}-P_i$ and $p\ge q+1$. The integers
$v_i=U(S)b_i$ satisfy $qv_{i+1}=pv_i$ on $0\le i<R$,
so $q^R\mid v_0$. By (4) this means $v_0=0$, and those
equations give $v_i=0$ through R. Replace P by U as often
as necessary. Finally $w_i=P(S)z_i$ satisfies
$q w_{i+1}=p w_i$ on the same interval. The same divisibility
and (4) give $w_0=0$, proving (5).

## 3. The ordinary orbit

Use $q=2$, $p=3$, $b_j=2^{A_j-j}$ and $z_j=b_jx_j$.
Since each $a_j\ge1$, both sequences are integral, and (3)
holds exactly. Removing geometric row and column factors shows
that the Hankel matrices of b and of $2^{A_j}$ have the same rank.
If this rank is less than m, there is a Q as in §1 with $d<m$.

Use $T=\lfloor2^{\sigma H/16}\rfloor$ and $D'=D-m$ in place of
D in §§1–2. This keeps all height estimates in the initial
segment $j\le D$ since $D'+d\le D$. We have
$$
  z_j=(3/2)^j X\prod_{i<j}\left(1+\frac{1}{3x_i}\right)
      =(3/2)^j X\big(1+O(D X^{-\eta})\big)                       \tag{6}
$$
uniformly for $j\le D$ by the early lower bound.
We have $R=L-D'$ and may take
$$
    \log B\le (1-\eta)H+D+1\le H+1,\qquad
    \max_{0\le j\le D}z_j\le 2^{H+D+1}.
$$
Indeed $b_j=z_j/x_j$ and $\sigma\le\eta$.
For (2), the left log is at least
$(\sigma H/8-m)\sigma H/16$.
The right log is at most $m(H+\sigma H/16+O(\log H))$.
With $m\le\sigma^2 H/256$ the former strictly exceeds the latter
for large H. For $\eta=1$ the right log improves to
$m(D+\delta H/16+O(\log H))$, so $m\le\delta H/64$ works
in the same comparison.

The left log in (4) is at most
$H+D+\sigma H/16+O(\log H)<R$, as $R\ge(1+3\delta/8)H$.
Thus (5) holds. But by (6),
$$
  |P(S)z_0-X P(3/2)|\ll (D+1)^2 T 2^D X^{1-\eta}
                       =o(X2^{-D}).
$$
This contradicts $P(S)z_0=0$ since a nonzero $P(3/2)$ has
absolute value at least $2^{-D}$.

Finally $C_{j+1}-3C_j=2^{A_j}$. A column dependency for
$\mathcal H(C;L+1,m)$ gives one for the clock matrix by this
row operation. For an original orbit restarted at date s,
$2^{A_{s+j}}=2^{A_s}2^{A_{s+j}-A_s}$ differs from the new
clock by a fixed factor, giving the claim for the original
offsets as well.

## 4. Every positive shortcut launch

The [shortcut variables](../bridge/SHORTCUT.md) also give a
floor-free version. Take $x_{i+1}=(3^{e_i}x_i+e_i)/2$ where
$e_i=x_i\bmod2$, $x_0=X$ any sufficiently large positive integer.
Put $Q_i=\sum_{k<i}e_k$, $W_i=2^i/3^{Q_i}$ and
$V_i=(4x_i+1)W_i$. Then $V_{i+1}=V_i+W_i$.
With $\delta\in(0,1]$, $\sigma=\delta$, $m=\lfloor\delta H/64\rfloor$
and the other parameters of (1), we have
$$
  \operatorname{rank}\mathcal H(W;L+1,m)=
  \operatorname{rank}\mathcal H(V;L+2,m)=m.
$$
Indeed put $z_i=3^{i-Q_i}x_i$ and $b_i=e_i3^{i+1-Q_{i+1}}$,
with zero taken when $e_i=0$. These are integers satisfying (3)
for $p=3,q=2$. Here $0\le b_i\le3^i$, and iteration gives
$z_i=(3/2)^iX+O(3^i)$. Thus for §§1–2 with $D'=D-m$,
$\log B\le D\log3$, and (2) still holds since its right log
is at most $m(D\log3+\delta H/16+O(\log H))$.
The inequalities in §3 for (4) remain valid, and the error in
$P(S)z_0-XP(3/2)$ is now $O((D+1)T3^D)=o(X2^{-D})$.
This proves full rank of $\mathcal H(b;L,m)$.
Finally $b_i=\tfrac34(3/2)^i(2W_i-W_{i+1})$, as follows
directly from the two cases $e_i=0,1$.
Thus row differences and geometric scalings give the result.

## 5. Consequence along each hypothetical escape

For every fixed launch on an escape, the leading $N\times N$
Hankel matrices of both sequences in (1) have rank $\gg\log N$.
Indeed among the first N states at most $\sqrt N$ are at most
$\sqrt N$, by distinctness. A consecutive run above that floor
has length $\gg\sqrt N$, and its first state X is at most
$2\sqrt N$ since the initial launch is fixed and an odd step
increases by a factor at most two. Use $\eta=1/2$, $\delta=1$
at this date and fit the resulting submatrices inside the
leading matrices.

If $\log x_s\ge c s$ for some fixed $0<c<1$ and large s,
the leading $3s\times3s$ matrices have rank $\gg_c s$.
Indeed put $u=s-\lfloor cs/2\rfloor$. From the elementary growth
bound every state from u through s has log at least $cs/2$,
while $\log x_u\le s$ eventually for a fixed launch.
Apply (1) at u with $\eta=c/2$, $\delta=1$.
In particular a positive upper exponential growth rate implies
linear rank along a subsequence. These bounds do not decide
multiplicative relations on the values of the offsets.

Run `python3 -B check_hankel.py` for finite checks of the
recurrence, division and rank-transfer steps.
