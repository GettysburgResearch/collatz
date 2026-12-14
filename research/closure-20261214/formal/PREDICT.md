# One trit predictor for every trajectory

**Proposed finite theorem.** Using only $m$ trits of the current
state, predict whether the previous shortcut departure was odd.
The rule is the same for **all** ordinary paths, all starting
integers and all lengths. Its total logarithmic loss, and therefore
its mistake count, is controlled by the average of local drawdowns.
The construction is existential by finite convex optimization.

The size of a trit here is one digit in base three. No binary
digits of the current state, height, date, interval label, empirical
law or auxiliary previous predictions are supplied to the rule.
The sole output is a probability for the previous bit. An error
does not change what the rule sees on the following date.

Prior work [DEPENDENT_GAP_DIMENSION §4][prior] proves recovery of
the full past from the infinite trit state for each stationary
ergodic gap law of mean at most $\log_2 3$, by replacing the
process with a Markov chain having the same single-edge law.
The recovered function there may depend on the law. Here we work
at finite resolution. The main issue is that a Markov chain with
the same edges need not have the same block statistics. A weighted
estimate in §3 controls exactly the block cost needed after this
replacement.

[prior]: https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/broad/DEPENDENT_GAP_DIMENSION.md

## 1. Statement and two applications

Use binary logarithms, $\gamma=\log 3$, and
$r(e)=1-\gamma e$ for $e\in\{0,1\}$. Set

$$
 D(e_0\ldots e_{k-1})=\max_{0\le j\le k}\sum_{i<j} r(e_i).
$$

Fix integers $m,k\ge1$ and $\eta>0$. Put

$$
 \begin{aligned}
 C={}&\frac{3\log(m+1)+1}{m}
    +\frac{1}{m\eta}+\frac{\eta}{2}
    +\frac{k-1}{2}\sqrt{2(\eta+1/m)},\\
 E={}&C+\log(1+1/m).
 \end{aligned}
$$

There is a table $\pi(e\mid v)>0$ of binary probabilities on
residues modulo $3^m$ with the following property.
Take **any** finite labelled path

$$
           2v_{i+1}\equiv 3^{e_i}v_i+e_i\pmod{3^m}
             \quad (0\le i<N)
$$

on unit residues. In particular it can come from ordinary
shortcut iterates of any positive integer prime to three. Then

$$
 \sum_{i=0}^{N-1} -\log\pi(e_i\mid v_{i+1})
 \ \le\
 \frac1k\sum_{i=0}^{N-k}D(e_i\ldots e_{i+k-1})
       +NE+4m(1+E)+k-1.                                      \tag{1}
$$

An empty sum is zero. Predicting the more probable bit pays at
least one bit of loss on every error. The same mistake bound
with an extra one holds for paths starting at a multiple of
three. Predict even at nonunits and start (1) after the first
odd departure if there is one. That odd departure costs at most
one mistake. All later states are units.

For any stationary labelled path on **all** residues there is
also the law-specific entropy bound

$$
 H(e_0\mid v_1)\ \le\ \frac{\mathbb E D(e_0\ldots e_{k-1})}{k}+C,    \tag{2}
$$

and the same table from (1) has expected one-step loss at most
the right hand side with $C$ replaced by $E$.

For example take $m=k^5,\eta=k^{-4}$, so $E=O(1/k)$.

* On segments of lengths $N\to\infty$, take $k\to\infty$ with
  $k^5=o(N)$. If the mean $k$-step drawdown is $o(k)$, then
  **one sequence of tables** makes $o(N)$ mistakes. This applies
  in particular if $\log(\max x_i/\min x_i)=o(k)$ and the
  minimum tends to infinity, by [INVERSE §2](INVERSE.md).
  A fixed bounded ratio and $k=\lfloor N^{1/6}\rfloor$ give
  $O(N^{5/6}+N/\min x_i)$ mistakes.
* On a stationary ergodic tape of odd fraction $p>0$, use the
  trit state $Y_i$ from [INVERSE §1](INVERSE.md). The right
  hand side of (2) tends to $(1-\gamma p)_+$ by Birkhoff and
  bounded convergence. Thus for $p\ge1/\gamma$ the entire past
  is measurable from $Y_0$ alone. Indeed
  $H(e_{-1}\mid Y_0)\le H(e_{-1}\mid Y_0\bmod3^m)\to0$,
  and each known label lets one invert the injective affine
  update on the exact state. The tables also converge in
  probability to the correct label under every such law.
  This last assertion does not require one common full-measure
  set or almost sure convergence along all $k$.

The tests do not rule out any of these laws as an empirical
limit of an escaping orbit. In particular, the theorem predicts
the **observed** bit given each observed state. It gives no
guarantee of an error-free inverse trajectory when iterating a
table on a prescribed target.

## 2. The finite Markov comparison

Let $P$ be a stationary law of the labelled path. At a state
$v$, draw the next label according to the conditional distribution
of $e_0$ given $v_0=v$ under $P$, then make its specified edge
transition. Start with the $P$ marginal of $v_0$. This gives a
stationary Markov path $M$ with exactly the same single-edge law
as $P$. Keep the labels, including when two edges have the same
endpoints. No ergodicity of either path is assumed.

Write $b=H_P(e_0\mid v_1)=H_M(e_0\mid v_1)$. For the word
$W=e_0\ldots e_{m-1}$, the reverse chain rule gives

