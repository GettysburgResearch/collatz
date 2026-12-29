# Uniform inverse counts at the critical slope of a tilted row

**Explore · PROPOSED.** The main new step relative to
[PR 248, Fourier §§4–6][fourier] is a bound on the reverse
numerator *inside a last-minimum block*. It works for slopes
below $\log_2 3$, even when the usual real inverse offset grows
exponentially. We include the trit-tree argument from that source
with the critical word bound instead of a strict bound. The
application to different clocks is in [Lags](Lags.md).

## 1. Statement

Put $\gamma=\log_2 3$. Take $\gamma-1\le s\le1$ and set
$$
 \sigma=\frac{\log_2(3(2^s-1))}{s},\qquad
 p(g)=(2^s-1)2^{-s g},\quad g=1,2,\ldots .
$$
Thus $1\le\sigma\le\gamma$. Indeed the numerator as a function
of $s$ has derivative $a=1/(1-2^{-s})$ decreasing to 2, so
$\sigma$ increases strictly between the endpoint values.

For a gap word $w=(g_1,\dots,g_n)$ put
$$
 S_i=\sum_{j\le i}g_j,\quad
 Z_i=\sum_{j=1}^i3^{j-1}2^{-S_j},\qquad D_i=S_i-\sigma i.
$$
The congruence $Z_n\equiv y\bmod 3^n$ uses inverses of two.
It is exactly the condition for integral inverse steps
$v\mapsto(2^{g_j}v-1)/3$ starting at $y$, by successive reduction
modulo three. Positive odd integer targets then give positive odd
launches, and every step specifies its exact valuation.

For each fixed $s$ we claim
$$
 \boxed{\displaystyle
   \sup_{y\bmod3^n}
        \sum_{\substack{D_i\ge0\ (1\le i\le n)\\ Z_n\equiv y\bmod3^n}}
                          2^{-sD_n}\ \le\ 2^{o(n)} .}              \tag{1}
$$
The sum is $3^n$ times a restricted probability for independent
gaps of law $p$. Its mean over the residues is bounded below by
a positive constant. Indeed the walk $D_i$ has drift
$a-\sigma>0$, so a sufficiently large first gap can cover the
all-time minimum of the independent tail with positive probability.

## 2. A single block

Fix an integer $L\ge2$. Allow a block of any length $j\ge L$
satisfying $D_i\ge0$ throughout the block and
$D_j\le D_i$ for $L\le i\le j$, computed from the block start.
Use unrestricted product probabilities on its allowed words,
without normalizing. Each word has probability at most $3^{-j}$
by the exact choice of $\sigma$.

Write $\mu_{(j)}$ for the resulting subprobability law of
$Z_j\bmod3^j$. Then
$$
                    \|\mu_{(j)}\|_\infty\le 3^{-j+o(j)}.         \tag{2}
