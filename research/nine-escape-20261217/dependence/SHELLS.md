# Many exact affine identities with a prescribed clock difference

**D15, PROPOSED written proof.** We use the central estimate of
[Transfer §3](../nine/TRANSFER.md) and the finite reciprocal
mass of [Slices §§2–3](../nine/SLICES.md), including their stated
inputs. No bound on excursions of the trajectory is required.

For odd positive x define
$$
    x_i=\Phi^i x,\qquad 2^{a_i}x_{i+1}=3x_i+1,\qquad
    A_n(x)=\sum_{i<n}a_i,\qquad
    C_n(x)=2^{A_n(x)}x_n-3^n x .
$$
Fix a positive odd escaping X. Let $N_m=N_m(X)$ count odd
positive x for which at some common odd date n
$$
      \Phi^n x=\Phi^n X,\qquad A_n(x)-A_n(X)=m .                 \tag{1}
$$
These equalities persist. All such x give exact identities
$$
      C_j(x)=2^m C_j(X)+3^j(2^m X-x)\qquad(j\ge n).              \tag{2}
$$
Equation (2) follows just by subtracting the two transports.
It compares offsets from **different launches**. It does not
give a product relation on the single launch X.

Write $a=\ln 2$, $b=\ln 3$, $B=2a-b=\ln(4/3)$.
We prove the following simultaneous estimates.
$$
 \boxed{\qquad
    \sum_{m\in\mathbb Z}2^{-m}N_m<\infty,\qquad
    N_m\gg (4/3)^m/\sqrt m\quad(m\to+\infty).
       \qquad}                                                   \tag{3}
$$
Every sufficiently large m occurs, with an exponential number
of identities. Moreover put $\lambda=\liminf_{n\to\infty}
  n^{-1}\ln(\Phi^n X)$. Then
$$
     1\ge\limsup_{m\to\infty}\frac{\log_2 N_m}{m}
                           \ge \frac{B}{B+\lambda}.              \tag{4}
$$
If growth is subexponential along even one subsequence, the
limsup is one. [Lag tails](LAGTAILS.md) gives a characterization
using also the other paths in the same component.

## 1. Reciprocal mass

On escaping starts put
$$
 w(x)=\prod_{i\ge0}\frac{3x_i}{3x_i+1},\qquad
 D(x)=x/w(x)=\lim_{n\to\infty}2^{A_n(x)}3^{-n}\Phi^n x.
$$
We have $c x\le x\le D(x)\le x/c$ for an absolute $0<c<1$
by the simple-path estimate of [Center §4](../nine/CENTER.md),
or directly by [Packing](../coordinator/PACKING.md) and summing
the reciprocal terms. These statements also bound every finite
initial product $w_n(x)$ between c and one.

Use the escaping component C with reference X. Its odd states
have integer lag $k(x)=j-i$ when $\Phi^i x=\Phi^j X$,
well-defined by nonrepetition. For such x
$$
                  D(x)=3^{k(x)}2^{A_i(x)-A_j(X)}D(X).           \tag{5}
$$
Hence within C, $D(x)=2^m D(X)$ is equivalent to (1), since
two and three are multiplicatively independent. The sets in
(1) partition the slice of lag zero, and each is finite by
$x\le D(x)$. With $M_C$ as in Slices,
$$
       \sum_{m\in\mathbb Z}2^{-m}N_m=D(X)M_C(0)<\infty.           \tag{6}
$$
In particular $N_m=o(2^m)$, and only finitely many negative m
can occur. So (4) has the stated upper bound.

## 2. Uniform central lower bound

Here and in Lag tails the gaps $G_i$ are independent with
$\Pr(G_i=r)=2^{-r}$ for $r\ge1$. Set $\sigma=7/4$,
$$
 S_j=\sum_{i\le j}G_i,\quad
 Z_d=\sum_{i=1}^d3^{i-1}2^{-S_i},\qquad
 E_d=\{ S_j\ge\sigma j\ (1\le j\le d)\}.
