# How large must a change in the window slope be?

**PROPOSED written argument.** Use the notation of
[WINDOW](WINDOW.md). For $0<b<\nu$ define the observed slope
$$
 S(b)=\lim_{h\downarrow0}\frac1h
       \lim_{n\to\infty}\frac1n\int_{e^{-(b+h)n}}^{e^{-bn}}
                                      f_n(u)\,\frac{du}u.
$$
The order of limits matters. We show for every cycle rate $b<\nu$
$$
 \boxed{\qquad S(b-)-S(b)\ \gg\ \sum_{\nu_C=b}|C| .\qquad}       \tag{1}
$$
Here $|C|$ counts shortcut steps and the constant is absolute.
Thus the change in slope is large even for a cycle whose basin
could have very small density. We use the proposed strict-column
bound of [STRICT](STRICT.md) and WINDOW. For the separation of the
entrances used below see [Siblings.lean](Siblings.lean), built after
Section with Std.

## A lower bound independent of the target

For any positive integer y prime to three, write $P(y)$ for the
positive integers visiting y under T. There is an absolute $c>0$
with
$$
 \liminf_{X\to\infty}\frac{1}{\log X}
             \sum_{\substack{a\le X\\a\in P(y)}}\frac1a
                       \ \ge\ \frac c y .                         \tag{2}
$$
This uses logarithmic density. For comparison, the fixed-target
positive lower **natural** density theorem is cited in
[RENEWAL §4](RENEWAL.md). The argument here is an alternate way
to obtain the positivity required for the equivalence in WINDOW.

Fix $\theta=22/35$ and use the strict reverse words in STRICT,
ending at the j-th one. All their nonempty prefixes have slope
at most $\alpha=3^\theta/2<1$ and intercept in $[0,B]$ for fixed B.
Take an absolute integer r such that $2^r(1-\alpha)>B$. Target
$z=2^r y$, still a unit. At grade j the sum of the slopes A
of legal strict words at z is bounded below by an absolute
constant for all sufficiently large j, uniformly by (S).
Retain lengths $t\le10j$. The deleted weight even without the
two tests is at most
$3^j\Pr(\operatorname{Bin}(10j,1/2)<j)$, exponentially small.

The decoded integer a for such a word satisfies
$z=Aa+\beta$. In fact the ancestor decoded at every nonempty
prefix is strictly above z since $(z-B)/\alpha>z$. Thus this
is a first visit to z, whether or not z is periodic. The parity
word is determined by a up to that visit. In particular distinct
words, including those at different grades, give distinct a.
We have
$$
          a\le 2^{10j}z,\qquad 1/a\ge A/z,\qquad a\in P(y).
$$
Sum over all retained grades up to
$\lfloor\log_2(X/z)/10\rfloor$ to prove (2). The threshold X
for a given fraction of the lower bound can depend on y.

## Disjoint entrances

On any forward-invariant set where T is injective, every odd x
in the set has a sibling $z_x=3x+1$ outside the set with
$Tz_x=Tx$. The sets $P(z_x)$ are disjoint since immediately
after such a visit the trajectory is inside forever.
This applies to a cycle or to the union of any number of
disjoint cycles. It also applies to one nonrepeating forward
trajectory. Siblings.lean proves uniqueness of both the odd
label and the visit time, and checks the track hypotheses
for return sets and nonrepeating orbits.

All $z_x$ are units. On a cycle C, the natural density $p_C$
of its basin equals its logarithmic density by partial summation.
Hence (2) gives
$$
     p_C\ \ge c\sum_{\substack{x\in C\\x\ {\rm odd}}}
                 \frac1{3x+1}
          \ \ge\ \frac{3c}{4}|C|\nu_C .
$$
The last inequality follows from
$|C|\nu_C=\sum_{x\ {\rm odd}}\log(1+1/(3x))$ on the lap.
As another consequence, any failure of convergence gives a unit
target in a failed orbit, so (2) and existence of $p_1$ give
$p_1<1$ without appealing separately to the external fixed-target
positivity theorem.

## Consequences for the spectrum

By WINDOW (2), $S(b)=\sum_{\nu_C>b}\nu p_C/\nu_C$. The sum
is locally finite at every $b>0$. We obtain (1) and also
$$
        \sum_{C}|C|\nu_C\ll 1,\qquad
        \sum_{\nu_C>b}|C|\ll S(b).
$$
If $\mu(\log_2 3)\le M$ is any finite irrationality-exponent
bound, a rate b has
$$
      b=(k_C/|C|)\log 2\,
           (|C|/k_C-\log_2 3)\ \gg_\epsilon\
                                  |C|^{-M-\epsilon}
$$
for $b$ sufficiently small. Hence each jump there has size at
least a constant times $b^{-1/(M+\epsilon)}$. For instance, under
[Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11)
one could take $M=3$. In that case an upper bound
$S(b)=O(b^{-\delta})$ with any $\delta<1/3$ would imply only
finitely many cycles, by testing just below their rates. Such an
upper bound has not been shown here. Even boundedness alone
would still allow finitely many nonordinary cycles and escape.
