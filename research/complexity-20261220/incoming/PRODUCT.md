# A trit-table product for both positive obstructions

**PROPOSED.** This strengthens [the increment test](README.md).
All estimates below are elementary. We give one finite rational number
per odd depth. It converges, and its infimum in the limit is specified
by *all* positive cycles and escaping components. The missing direction
is an upper bound on the limiting product by $4/3$.

## 1. Statement

Use the odd return $S$, the sets $I_n$ and the finite recursion
$V_n$ on positive odd integers prime to three from [§1](README.md).
The logarithms below are natural. Define

$$
 L_n(y)=\log\frac{y-V_{n-1}(y)}{y-V_n(y)},\qquad
 {\cal P}_n=\prod_{y\in I_n}\frac{y-V_{n-1}(y)}{y-V_n(y)}
                          \qquad(n\ge1).
$$

The factors are rational and greater than one. The clock of a
primitive positive cycle $C$ is $(h_C,k_C)$, where $h_C$ counts
halvings and $k_C$ odd operations around one full ordinary lap.
Count the cycle once, with all its phases and its whole basin.
In the second product count each escaping component once and put

$$
 B_C=\sup_{x\in C}\sum_{j\ge0}\log(1+1/(3S^j x))
                 =-\log(1-D_C),
$$

with $D_C$ as in the increment test. Then

$$
 \boxed{\displaystyle
 \lim_{n\to\infty}{\cal P}_n =
      \prod_{C\ \mathrm{cycle}}\frac{2^{h_C}}{3^{k_C}}\,
      \prod_{C\ \mathrm{escape}}\exp(B_C)<\infty.}                 \tag{1}
$$

Every factor on the right is strictly greater than one. The
$1,4,2$ cycle contributes $4/3$, also the exact factor at $y=1$
for every finite table. Thus full positive Collatz is equivalent
to $\liminf_n {\cal P}_n\le4/3$. The product requires no cycle
counts or distinguished launches as input.

## 2. Winner persistence

Let $\alpha(x)=\log(1+1/(3x))$, $A_n(x)$ the halving clock, and
$\gamma_n(x)=\sum_{0\le j<n}\alpha(S^j x)$. Set
$b_n(y)=\log(y/(y-V_n(y)))$. Since

$$
      S^n x=3^n2^{-A_n(x)}x\exp(\gamma_n(x)),
$$

$b_n(y)$ is the maximum of $\gamma_n(x)$ over all $S^n x=y$.
The winner $X_n(y)$ is unique by oddness. The identity
$L_n(y)=b_n(y)-b_{n-1}(y)$ compares this maximum with one
shorter history ending at the **same** $y$. In particular

$$
   0<L_n(y)\le \alpha(X_n(y))\le1/(3X_n(y)).                       \tag{2}
$$

The upper bound follows by deleting the first edge of the winner,
and the lower one by prepending a unit predecessor to the old winner.
For $y=1$, staying at 1 always gives the largest possible
$\gamma_n=n\log(4/3)$.

For a fixed launch $x$ define

$$
 J_n(x)=b_n(S^n x)-\gamma_n(x),\qquad
 \ell_n(x)=\mathbf1_{J_n(x)=0}\,L_n(S^n x).
$$

The excess $J_n(x)\ge0$ increases weakly in n. Every comparison
to a competitor at equal odd depth survives by appending the common
future, with exactly the same difference of costs. Thus loss of
optimality is permanent. While $x$ wins,

$$
           \ell_n(x)=\alpha(x)-J_{n-1}(Sx).
$$

It follows that $\ell_n(x)$ decreases weakly for every $x$. Let
$\ell(x)$ be its limit and $W$ the set of launches winning at
every depth. Outside $W$ the sequence is eventually zero.

Recall from [§3](README.md) that summing $1/X_n(y)$ over $y\in I_n$
with $X_n(y)\ge K$ costs $O(K^{-\epsilon})$ uniformly in $n$.
Also $S^n x+1\le(3/2)^n(x+1)$ gives $S^n x\in I_n$ eventually
for each fixed $x$. Truncating the launch set, then using (2),
gives convergence in sum norm and

$$
                \lim_n \log {\cal P}_n=\sum_x\ell(x).            \tag{3}
$$

Only positive odd units are summed. The weights are uniformly
tight in **launch** coordinates. They can move to infinity
in the terminal coordinates.

## 3. Exact contributions

On an escaping component, [§4](README.md) gives the unique
maximizers $z_i$ of $D$ in the classes $C_i$ of equal-depth
meeting. For each fixed $x\in C_i$, the winner at $S^n x$
eventually equals $z_i$. Taking $x=z_i$ shows $z_i\in W$
by persistence. Equation (7) there gives, for large $n$,

$$
 \ell_n(z_i)=\log\frac{1-D_{i+1}}{1-D_i}>0 .
$$

