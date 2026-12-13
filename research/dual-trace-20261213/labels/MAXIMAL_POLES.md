# The maximal deformation has no negative ternary unit

**Proposed written lemma.** Apply [the maximal slope construction](MAXIMAL.md)
and [inverse parameter lemma](INVERSE_ARC.md). Use
$\beta=p/h>\log_2 3$, $P=2^p$, $\ell=3^h$,
$\delta=\sigma^h$, $\alpha=\ell/P<1$. For all large phases i
we have the series $R_i$ of [algebraic slopes §5](ALGEBRAIC_SLOPES.md)
with $\beta$ in place of $\lambda$.

Then for the first h of those phases there is a common constant
C such that
$$
                   \operatorname{ord}_X [t^j]R_i\ge -Cj
                                      \quad(j\ge1).                \tag{1}
$$
No supported negative address is a ternary unit. In particular
$D R_i$ has all its negative support in $(-1/3,0)$ and has
positive support at some phase. The entire series $R_i$ may
still have a negative tail obtained by doubling.

## 1. Growth in the reverse direction

Use the extension $\Psi$ to M and the quantities $D_n(y)$,
$D_n=D_n(F)$ of [the growth lemma](ARC_GROWTH.md). The
construction in §1 there needs only a fixed binary power of M
inside the domain of $\Phi$, supplied here by $N[C_0]\subset J^\#$
in MAXIMAL (with $N$ there the separable closure). It permits
a fixed additional binary denominator for the displacement.
The dilation law, rotations and identities of the original label
give (2)–(3) of the growth lemma unchanged. The bounded-cost
estimate (4) there holds for either sign of $\alpha-1$.
In particular $D_{n+C_1}\le K(D_n+1)$ with fixed K for any
fixed nonnegative integer $C_1$.

Let $b_{hr}$ be as in MAXIMAL (3), so
$pr\le b_{hr}\le pr+C_1$ for a fixed $C_1$. Then
$F^{2^{b_{hr}}}$ is separable over $A\delta^r M$. Choose a
polynomial witness with nonzero first partial, using finitely
many elements $\delta^r y_j$ with $y_j\in M$. Apply $\Psi$ and
subtract the original tuple by translating the variables.
The implicit estimate (5) of the growth lemma at cutoff
$n+b_{hr}$ gives
$$
 \begin{aligned}
       D_n
       &\le \max_j D_{n+b_{hr}}(\delta^r y_j)+O_r(1)\\
       &= \alpha^r\max_j D_{n+b_{hr}-pr}(y_j)+O_r(1)\\
       &\le \alpha^r K(D_n+1)+O_r(1).
 \end{aligned}
$$
Indeed $D_k(y_j)\le D_k+O_{y_j}(1)$ by the growth lemma §1.
Choose r once with $\alpha^r K<1$. Thus $D_n$ is bounded
independently of n, proving (1) as in that lemma.

## 2. Inverse paths

Suppose $y<0$ is a supported ternary unit at phase i and
t-degree q. Take H inverse odd steps, with H a large multiple
of h. Before each, double six to eleven times so the next
address is again a ternary unit. This is possible since two
generates the units modulo nine. All addresses stay negative.
If the total number of steps is a, the final x satisfies
$$
                       |x|\ge 2^a |y|/3^H .
$$
It is supported at phase $i+H$ at degree $2^a q$ by the
coefficient rules. Returning to the original phase changes
that degree to $2^{a-pH/h}q$ by periodicity. In particular
this is an integer, even if the exponent on two were negative.
On dividing the magnitude by the degree we obtain a ratio
at least
$$
                     (P/\ell)^{H/h}|y|/q .
$$
It tends to infinity, contradicting (1). The phases may be
reduced to the first h at the outset by the same periodicity.

Any negative odd address outside $(-1/3,0)$ would give a
negative ternary unit after a forward odd step. The endpoint
$-1/3$ is off the exponent lattice. The remaining negative
odd addresses move to positive ones immediately. Zero has no
support and all even coefficients are determined by their odd
parts, proving the other assertions.
