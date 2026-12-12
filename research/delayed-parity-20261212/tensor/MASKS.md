# Restoring an abelian code after local pruning

**PROPOSED.** We give an integral reduction to the simultaneous
error statement of [CODES](CODES.md). It permits exponentially
many deletions. The new ingredients here are an exact low-cost
filter on codewords with tunably rare false positives, and
truncation of an integer inclusion-exclusion sum. Neither
rounding a complex Fourier map to rationals nor dividing by
the number of copies is required.

Use base two for costs. Let $C\le A_1\times\cdots\times A_k$
be a code as in CODES, allowing the groups to vary with n.
Use a fixed number k of registers at fixed points, with
$\sum_j\log_2|A_j|=O(n)$. Choose **local** subsets $U_j$
and let $H=C\cap U$ with $U=\prod_j U_j$. Write $Y,T$ for
the indicator tensors of C and H, respectively. Suppose
$$
                     \delta=|H|/|C|=2^{-o(n)}.                    \tag{1}
$$
If $T=Z+L+G$ as in CODES with $\epsilon=\|L\|_F/\sqrt{|H|}=o(1)$,
there exists a decomposition $Y=Z'+L'+G'$ with
$\|L'\|_F=o(\sqrt{|C|})$, unchanged grid parameters, and $Z'$
a sum of $2^{o(n)}$ local linear images of Z. Local maps used
in the reduction are integral. The statement includes the
version over $\mathbb C$ with $G=0$ and no grid.

Consequently if also $b/(b+q)=o(1)$ in the grid case then
$\mathcal P(Z)\ge w(C)-o(n)$ by CODES. The same conclusion
holds on any translate of C by changing coordinates. The
lower bound on $\mathcal P$ uses the preprint-dependent theorem
in CODES. The reduction to Y has no such assumption.

## 1. A filter outside C

For any integer $h\ge1$ there is a random zero-one array F,
entrywise multiplication by which is a sum of $2^{O_k(h)}$
products of local zero-one masks. On C it is one with certainty.
For each word outside C the chance of a one is at most $2^{-h}$.

Indeed choose a uniform character of the quotient by C, pulled
back to the product of the alphabets. It is a product of local
characters. Record the angle of each local character in turns,
rounded down to a multiple of $1/m$ with $m=32k$. Accept if
the sum of these rounded angles is within $k/m$ of an integer.
All codewords pass. Off C the unrounded total is uniform on
the multiples of $1/d\bmod 1$ for some integer $d\ge2$, the
order of the tested coset. This follows by elementary finite
abelian duality. Passing requires the true angle within $2k/m$
of an integer, a probability at most
$(1+2\lfloor d/16\rfloor)/d\le1/2$.
Repeat h times independently. A full list of local rounded
angles determines acceptance. The disjoint union over accepting
lists expands F into at most $m^{kh}$ products of local masks.
All coefficients are integral.

## 2. Successive translations

Restrict all tensors to U by local projection, retaining the
target T. Choose a positive integer $s\to\infty$ sufficiently
slowly that
$$
 s\log_2(2s/\delta)=o(n),\qquad
                   e^{10s}\epsilon^2=o(1).
$$
This is possible by (1). Put $J=\lceil s/\delta\rceil$ and
$r=\lceil20s\rceil$. Choose independent uniform translations
$c_i\in C$ for $1\le i\le J$. Denote the translates by
$Z_i,L_i,G_i,T_i$, and put $B_i=\mathbf1_{U+c_i}$. Thus
$T_i=Y B_i$ with products interpreted entrywise. For each of
the four arrays use the same operation
$$
 \mathcal A(V)=
     \sum_{i=1}^J V_i
        \sum_{\substack{I\subseteq\{1,\ldots,i-1\}\\ |I|<r}}
              (-1)^{|I|}\prod_{j\in I}B_j.                         \tag{2}
$$
This uses at most $K=(J+1)^{r+1}=2^{o(n)}$ linear images,
each a translation followed by local masks and possibly a sign.

Fix $x\in C$. The number H' of hits, meaning $B_i(x)=1$,
is binomial with mean $J\delta\in[s,s+1]$. At the j-th hit
the coefficient in (2) equals
$$
                b_j=\sum_{u=0}^{r-1}(-1)^u\binom{j-1}{u}.
$$
There is no contribution from any nonhit because of the
initial projection. We have $b_1=1$, $b_j=0$ for $2\le j\le r$,
and $|b_j|\le 2^{j-1}$ always. Thus $\mathcal A(T)$ equals
one at x if $1\le H'\le r$. In all other cases the absolute
difference from one is at most $2^{H'}$. In particular
$$
 \mathbb E|1-\mathcal A(T)(x)|^2
       \le e^{-s}+ 2^{-r}\mathbb E\,8^{H'}
       \le e^{-s}+2^{-r}e^{7(s+1)}=o(1).                           \tag{3}
$$
Conditionally on the hit pattern the entries $L_i(x)$ at
hits have mean square at most $\epsilon^2$ since their
untranslated coordinates are uniform on H. Minkowski's
inequality and $\sum_{j\le H'}|b_j|\le2^{H'}$ give
$$
              \mathbb E|\mathcal A(L)(x)|^2
                   \le \epsilon^2 e^{3(s+1)}=o(1).                 \tag{4}
$$
No pointwise smallness is assumed of L.

## 3. Keep the correct grid

Outside C, $\mathcal A(T)$ is zero. The only norm bound needed
there before filtering is the crude
$\|\mathcal A(L)\|_F\le K\|L\|_F$. Take an independent F from
§1 with $h=\lceil 2\log_2 K+\sqrt n\rceil=o(n)$ and set
$$
 Z'=F\mathcal A(Z),\quad G'=F\mathcal A(G),\quad
 L'=Y-F\mathcal A(T)+F\mathcal A(L).
$$
The expected squared norm of $L'$ off C is at most
$2^{-h}K^2\|L\|_F^2=o(|C|)$. On C the expected squared norm
is $o(|C|)$ by (3)–(4). Choose a realization with that
bound. All operations preserve grid and divisibility, and
the total number of local linear images is $2^{o(n)}$.
The identity $Y=Z'+L'+G'$ proves the reduction.
