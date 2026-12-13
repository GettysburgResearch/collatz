# Effective counts for the sharper descent and observation tests

**PROPOSED.** There are two different conclusions here.

1. **Unconditionally**, for each fixed rational choice of parameters
   and positive rational tolerance in the tests below, we can
   compute a bound on the **number** of dyadic scales
   $[2^j,2^{j+1})$ of the word length n admitting even one
   violation. All paths and all n in one scale are tested
   together. We use [DYADIC](DYADIC.md), including its use of
   Evertse–Ferretti. This does not locate the exceptional scales.
2. **Conditionally**, using the effective rational Subspace Theorem
   assumption of [COMPUTABLE](COMPUTABLE.md) through
   [TANGENT](../cycles/TANGENT.md) and its separate short
   logarithmic tangent vectors input, we can compute a threshold
   above which there are no violations. We have not verified
   the external preprint or its effectiveness. No useful
   practical constants are asserted.

## 1. Tests

Use binary logs, $\gamma=\log_2 3$, $c=\gamma-1$. In each
of these statements an upper bound includes an arbitrary
fixed tolerance $\epsilon>0$. The effective conclusions
above concern the number of scales, or conditionally the
threshold, for violations of that upper bound.

* For positive integer starts, $N\ge n$, $x_0\le2^{Bn}$ and
  $p_N(n)\le Dn$, [GREEDY (1)](GREEDY.md) bounds
  $\max_{i\le N-n}\log_2 x_i/n$ by $\gamma B+\gamma c D$.
* Under the same hypotheses with $x_0,\ldots,x_{N-1}$
  distinct, [RETURNS](RETURNS.md) bounds $(N-n)/n$
  by $B+\gamma D+F(D)$, with F from its (1). One can omit
  $B+\gamma D$ for a fixed start with the start supplied
  to the algorithm.
* For signed rational starts, use the hypotheses and the
  coefficient in [HORIZON (1)](HORIZON.md), with $n$ the
  floor of the binary log of the magnitude of the start.
  The quantity bounded is $N/n$.

## 2. Effective arithmetic test with the strict gap term by term

In [DYADIC (2)](DYADIC.md) write
$Z=z+\sum_i U_i b_{s_i}$ with **individual** unit terms,
allowing fixed signs. Require $z$ integral, Z nonzero and
integral outside $S=\{\infty,2,3\}$, and $\ell_v$ as there.
Replace the inequalities involving H and the difference
by
$$
 \begin{split}
      \ell_\infty(U_i b_{s_i})+t&\le\ell_\infty(z)
                                          \quad\text{for all }i,\\
      -\ell_2(Z)&\ge
          \ell_\infty(z)+\sum_{s,v\in S}\ell_v(b_s)+t ,
 \end{split}                                                       \tag{1}
$$
where the sum uses the separate dictionary labels once
each and $t>0$ is fixed rational. All variables are nonzero,
of log height at most An for fixed computable A, with the
$U_i$ positive S-units and the $b_s$ integral outside S.

To see that the scale count is computable, use the closed
tests of DYADIC §2 with these new starting conditions.
The argument of its §§3–4 gives the same coefficient field
$K_0$, the same independence of monomials in the lifted
basis, the maximum real log evaluation and inequality (4)
of that note for $K_0$-bases. Apply GREEDY §2 over $K_0$.
More explicitly, in the lifted lattice box take the greedy
basis of monomials times z or a dictionary label over $K_0$.
A nontrivial $K_0$-combination of z columns still has the
largest real weight of its terms by the monomial evaluation.
At equal real log, put z columns first. Hence they all
survive. Each $U_i$ differs from a lifted monomial by a
factor in $K_0$ and the first line of (1) gives strict
triangularity for replacing z by Z at the binary place.
The same volume and boundary count gives GREEDY (6),
contradicting the second line of (1).

The finite infeasibility search in DYADIC §5 therefore
terminates and gives the unconditional count. For the
conditional threshold one may instead use the rational
tests of COMPUTABLE §§3–4 with the starting conditions (1)
and apply GREEDY §2 directly over the rationals. Alternatively
use the same $K_0$ proof, replacing the exceptional-scale
count for DYADIC (3) by a threshold from the assumed
effective subspace list, as in COMPUTABLE §3.

## 3. Effective test on a high segment

Take fixed positive bounds K, B, L, a and a positive
integer r. Consider a signed rational trajectory with
common odd denominator d such that
$$
   J\le Kn,\qquad
   |x_i|\ge2^{a n}\ (0\le i\le J),\qquad
   \log_2 |x_0|,\log_2 d\le Bn .
$$
Suppose its J departure bits are a concatenation of at
most r pieces, each a positive power of a concatenation of
at most r substrings of a common reference of length
$l\le Ln$ having E even bits (zeros). Then, in the two
effective senses above,
$$
 J\le\log_2 |x_0|+\gamma l-c E+(R+1)\log_2 d+\epsilon n,
       \qquad R=2r^2+1+r.                                        \tag{2}
$$
Here R can be replaced by any supplied bound on the
total number of different reference intervals used and
short fixed-point labels needed after the following cuts.
R does not depend on the cutoff used for short words.

Use $\lambda>0$ small rational. If a word raised to a power
has length at most $\lambda n$ before powering, retain the
power as a single fixed-point contribution. Otherwise
expand it, using at most $K/\lambda$ copies. Cut the reference
at the endpoints of the original substrings used for expanded
words. There are at most $2r^2+1$ resulting intervals, and
at most r short fixed-point labels. Thus the lists of terms,
indices and signs in §2 are computably bounded for each
$\lambda$.