$$
Take $K$ sufficiently large that $S_j>Kj$ has probability
$O(3^{-2j})$, by a small positive exponential moment. Fix a total
$u\le Kj$, the first $L$ gaps and a residue of $Z_j$. For the
remaining $d=j-L$ letters, write primes on the corresponding sums.
When $d>0$,
$$
       0<\frac{2^{S'_d} Z'_d}{3^d}
         =\frac13\sum_{i=1}^d
                   \frac{2^{S'_d-S'_i}}{3^{d-i}}
         \le d/3.
$$
The inequality uses $S'_d-S'_i\le\sigma(d-i)$ at the *right*
end. The numerator is an integer in one fixed residue modulo $3^d$
since $Z_j=Z_L+3^L2^{-S_L}Z'_d$. At fixed total the numerators
are distinct. Their binary valuation gives the first exponent
$S'_d-S'_1$, and after removing this summand and dividing by
three one recovers the remaining exponents in order. Thus there
are at most $1+d/3$ choices. The number of first words and totals
costs only $O_L((Kj)^{L+1})$. This proves (2).

## 3. Lists of independent blocks

For any list $B$ of allowed block lengths totaling $n$, concatenate
independently and let $\mu_B$ be the resulting subprobability on
$\mathbb Z/3^n$. Use counting measure for all norms. Fix $q>1$,
put $E(B)=\|\mu_B\|_q^q$ and
$$
       P=\limsup_n\frac1n\log_3\sup_{|B|=n}E(B),
$$
where $|B|$ means total length. At a cut $B=B_1 B_2$ after
$d$ letters the offset is $Z_d+3^d2^{-S_d}Z'_{n-d}$.
For each first residue, the remaining vector is the mass of
that residue times a probability mixture of translates and unit
multiples of $\mu_{B_2}$. Taking norms and summing over disjoint
residues yields
$$
                        E(B)\le E(B_1)E(B_2).                    \tag{3}
$$

Suppose $P>1-q$. Take a sequence with $\log_3 E(B)=Pn+o(n)$.
For every $\xi>0$ we have $E(C)\le C_\xi 3^{(P+\xi)|C|}$ on all
lists, with $C_\xi\ge1$. By (2) and the subprobability bound,
for all sufficiently large $j$ a single block has energy at most
$3^{(P-\epsilon)j}$ with fixed $\epsilon>0$. If the length in
blocks larger than $M$ is $b$, split around them to get
$$
 Pn+o(n)\le(P-\epsilon)b+(P+\xi)(n-b)+(1+n/M)\log_3 C_\xi .
$$
Taking a limsup, increasing $M$, then decreasing $\xi$ proves
that the limiting upper fraction in such blocks tends to zero.
In particular the longest block is $o(n)$. By (3), at any list
cut with both lengths comparable to $n$, each part again has
log energy $P$ times its length up to $o(n)$.

## 4. Convolution on a maximizing list

For clarity here are the details of the needed consequence of
the maximizing hypothesis, following [Fourier (15)–(16)][fourier].
For a maximizing sequence of lengths $m$, write $\mu=\mu_B$.
For each fixed $0<\alpha\le1$ there is $c>0$ such that
$$
 \|\mu*\nu\|_q\le e^{-cm}\|\mu\|_q
 \qquad
 \big(\nu\text{ a probability},\ \|\nu\|_\infty\le3^{-\alpha m}\big)
                                                                    \tag{4}
$$
for all sufficiently large $m$. Unit multiples of $\mu$ obey the
same bound by a change of variables.

Read least significant trits first. Use
$Q(x)=\mu(x)^q/E(B)$ as a probability. Partition the trits into
successive windows of a fixed length $h$, except possibly shorter
initial and final pieces, for any of the $h$ offsets. Given a
prefix $z$ of positive mass, let $p_z,r_z$ be the next-window
conditional probabilities under $\mu,Q$ respectively. Call a full
window flat when $\max r_z\le2\cdot3^{-h}$.

For every fixed $\rho>0$ we may choose $h$ so that, except for
exponentially small $Q$-mass, *each offset* has fewer than
$\rho m/h$ flat windows. To see this, use
$R(z)=\mu[z]/Q[z]^{1/q}$ with brackets denoting prefix mass.
The conditional expectation of its next ratio under $Q$ is
$\sum_u r_z(u)^{1-1/q}p_z(u)\le\|p_z\|_q$.
If the complete blocks inside this window have total length
$\ell$ and joint mass $a_0$,
$$
                   \|p_z\|_q\le
                  C_\xi^{1/q}3^{(P+\xi)\ell/q}/a_0 .
$$
Indeed expose the entire words of blocks starting before the
window, including any block crossing its left boundary. They
determine the prefix. Through the last complete interior block,
the projection is a translate of the independent normalized
interior law embedded injectively by the appropriate trit shift
and a unit. Projection can only raise the norm. Mixtures preserve
the upper bound. Use the trivial estimate with $a_0=1$ at
$\ell=0$.

A flat window instead gives a ratio expectation at most
$2\cdot3^{-h(1-1/q)}$. Relative to the last bound this saves
at least a factor $3^{-\kappa h}$ for large $h$, with
$\kappa=(P+q-1)/(2q)>0$. For $G$ flat windows among $b_0$
windows at the chosen offset, conditioning successively gives
$$
 E(B)^{1/q}\mathbb E_Q[3^{\kappa hG}]
   \le C_\xi^{b_0/q}3^{(P+\xi)\sum\ell/q}.
$$
Here $R$ starts at $\|\mu\|_1$ and ends at $E(B)^{1/q}$,
and $\prod a_0\ge\|\mu\|_1$ since only disjoint complete blocks
were included. The length missing from $\sum\ell$ is at most
$2M b_0$ plus the length in blocks larger than $M$. Choose $\xi$
small, then $M$ large, then $h$ large relative to $M,\log C_\xi$.
The right side divided by $E(B)^{1/q}$ is at most
$3^{\kappa\rho m/2}$ for sufficiently large $m$, by §3.
Markov's inequality and a union over offsets prove the claim.

On the $\nu$ side, a digit splits if its conditional probabilities
are at most $1-\epsilon$ each. Apart from exponentially small
$\nu$-mass there are at least $\alpha m/4$ splits for sufficiently
small fixed $\epsilon$. Indeed the reciprocal square root of the
drawn digit probability has conditional mean at most $\sqrt3$ on
a split and $1+\sqrt{2\epsilon}$ elsewhere. Divide by these bounds
and multiply along the path. The product has mean at most one, and
on the exceptional event is at least
$3^{\alpha m/2-\alpha m/8}(1+\sqrt{2\epsilon})^{-m}$.

Use $\rho=\alpha/16$. Delete both exceptional sets without
renormalizing. Their cost relative to $\|\mu\|_q$ is exponentially
small by the triangle inequality for convolution and the definition
of $Q$. Assign each remaining $\nu$ path to one offset with at
least $\alpha m/(8h)$ full windows starting on a split. For each
group every pair of retained paths now has at least
$\alpha m/(16h)$ such windows with the $Q$ side nonflat.

At a pair of prefix nodes write $r,v$ for the original conditional
window laws of $Q,\nu$. The norm $\|r^{1/q}*v\|_q$ is at most one.
On a split and nonflat window it is bounded by a fixed
$\theta<1$. Equality by strict convexity would force invariance
under a difference of two supported $v$ values distinct modulo
three. This generates the cyclic group on $h$ trits, contradicting
$\max r\ge2\cdot3^{-h}$. Compactness makes the gap uniform.

To multiply the savings, let $T$ be the remaining convolution norm
at the pair of nodes, using conditional $Q^{1/q}$ and $\nu$
restricted to retained leaves without renormalization. For child
pairs write $T_{u,w}$ for that norm. Grouping by the output window
of length $l$ gives
$$
  T\le\left(\sum_{b\bmod3^l}
      \left(\sum_{u+w\equiv b\bmod3^l}
           r(u)^{1/q}v(w)T_{u,w}\right)^q\right)^{1/q}
       \le\|r^{1/q}*v\|_q\max_{u,w}T_{u,w}.
$$
The carry translates the remaining output for each child pair.
Zero-mass pairs have zero norm. If the root is positive, following
maximizing children reaches a retained pair, so at least
$\alpha m/(16h)$ factors save $\theta$. At the root
$Q^{1/q}=\mu/\|\mu\|_q$. Summing over offsets proves (4).

## 5. Contradiction at an interior cut

Take $K$ as in §2 and a small fixed $\epsilon>0$ with
$2(K+1)\epsilon<\gamma$. Cut a maximizing list after
$d\in[\epsilon n,2\epsilon n]$ letters at a block boundary, possible
by §3. Write $m=n-d$, $E_1,E_2$ for the two energies. Prefix
totals $u>Kd$ cost $O(3^{-2d}) E_2^{1/q}$ in norm. This is
exponentially small relative to $(E_1 E_2)^{1/q}$ since
$\log_3 E_1=Pd+o(n)$.

For a given $u\le Kd$, group prefixes by their residue $z$ modulo
$3^d$, with group masses $p_{z,u}$. The conditional carry laws
of $(Z_d-z)/3^d\bmod3^m$ have distinct atoms for distinct words
in each group. Indeed $2^u Z_d<2^{(K+1)d}<3^n$, using the all-ones
bound $Z_d\le(3/2)^d$, and the integer numerators are distinct.
The output after that prefix is exactly the convolution of the
carry law with the suffix law multiplied by the unit $2^{-u}$.

Fix sufficiently small $\alpha>0$. At this $u$, groups with maximum
conditional atom at most $3^{-\alpha m}$ cost at most
$e^{-cqm}E_1 E_2$ in $q$th power of the norm, by (4) and
disjoint first residues. For all other groups,
$$
   \sum_{\rm other} p_{z,u}^q
       \le 3^{q\alpha m}\sum_{w\text{ prefix}}p(w)^q
       \le 3^{q\alpha m+(1-q)d}.
$$
Here $p(w)$ is the product probability. Each prefix closes on a
block boundary, so the critical inequality $p(w)\le3^{-d}$
suffices. This is exponentially smaller than $E_1$ since
$P>1-q$, with $\alpha$ chosen after $\epsilon$. The trivial
convolution bound costs only the additional factor $E_2$ in
$q$th power. Summing the norms over $O(n)$ totals contradicts
$\log_3 E(B)=Pn+o(n)$.

Thus $P\le1-q$. Taking the maximum atom at most the $q$-norm and
then letting $q$ grow gives $\|\mu_B\|_\infty\le3^{-n+o(n)}$
uniformly in lists at fixed $L$. Every word in (1) can be cut at
the last minimum of $D$ over indices $L,\dots,n$. Its suffix
again satisfies the prefix constraint, so repeat until fewer
than $L$ letters remain. Dropping compatibility at the cuts gives
the list upper bounds just proved, with at most a factor $3^L$
lost in normalized mass on the remainder. The number of possible
lists is at most $\sum_{k\le n/L}\binom nk$ by marking the cuts.
Its upper exponential rate tends to zero as $L\to\infty$.
This proves (1).

[fourier]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/strike/FOURIER.md
