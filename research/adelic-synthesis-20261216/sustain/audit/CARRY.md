# Absolute continuity in the range needed for synchronized classes

**PROPOSED.** Let the independent positive gaps have probabilities
$p(1-p)^{a-1}$, $a\ge1$. Let $\mu$ be the law on $\mathbb Z_3$
of $\sum_{j\ge1}3^{j-1}2^{-A_j}$, with $A_j$ the sum of the
first j gaps. For
$$
                    1/3\le p\le 6/11
$$
we give a proof that $\mu$ and normalized Haar measure on
the units have the same null sets. The range includes all
parameters used below for a fixed hypothetical escaping
component.

This argument uses the prefix and carry method of David Leen,
[Tilted 3-adic Syracuse laws](https://doi.org/10.5281/zenodo.23268832),
as described in [Weaver 37 §3](https://rstation.ai/problems/collatz/papers/37/v2)
and [Wren 154 §4.3](https://rstation.ai/problems/collatz/papers/154).
Compare the reported upper endpoint $0.550024$ there, higher
than the one needed here. We give the details from scratch,
using a linear entropy bound and a maximum of the refinement
sequence. In particular we need no uniform estimate on the
likelihood of a particular positive representative.

## 1. The information in one trit

Write $L=\log 3$, using base two, and let $\omega=e^{2\pi i/3}$.
For any random variable Z in the trit ring put
$$
 J_j(Z)=\mathbb E
       \left|\mathbb E[\omega^{Z[j]}\mid Z\bmod3^{j-1}]\right|^2,
$$
where $Z[j]$ is trit j counting from one at the units digit.
Use this notation also for the law of Z. It lies in $[0,1]$
and is convex as a function of the law, by conditioning
additionally on the mixing index. Multiplying Z by a unit or
adding a constant preserves it, since each operation permutes
the lower trits and acts on the next trit by a permutation.
Also $J_{r+s}(3^r Z)=J_s(Z)$. For independent X and Y,
$$
                     J_j(X+Y)\le J_j(X)J_j(Y).                  \tag{1}
$$
Indeed reveal their lower trits separately, fixing the carry.
The two conditional expectations multiply up to a phase.

For a distribution q on the three symbols and
$u=|\sum_i q_i\omega^i|^2=(3\sum_i q_i^2-1)/2$, its entropy obeys
$$
                   \tfrac43 u\le L-H(q)\le 2u/\ln 2.            \tag{2}
$$
The upper bound uses $\ln x\le x-1$ in the relative entropy.
For the lower one maximize $H(q)+2\sum q_i^2$. The maximum is
interior by the infinite derivative of $-x\log x$ at zero.
The derivative of $-x\log x+2x^2$ first decreases then increases,
so there are at most two distinct coordinates at a maximum.
If there are two, the larger cannot repeat since the second
derivative there is positive. Thus consider
$(a,(1-a)/2,(1-a)/2)$ with $1/3\le a<1$. The derivative of
$L-H(q)-4u/3$ in a is
$\log(a/(1-a))+3-6a$. Its roots are $1/3,1/2,2/3$ and there
are no others, since its derivative has at most two roots.
The minima are at $1/3,2/3$, both zero. This proves (2).

## 2. Prefix contraction

Write $J_j=J_j(\mu)$ and
$$
 Y_r=\sum_{j=1}^r3^{j-1}2^{-A_j},\qquad
 K_{r,s}=\mathbb E J_{r+s}(\mathcal L(Y_r\mid A_r)),\quad s\ge1 .
$$
In this last expression average over values of the total.
By (1) and convexity,
$$
           J_{r+s}\le K_{r,s}J_s,\qquad
              K_{r+t,s}\le K_{r,t+s}K_{t,s}\le K_{t,s}.          \tag{3}
$$
For the first inequality condition on $A_r$ in
$Y_r+3^r 2^{-A_r} Z'$ with independent tail $Z'$ of law $\mu$.
For the second, condition on the two separate totals of r and t
gaps instead of just their sum. The two words are conditionally
independent and their totals are independent before conditioning.
In particular $K_{r,s}$ decreases weakly with r at fixed s.

Put $m=1/p$ and $H=m\log m-(m-1)\log(m-1)$, the entropy of one
gap. For any $c>m/L>1$ we have
$$
 (H-L)r\le
    \sum_{s=1}^{\lfloor(c-1)r\rfloor}
                     (L-\tfrac43 K_{r,s})+o(r).                 \tag{4}
$$
To see this, the total $A_r$ has entropy $O(\log r)$ by its
mean. Given that total the first $\lfloor cr\rfloor$ trits of
$Y_r$ determine the gap word up to conditional entropy $o(r)$.
Indeed $B=2^{A_r}Y_r$ is a positive integer, and in ordinary
absolute value $Y_r$ stays bounded almost surely over all r
by the strong law and $m>L$. Thus $B<3^{\lfloor cr\rfloor}$
with probability tending to one. On this event its exact
integer value is known, and the binary orders recover the word
as in [Rényi §3](RENYI.md). Reveal the event at cost at most
one bit. On its complement the conditional entropy costs at
most $\mathbb E[A_r\mathbf1_{\rm complement}]=o(r)$ by
Cauchy–Schwarz, since there are at most $2^{A_r}$ words at
that total. Apply the chain rule to these trits, using L per
trit through r and (2) afterwards. This proves (4).

## 3. A maximum of the sequence

We claim that for some $\gamma>1$ and some $c>m/L$,
$$
       H-L>(c-1)L-\frac{4}{3(\gamma+1)}
                                \frac{(c-1)^{\gamma+1}}{c^\gamma}.
                                                                    \tag{5}
$$
By continuity check the strict comparison at $\gamma=1,c=m/L$.
The difference between left and right is
$$
          f(m)=H-m+\frac{2(m-L)^2}{3mL}.
$$
On $11/6\le m\le3$ this is concave, since
$f''(m)=-1/(m(m-1)\ln2)+4L/(3m^3)<0$. The endpoint values are
respectively above $0.003$ and $0.035$. For example these
bounds follow using
$1.58496<L<1.58497$, $2.32192<\log 5<2.32194$,
$3.45943<\log 11<3.45944$, verified by taking integer powers.

If $j^\gamma J_j$ were unbounded, take arbitrarily large N
attaining a positive maximum through N. Put $r=\lfloor N/c\rfloor$.
For $1\le s\le\lfloor(c-1)r\rfloor$ we have by (3)
$$
             K_{r,s}\ge K_{N-s,s}\ge J_N/J_s\ge (s/N)^\gamma .
$$
All these denominators are nonzero by (3). Insert in (4) and
divide by r. A Riemann sum contradicts (5), so
$J_j=O_p(j^{-\gamma})$.

Let $\mu_j$ be the law through j trits and $\lambda_j$ uniform
on all $3^j$ trit strings. By (2) and the chain rule,
$$
         D(\mu_j\Vert\lambda_j)\le(2/\ln2)\sum_{i=1}^j J_i=O_p(1).
$$
The densities of the successive restrictions form a uniformly
integrable Haar martingale by the entropy bound. Their limit
in $L^1$ gives a density of $\mu$.

## 4. Equivalence on units and the logarithmic average

Let h be Haar probability on $U=\mathbb Z_3^\times$. For
$F_a(y)=(3y+1)/2^a$, $\mu$ is stationary for the independent
forward substitutions $F_a$, all having positive probabilities.
If $E\subset U$ is a set of full $\mu$-measure on which its
Haar density is positive, choose it to be precisely the set of
positive density. Then $F_a(E)\subset E$ up to h-null sets
for every a. Indeed $F_a$ is injective with constant Haar
Jacobian and $(F_a)_*\mu\ll\mu$.

Choose a uniformly from 1 through 6. This forward chain preserves
h. In fact each x in U has exactly two legal inverse exponents
in that range leading to U, since 2 generates the units modulo
nine, and the inverse Jacobian is three. The chain forgets
its initial state through j trits after j steps because each
step is contracting by $1/3$ at three. Hence h restricted to E
and normalized, which is also stationary by the inclusion and
Haar preservation, must be h itself. This proves $h(E)=1$.

In particular for either unit class i modulo three and its
normalized Haar law $h_i$,
$$
        \int_U \log \mu(x+3^n\mathbb Z_3)\,dh_i(x)=-Ln+o(n).
                                                                    \tag{6}
$$
Indeed the scaled masses converge to a positive finite density
h-almost everywhere. The unscaled log divided by n is uniformly
bounded, since an inverse from a unit can at every step stay
in U using an exponent at most six. Apply dominated convergence.
The averaging in (6) will be used before returning to an
individual prescribed unit.