Let D clear the short fixed-point denominators as in
HORIZON §3. Then $\log_2 D\le\gamma R\lambda n$.
Use the same z, Z and dictionary labels, omitting zeros.
By the even-edge saving of RETURNS §2,
$$
 \ell_\infty(z)+\sum_{s,v\in S}\ell_v(b_s)
 \le \frac{\log_2 |x_0|+\gamma l-c E+(R+1)\log_2 d}{n}
                      +\gamma((R+1)R+R)\lambda .
$$
In this estimate each fixed point before clearing has
numerator at most $3^{\lambda n}$ and a nonzero integer
denominator in the usual unreduced expression. For every
prefix multiplier V one has
$$
   \log_2 |V|\le\log_2|x_0|-a n+O(Kn2^{-a n})
$$
effectively, by multiplication of the branch identities.
The ordinary reference terms use the sum formula at the end
of HORIZON §3, so that their real log excess over that of z
is at most $-a n+\log_2(1+Kn)+O(Kn2^{-a n})$.
For a short fixed-point term the same estimate holds with
$\gamma\lambda n$ in place of $\log_2(1+Kn)$.

Take $\lambda$ small enough that the cost error is less
than $\epsilon/2$ and $\gamma\lambda<a/4$.
Since $-\ell_2(Z)\ge J/n$, a violation of (2) gives (1)
with $t=\min(a,\epsilon)/4$ beyond a computable elementary
threshold. All heights are bounded by computable multiples
of n from the bounds on lengths, denominators and initial
height. For example $|x_i|+1\le(3/2)^J(|x_0|+1)$.
This proves the two effective claims for (2) by summing
counts, or taking maxima of thresholds, over the finite
list of arithmetic tests.

## 4. Reduction of the three tests

Use the graph of [HEIGHT_COST §4](HEIGHT_COST.md) with $0<\theta<1/4$
for the integer tests. The numbers of roads and compressed
pieces on any interval of length at most Kn are computably
bounded for fixed K by the counts in COMPUTABLE §5.
Clipping a power at the ends of the interval needs at most
two additional partial copies. Each is a concatenation
of at most the original number of substrings. This gives
a computable r in (2). The reference has length at most
$(D+\theta)n$ and E is the number of even graph arcs.

In particular for any fixed log floor $an>0$, initial
log height at most B'n and tolerance $\delta>0$,
(2) gives [RETURNS (5)](RETURNS.md) with $m$ taken to
be the actual initial log height divided by n and the
error replaced by $\delta$. There is no upper length
restriction if one takes $K>B'+\gamma(D+\theta)+\delta+2$
and truncates a longer violating interval.

For GREEDY (1), start just after the last date below
$2^{mn}$ before the maximum through date $N-n$, using
$m>B$. The log height there is at most $mn+1$. If the
maximum stays below $mn$ in logs there is nothing to
prove. Otherwise the high part has normalized length
at most $m+1/n+\gamma(D+\theta)+\delta$. Its growth
per step is at most $c+2^{-mn}$, so the upper bound
tends to $\gamma B+\gamma c D$ as first n increases,
then $m\downarrow B,\theta,\delta\downarrow0$.
All elementary errors here are effective.

For RETURNS (1) use $\tau=1-\theta$ and $0<a<\tau$
as there. An initial high interval discarded when necessary
has normalized length at most $B+\gamma(D+\theta)+\delta+1/n$.
For a fixed start a computable threshold ensures it is below
the floor. Each retained interval with a date at or above
$\tau n$ starts at height at most $an+1$ and contains at
least
$$
     U n=\frac{(\tau-a)n-1}{c+2^{-an}}
$$
low ascent dates. Each completed descent has at least
$V n=(\tau-a)n-1$ even low dates. For $M\ge1$ retained
intervals we therefore have
$$
 \begin{aligned}
      M U+(M-1)V &\le D,\\
      \frac{N-n}{n}
       &\le D+M\left(a+2/n+\gamma(D+\theta)
                    -c(M-1)V+\delta-U\right)-(M-1)V
 \end{aligned}
$$
apart from the possible initial discarded interval already
priced. For $M=0$ use D on the right. These estimates converge
to those used in (6) of RETURNS. For all small parameters
and large n one has $U>1/2$, so it suffices to check
$M\le 2D$. To choose parameters effectively, enumerate
positive rational $\theta,a,\delta$ and elementary thresholds
until for each such integer M either the first inequality
is strictly impossible or the second gives the desired
upper bound with strict slack inside the tolerance.
Use lower bounds on U and V from the threshold and upper
bounds on $1/n$, with rational interval arithmetic. The
finite choice of M and the positive tolerance ensure termination.

For HORIZON choose rational $0<\theta<1$ approximating
its infimum within a small part of the tolerance.
Truncate to a fixed computable K above the targeted bound.
Apply (2) to $J=N-k$ with $a=\eta$. Use whole roads and
short first-return words as in HORIZON §2 so that
$R+1\le5A/\theta+10$ there. For the counting bound with
the cutoff, a short **single road** may always be expanded
as one copy, reserving fixed-point labels just for the
short first-return words. Whole roads require no additional
cuts. The bound on k and the numbers of pieces for this
choice of $\theta$ are effective by averaging and the chunk
length cutoff $\lfloor k/4\rfloor$, now a fixed positive
fraction of n for large n. Finally
$\log_2|x_0|<n+1$ and $\log_2 d\le b(n+1)$, so all further
errors after adding k are effective. This completes the
reductions.