$$
Use the residue of $Z_d$ modulo $3^d$ and its real value as
needed. Put
$$
 U_d(u,y)=3^d\Pr(E_d,S_d=u,Z_d\equiv y\bmod 3^d),\qquad
 H_d(y)=\sum_u U_d(u,y).
$$
By [Transfer §§2–3](../nine/TRANSFER.md) the $H_d$ are uniformly
bounded with continuous uniform limit H. Its mean is positive.

There is a constant $c_0>0$ with
$$
        H(y)\ge c_0,quad H_d(y)\ge c_0\quad(d\ge0)
                   \qquad(3\nmid y).                             \tag{7}
$$
Indeed on some unit cylinder $r\bmod 3^l$ we have $H\ge c_1>0$.
For any unit y choose a first gap $g\ge2$ with
$2^g y\equiv1+3r\pmod{3^{l+1}}$. The gap can be bounded in
terms of l alone since two generates the units modulo every
$3^j$. This follows from $v_3(4^{3^i}-1)=i+1$ by cubing.
Prepending g to any admissible tail at $(2^g y-1)/3$ preserves
the cone. Thus the bound follows for large d, including the
limit, from the factor $3\cdot2^{-g}$ on that cylinder. For
any fixed smaller d each unit modulo $3^d$ also admits a
prefix, by truncating any longer such path. Take the minimum
over finitely many residues and d.

Transfer (6) at order zero now gives, uniformly on unit y,
$$
                  U_d(2d,y)\gg d^{-1/2}\qquad(d\gg1).           \tag{8}
$$
Indeed $\Pr(S_d=2d)=\binom{2d-1}{d-1}2^{-2d}\asymp d^{-1/2}$,
and the error there is $O(1/d)$. It also gives
$U_d(2d+t,y)\gg_R d^{-1/2}$ for $|t|\le R\sqrt d$ at any fixed R.

Each inverse word counted here at an odd positive integer y
corresponds to a distinct positive odd launch x with
$\Phi^d x=y$ and $A_d(x)=u$. In outward order replace the
current value v by $(2^{G_i}v-1)/3$. The congruence enforces
integrality at every prefix, and integer predecessors are
positive odd. Equivalently
$$
                        x=2^u3^{-d}(y-Z_d).                      \tag{9}
$$
Distinct words give distinct x by the deterministic gaps.
Each term of $U_d(u,y)$ weighs $3^d2^{-u}$.

## 3. Hitting every prescribed clock difference

The key observation is that
$$
        m_d=2d-A_d(X),\qquad m_0=0,\qquad m_{d+1}\le m_d+1.
$$
Also writing $y_d=\Phi^d X$ we have
$$
           a m_d=Bd+\ln D(y_d)-\ln D(X)
                 =Bd+\ln y_d+O_X(1).                            \tag{10}
$$
Thus $m_d\to\infty$ and **no positive integer is skipped**.
For any sufficiently large m take a d with $m_d=m$.
We have $m\le d\le (am+O_X(1))/B$, and $3\nmid y_d$ as
$d\ge1$. Use (8) at that target. All the resulting launches
satisfy (1) with $n=d$. Hence
$$
                   N_{m_d}\gg (4/3)^d/\sqrt d.                   \tag{11}
$$
The implied constant in (11) is absolute given the transfer
estimates. This proves the lower bound of (3). We may use
**any** sufficiently large d in (11). On a subsequence attaining
$\lambda$, divide its logarithm by (10) to obtain (4).

At the particular date d in (11), the launches lie in an
interval of length $O((4/3)^d)$ by (9) and the cone bound
$0\le Z_d\le1/(2^\sigma-3)$. The common right side of
$C_d(x)+3^d x=4^d y_d$ is an exact integer. In particular the
affine identities (2) begin at a specified date, without an
unknown extra delay to merge.

See [check_shells.py](check_shells.py) for finite checks of
the identities with a prescribed clock and the cone conditions.
These checks do not verify the analytic transfer input.