The sum over the bilateral classes is $B_C$ by telescoping.

For a positive cycle, write its odd states $u_i$, in order
modulo $k=k_C$, and set $P=h_C\log2-k\log3=\sum_i\alpha(u_i)>0$.
Let $C_i$ contain the launches $x$ with $S^t x=u_{i+t}$
for all sufficiently large t. As an orbit traverses a positive cycle
its odd states are prime to three. Define

$$
      \Gamma_i=\sup_{x\in C_i}
               \big(\gamma_t(x)-\gamma_t(u_i)\big),
$$

taking t to be the first entrance of $x$ in the cycle. The
difference is constant thereafter. Before entry the orbit has
no repetition, so $\gamma_t(x)$ is bounded by an absolute
constant. To see this directly, apply the octave argument of
[§3](README.md) to these states, discarding the last
$\lfloor\log_2 X\rfloor$ indices of the transient at each octave
$[X,2X)$. For the rest all images through that many odd returns
are distinct at any fixed depth, and the discarded cost is
$O((1+\log X)/X)$ in that octave. Summing gives the claim.

Since $\gamma_t(u_i)\ge\lfloor t/k\rfloor P$, every positive
competitor for $\Gamma_i$ enters within bounded t depending on
the cycle. The supremum is attained by one of the finitely many
finite-depth winners there, including $u_i$ for depth zero.
Uniqueness follows by comparing at a common later depth. Denote
the winner by $z_i$. For large n,

$$
 X_n(u_{i+n})=z_i,\qquad b_n(u_{i+n})=\gamma_n(u_i)+\Gamma_i.
$$

Every fixed $x\in C_i$ therefore has eventual winner $z_i$ at
its own endpoints. Again $z_i\in W$ and these are the only
members of $W$ in the component. Subtraction gives

$$
        \ell_n(z_i)=\alpha(u_i)+\Gamma_i-\Gamma_{i+1}>0
$$

for large n. Strict positivity holds because the expression is
constant on that tail and each $L_n$ is positive. Summing around
the cycle yields $P$, proving (1) from (3).

## 4. Local structure and a summable upper error

In every component each class has just one member of $W$. In particular
$W$ is the set of launches with $\ell(x)>0$. The tests $J_n(x)=0$
identify a decreasing family of decidable predicates cutting it out.
By the adjacent-winner calculation in [§2](README.md) the ordered
members $z_i$ satisfy exactly one of

$$
\begin{array}{ll}
 z_{i+1}=S z_i,\quad a(z_i)\le4,
              & e^{\ell(z_i)}=(3z_i+1)/(3z_i),\\[2mm]
 z_{i+1}=3\cdot2^r z_i+c,\quad 0<c<2^r,\quad r\ge1,
              & e^{\ell(z_i)}=(3\cdot2^r z_i+c)/(3\cdot2^r z_i).
\end{array}                                                       \tag{4}
$$

Here $c$ is odd and prime to three. Indeed both winners in
that calculation stabilize at any fixed class and the next.
The exponent r of a switch is fixed by the two winners, or
by their halving-clock difference after they meet. Every $z_i$
even at a switch has $a(z_i)\le4$. Otherwise a smaller unit
predecessor of $S z_i$ would beat it already at depth one.

For fixed $n$, every launch contributing positively at $n+1$
already wins at $n$. Its contribution cannot increase. The
ones unaccounted for at $n$ have $S^n x\ge 2\cdot3^{n+1}$
and thus $x+1\ge6\cdot2^n$. The tail estimate gives

$$
        \log {\cal P}_{n+1}\le\log{\cal P}_n+O(2^{-\epsilon n}).
                                                                    \tag{5}
$$

This controls births caused by changing the finite table. A
direct route toward the missing estimate would charge enough
**permanent losses** among existing winners. In particular, if
for every fixed unit $x>1$ some depth admits a better launch
at $S^n x$, then $W=\{1\}$ and (1) proves Collatz. Requiring
a better launch for a given x still leaves a fixed-source
problem. The finite table and its mean bounds have not resolved it.


## 5. Finite replay

[The shared checker](check_incoming.py) computes enclosures of
$\log{\cal P}_n$ by the series for twice the inverse hyperbolic
tangent at $t/(2+t)$ where $t=e^{L_n(y)}-1\le1/3$. Consecutive terms
have ratio at most $1/49$. Integer floor rounding and a geometric
bound on the entire omitted tail enclose each contribution. It
also tests (4) on each finite transition and the exact trivial
factor at every depth.

| Odd depth | Enclosure for $\log {\cal P}_n$ |
|---:|---:|
| 4 | [0.489073086007, 0.489073086592] |
| 5 | [0.475121745679, 0.475121747273] |
| 8 | [0.513974947153, 0.513974986650] |
| 12 | [0.520798186625, 0.520801375362] |

Small-depth data alone give neither monotonicity nor a limit estimate.