$$
 mb\ \le\ H_M(W\mid v_m)
     \ \le\ 3\log(m+1)+1+\mathbb E_M D(W).                     \tag{3}
$$

For the first inequality, in the summand for $e_i$ condition
additionally on $v_{i+1}$. Given this state the later labels and
terminal state provide no further information about $e_i$ by
the Markov construction. Thus each summand is at least $b$.
The inequality allows loss of information in the finite trit
update. The second inequality is the short-list estimate
[INVERSE (1)](INVERSE.md). The needed congruence for the
terminal residue follows by composition since the word has at
most $m$ odds.

## 3. Comparing drawdowns without assuming unchanged correlations

On the Markov path define weights $w_0=0$ and

$$
             w_{i+1}=\operatorname{proj}_{[0,1]}(w_i+\eta r(e_i)).
$$

They belong to $[0,1]$, change by at most $\eta$ in one step, and
are known before drawing the next label. For any constant
$u\in[0,1]$, writing $r_i=r(e_i)$, projection toward the interval
gives

$$
    (u-w_i)r_i\le
       \frac{(w_i-u)^2-(w_{i+1}-u)^2}{2\eta}+\frac\eta2
$$

because $|r_i|\le1$. Sum first with $u=1$ up to a maximizing
prefix and then with $u=0$ for the rest. This deterministic bound
is

$$
             D(W)\le \sum_{i<m}w_i r_i + 1/\eta + m\eta/2.       \tag{4}
$$

Define a function of one state using the Markov path,

$$
             a(v)=\frac1m\sum_{i<m}\mathbb E_M[w_i\mid v_i=v].
$$

The conditional independence of $w_i$ and the outgoing edge given
$v_i$, and equality of the edge laws, give

$$
 \frac1m\sum_{i<m}\mathbb E_M[w_i r_i]=\mathbb E_P[a(v_0)r_0].
$$

Moreover, using the same conditional independence for the next
state and the common stationary law of each edge,

$$
 \mathbb E_P[a(v_0)\mid v_1=v]
    =\frac1m\sum_{i<m}\mathbb E_M[w_i\mid v_{i+1}=v].
$$

Replacing $w_i$ by $w_{i+1}$ on the right costs at most $\eta$,
and then shifting the summation interval costs at most $1/m$.
Thus the displayed conditional expectation differs from $a(v)$
by at most $\eta+1/m$ on the support. Since $0\le a\le1$,

$$
 \mathbb E_P[(a(v_0)-a(v_1))^2]
       =2\mathbb E_P[a(v_1)(a(v_1)-a(v_0))]
       \le 2(\eta+1/m).
$$

This controls the variation of the weight even on the original
path. By stationarity, telescoping and Cauchy–Schwarz,

$$
 \begin{aligned}
 \mathbb E_P[a(v_0)r_0]
    &=\frac1k\sum_{i<k}\mathbb E_P[a(v_i)r_i]\\
    &\le \frac1k\mathbb E_P\left[a(v_0)\sum_{i<k}r_i\right]
             + \frac{k-1}{2}\sqrt{2(\eta+1/m)}\\
    &\le\frac1k\mathbb E_P D(e_0\ldots e_{k-1})
             + \frac{k-1}{2}\sqrt{2(\eta+1/m)} .
 \end{aligned}
$$

Combine this with (3) and (4) to get (2).

## 4. A table independent of the law

Consider the compact convex set of stationary labelled flows on
the finite directed graph of residues augmented by the last
$k-1$ labels. Each edge appends one label and drops the oldest
when $k>1$. A flow has total mass one and equal inflow and
outflow at every vertex. Every such flow is realized by a
stationary path, by using its edge transition probabilities.
Conversely every stationary path gives such a flow. Both mean
log loss and mean $k$-block drawdown are linear in the flow for
a fixed table.

Minimize the mean log loss minus mean drawdown divided by $k$,
against the worst such flow. Restrict each of the two
probabilities to be at least $1/(2m+2)$. This cost is continuous
and convex in the table and linear in the flow, so finite
dimensional convex minimax permits exchanging the two optimizations.
For a fixed flow take the conditional law of $e_0$ given $v_1$,
mixed with weight $1/(m+1)$ of a fair coin. It incurs at most
$H(e_0\mid v_1)+\log(1+1/m)$ bits of loss. Apply (2).
This yields the claimed single table and expected bound for every
stationary path, in particular every cycle with the uniform
starting date. The optimization is finite, with no assertion of
practical table size.

It remains to close an arbitrary unit path. From any unit one
can route to any prescribed unit $y$ modulo $3^m$ in at most
$4m$ steps. For an integer representative of $y$ choose
$d\in\{1,2,3,4\}$ such that $2^d y\equiv1\bmod3$ and
$2^d y\not\equiv1\bmod9$. Among the two choices of correct parity,
multiplication by four changes the residue modulo nine. The
predecessor $(2^d y-1)/3$ is again a unit. Repeat backwards $m$
times, then use the resulting blocks of one odd and $d-1$ even
departures in chronological order. They land at $y$ modulo
$3^m$ from every initial residue because the coefficient of the
initial state contains $3^m$. These are **labelled trit edges**.
They need not be a legal forward orbit on a prescribed integer.

Append such a route from $v_N$ to $v_0$ and apply the stationary
bound on the resulting periodic word. Drop the nonnegative extra
loss, pay at most one per extra $k$-window for drawdown divided by
$k$, and include up to $k-1$ windows crossing the initial boundary.
This proves (1).
