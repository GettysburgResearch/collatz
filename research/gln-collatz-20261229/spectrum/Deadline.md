# One surviving input forces linear rank at the same deadline

**PROPOSED.** We use the shortcut $T(2x)=x$, $T(2x+1)=3x+2$.
This concerns finite matrices over ordinary positive integers.
It has no predecessor density, equidistribution or GL input.

Let $a$ be any function from positive integers to a field of characteristic
two with $a(1)=a(2)=0$. Write $f_u(x)=a(T^u x)$ and
$$
 H_{N,t}(a)=(f_t(i+j+1))_{0\le i,j<N}.
$$
Suppose $t\ge\lceil\log_2 N\rceil$. Then
$$
 \boxed{\quad \exists x\le N,\ x>0,\ f_t(x)\ne0
           \quad\Longrightarrow\quad
           \operatorname{rank}H_{N,t}(a)\ge N/128.\quad}       \tag{1}
$$
The observable can depend on N and t. In particular the indicator
$a(y)=1_{y>2}$ tests **every** miss at the displayed deadline.
Nothing is assumed about whether it persists. The binary matrix has at
least that rank over the reals, since a minor nonzero modulo 2 has odd
determinant.

The input from the earlier program is the characteristic-two decimation
idea in [PR 253 §2](https://github.com/GettysburgResearch/collatz/blob/770dc7a3deeadf5bb3620dec50860d8a7e45462f/research/hankel-disagreement-20261221/QUADRATIC.md).
See its attribution to [Principia's moving filter](https://github.com/antoshashakov/collatz-atg/blob/8754722b83eb2c9cbaa24c2035f3af4174859690/rigidity/moving-filter.md)
for linear-scale binary recovery. The additional step here moves the
**first nonzero site** through shorter deadlines until it forces a
long zero string ending inside a controlled interval. This removes the
cost of an unknown first discrepancy and any need for invariance of a.

## 1. How the first nonzero site moves

Write $m_u=\min\{x\ge1:f_u(x)\ne0\}$ when the set is nonempty.
If $m_u$ exists and $u>0$, then $m_{u-1}$ exists and
$$
      3\le m_{u-1}\le Tm_u\le(5/3)m_u,\qquad m_u\le2m_{u-1}.
$$
The second comparison uses doubling. Thus $2^j m_{t-j}$ grows weakly
with j, by a factor at most $10/3$ per step. If $m_t\in[N/16,N]$,
the leading $m_t$-square minor is invertible by reversing its columns.
Otherwise $m_t<N/16$, so $N>48$. Take the first J satisfying
$$
            N/16\le 2^J m_{t-J}<5N/24.
$$
It exists since $2^t\ge N$ and the first nonzero sites are at
least 3. Write $L=2^J$, $m=m_{t-J}$. Then $L<5N/72$, hence
$t-J\ge4$.

## 2. What a low-rank extension would satisfy

Suppose the rank r is below $N/128$. A dependence among the first
$r+1$ columns gives a recurrence. After discarding zero leading and
trailing taps, both ends are nonzero. The known segment extends to a
two-sided sequence g of shift dimension at most r, agreeing with
$f_t$ on $[s+1,s+N]$ for some $0\le s\le r$. Indeed use the
first active tap at index s, and solve the recurrence both ways
from its initial data. For one active tap the observed interval is
zero and the zero sequence suffices.

Put $g_j(n)=g(2^j n)$ and $h_j(n)=g_j(n+1)-g_j(n)$.
Let $r_j$ be the shift dimension of $h_j$. We show that
$$
      r_j\le 2r/2^j\quad(0\le j\le J),\qquad
      h_j(8n+4)=0\quad(n\in\mathbb Z,\ j<J).                 \tag{2}
$$
First $r_0\le r$. Given the dimension bound at $j<J$,
$g_j(n)=f_{t-j}(n)$ wherever $s<2^jn\le s+N$. There
$h_j(8n+4)=0$ whenever both positions are present. The
launches $8n+4,8n+5$ both reach $3n+2$ in three steps, and
$t-j\ge3$. This supplies at least $N/(8\cdot2^j)-2$
consecutive zeros. Since $N/2^j>144/5$, the number is at least
$r_j$. The sampled sequence has shift dimension at most $r_j$,
because its shifts are sampled shifts of $h_j$. Therefore these
zeros propagate in both directions by an invertible recurrence.

For the dimension estimate extend scalars to an algebraic closure.
The shift on the translate span of a two-sided sequence is invertible,
with the sequence a cyclic vector. Decompose it into generalized
eigenvectors. A nonzero component of multiplicity M for eigenvalue
$\lambda$ is killed by $(S-\lambda)^M$ with M minimal, and the sum of
these multiplicities is the dimension by the Chinese remainder theorem.
Any simple component has the form $c\lambda^n$.

For $j<J$ a simple component of $h_j$ cannot disappear on $8n+4$.
Indeed decimation by a power $D$ of two maps a component with
multiplicity M to multiplicity at most $\lceil M/D\rceil$ at
$\lambda^D$ since $(S-\lambda)^D=S^D-\lambda^D$. Different
eigenvalues stay distinct. Thus every component of $h_j$ has
multiplicity at least two. Applied directly to $h_0$ this shows that
every contributor to $h_j$ had original multiplicity $M>2^j$, since
$h_j$ sums $2^j$ translated decimations. Every contributor to
$h_{j+1}$ survived at $h_j$ because
$h_{j+1}(n)=h_j(2n)+h_j(2n+1)$. Now
$\lceil M/2^{j+1}\rceil\le2M/2^{j+1}$ for these contributors.
Summing proves (2) inductively.

## 3. The contradiction and the inspection scale

At level J the sequence $g_J$ is zero from $\lfloor s/L\rfloor+1$
through $m-1$ and nonzero at m. Thus $h_J(m-1)\ne0$ and
it is preceded by at least $m-2-\lfloor s/L\rfloor$ zeros.
But
$$
 r_J\le 2r/L<m/4,\qquad s/L<m/8,\qquad
 m-2-\lfloor s/L\rfloor\ge m/4\quad(m\ge 4).
$$
For $m=3$ already $r_J<1$. For $m\ge4$ propagation also gives a
contradiction. This proves (1).

In particular, a single sequence of pairs $N\to\infty$ and
$t\ge\lceil\log_2 N\rceil$ with rank below $N/128$ for the
miss indicator proves the conjecture. Conversely under convergence take
t large enough for each finite set through $2N$. This equivalence
does not supply the upper bound. At too short a deadline the rank
obstruction can already come from a transient, even if every tested
launch eventually reaches 1.

The result also applies over extensions of the binary field.
A useful example is the entire future parity defect word of length K,
encoded by $a(y)=\sum_{i=0}^{K-1}u^i 1_{s_i(y)=s_{i+1}(y)}$
over $\mathbb F_2(u)$, where $s_i=2(T^i y\bmod2)-1$. This
observable vanishes on the standard cycle. In particular at least
one minor of order $\lceil N/128\rceil$ of the corresponding
integer polynomial matrix has an odd coefficient under the nonzero
hypothesis. Specialization to any given scalar, especially $u=1$,
is a separate issue.
