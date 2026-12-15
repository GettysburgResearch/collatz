# High Fourier moments of the dyadic parity law

**PROPOSED theorem, with the sparse-clock estimates of [PR 231, GAPS][G].**
Write $T(x)=(3^e x+e)/2$ on $\mathbb Z_2$, $e=x\bmod 2$.
Let $\eta_p$ be the probability law on $\mathbb Z_2$ for which successive
parities of $T$ are iid Bernoulli-$p$. This specifies a unique probability
by the parity bijection at each finite level. Use the dual group
$\mathbb Z[1/2]/\mathbb Z$ with counting measure and the Fourier convention
$\widehat\eta(\xi)=\int e^{2\pi i \xi x}\,d\eta(x)$, where the pairing is
read modulo one.

For each $0<p<1$ with $p\ne\log_3 2$ there is a finite $d_0=d_0(p)$ such that
$$
       \boxed{\qquad \sum_\xi |\widehat\eta_p(\xi)|^{d_0}<\infty .\qquad}      \tag{1}
$$
More quantitatively there is $C=C(p)<\infty$ such that for every $n\ge1$,
$d>C$,
$$
   \sum_{\operatorname{ord}(\xi)\in\{2^{2n-1},2^{2n}\}}
              |\widehat\eta_p(\xi)|^d\ \le\ n^{\,1-d/C}.             \tag{2}
$$
Thus for all sufficiently large integers $d$, the $d$-fold convolution
of the parity law has a continuous Haar density with absolutely convergent
Fourier series. This density tends uniformly to one as $d\to\infty$,
since $|\widehat\eta_p(\xi)|<1$ at every nonzero frequency by full support.

In [global/ADDITIVE (3)](../global/ADDITIVE.md), this proves
$A_d(p)=0$ for all sufficiently large even $d$. In particular its (5)
gives a $2^{o(n)}$ estimate for the Fourier moment of the
**ordinary inverse sets** there under that note's additional hypotheses.
We do not obtain (1) for a specific small $d$ such as six. The constants
in the argument are large. Also (1) concerns the dyadic law, with no
direct pointwise conclusion for a trit target.

[G]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md

## 1. A reversed endpoint for the sparse-clock estimates

Use natural logs and entropies. Consider the model
$$
        M=4,\quad Q_i=3^{r_i},\qquad Q_i x_{i+1}=M x_i+a_i ,
   \quad a_i\in\mathbb Z,\quad -1/2<x_i\le1/2,\quad 0\le i<n .
$$
Here $r_i\in\{0,1,2\}$, with reference law $\pi=\operatorname{Bin}(2,p)$,
and we assume
$$
                     2\log2-2p\log3>0.                            \tag{3}
$$
Sections 1–3 give the theorem for this range. Section 4 addresses the
range of strictly negative drift. The zero-drift case is left open.

Take **any** joint law of a random frequency $\xi$ of order as in (2)
and of the $n$ clocks $r_i$. Set $x_0=\xi$ in the chosen interval.
Compute $x_{i+1}$ by multiplication by $M$ and division by $Q_i$
in the dyadic character group. This gives unique labels, and
$$
                x_n=0,\qquad x_i\ne0\quad (0\le i<n).
$$
Write $K=\mathbb E_\xi D(\mathcal L((r_i)_{i<n}\mid \xi)\Vert\pi^n)$.
Compare to drawing $\xi$ first with its actual law and then drawing
independent clocks with law $\pi$. The divergence of the whole path
from this reference law equals $K$. In particular it includes the
cost of any dependence of the clocks on the initial phase.

Write $J$ for the number of nonzero labels (jumps), $B=\mathbb E J$.
There is a jump at $n-1$. Write $h_1,\ldots,h_J$ for the lengths of
the zero runs **before** the successive jumps, including the initial
run. We claim
$$
           \mathbb E\sum_{j=1}^J\log(2+h_j)\ \ll_p\ B+K .           \tag{4}
$$
The absence of a boundary charge $O(\log(n+1))$ is important.

Here are the details of the changes to [GAPS][G], for which we use
the inputs of that argument, including finite irrationality type of
$\log 4/\log 3$. Use $D_i=1+\log(1/|x_i|)$ at $i<n$ and
$b_i=\log M-\log Q_i$ with reference mean $\bar b>0$.
The entropy charge (5) of GAPS applies verbatim from any entrance,
including date zero, since the reference future clocks are iid given
the past and $\xi$. In particular the irregular-run estimate (6)
applies starting at date zero. A gap is irregular if its sum of the
$b_i$ is below $\bar b h/2$.

* In GAPS §3 consider the same integral from $i+1$ to $i+c_0D_i$
  at a sufficiently deep jump $i$. Its end is **before** $n$.
  Indeed for $1\le u\le c_0D_i$ the expansion
  $$
   (Q_i\cdots Q_{i+u-1})x_{i+u}= M^u x_i+
      \sum_{l=i}^{i+u-1}M^{i+u-1-l}(Q_i\cdots Q_{l-1})a_l
  $$
  has $|M^u x_i|<1/2$ and the integer sum is nonzero modulo $Q_i$,
  since $0<|a_i|<Q_i$. Taking $u=n-i$ here is impossible.
  Geometric separation of the active centers and the bounded
  integral on a regular gap follow exactly as in that section.
  There is no active center on the initial gap. Thus that proof
  yields $\mathbb E\sum_{i:a_i\ne0}\log(1+D_i)\ll B+K$
  with no end term.

* The middle exits in GAPS §4 are at depths
  $\lambda\log R<D_i\le R^\alpha$, where $R$ is the depth at the
  scan entrance. The parameters obey
  $0<\alpha<\alpha'<\alpha''<\delta<1/4$.
  The exceptional test there is valid also for the initial phase
  since it uses only the specified entrance and the clock law.
  For each retained exit the integral through $i+R^\delta/2$
  again ends before $n$. Otherwise put
  $u=\max(n-i,\lceil R^{\alpha''}\rceil)\le R^\delta$. The expansion
  just displayed, now at $n-i$, shows that $M^u x_i$ is an integer
  nonzero modulo $Q_i$, hence not divisible by $3^2$. This uses
  $x_n=0$ and coprimality of $M$ and $Q_i$. It contradicts the
  exclusion of GAPS (9) for this $u$. The integration bound of
  GAPS §4 on the actual gaps therefore gives $O(B+K)$ with no
  end term.

* In GAPS §5 consider an exit after $t$ zero steps at depth
  $D_i\le\lambda\log R$. When there are at least
  $P=\lceil\log R\rceil$ steps left including this jump, use
  the same test and the same charge to the next $P$ steps.
  Otherwise declare the exit exceptional and observe through $n$.
  From the entrance the number of remaining steps is known,
  leaving at most $P$ possible $t$. For each,
  $t\log M-(\sum_{l<t}r_l)\log3=R-D_i$, indexing locally.
  Thus $t\gg R$, and at most $O(1+\log R)$ values of the sum
  are possible. Each has reference probability $O(R^{-1/2})$
  by the binomial atom bound. This gives the required power
  saving also for these late exits, uniformly from the entrance.

Run the scan of GAPS §6, now starting at date zero. Every zero run
has an exit, so the unfinished-run payment is absent. In the last
exceptional case of the third bullet the remaining steps cost
$O(\log R)$ as well, covered by the same exceptional test via GAPS
(5). All the other charges in §6 apply as stated there. This gives
(4), adding $O(B)$ for the base cost per jump.

## 2. Frequency entropy

Given the clocks, the labels determine $\xi$ by recursion back from
$x_n=0$. Each nonzero label takes only boundedly many possible values,
and the lengths of zero runs can be coded by prefix codes costing
$O(\log(2+h_j))$ bits each. The end is known since $n$ is given.
It follows from (4) that
$$
 H(\xi\mid (r_i)_{i<n})\ll B+K,\qquad H(\xi)\ll B+K .               \tag{5}
$$
Indeed $K$ dominates the mutual information. Also
$\prod_{j=1}^J(2+h_j)\ge 1+\sum_j(1+h_j)=n+1$, so
$\log(n+1)\ll B+K$.

## 3. Paying for the jumps

For a two-step parity word $w=(e_0,e_1)$ with $r=e_0+e_1$ set
$D(w)=3^{e_1}e_0+2e_1$. Then $x=3^{-r}(4T^2x-D(w))$.
Conditional on $r$, the two possible words at $r=1$ are equally
likely with $D(w)=1,2$. At $r=0,2$ there is no choice. Iterating
the Fourier identity gives
$$
 |\widehat\eta_p(\xi)|\le g(\xi)=\mathbb E_{\pi^n}W,\qquad
 W=\prod_{i<n}m(x_i,r_i),\qquad
 m(x,r)=
 \begin{cases}
       |\cos(\pi(3^{-1}x))|,&r=1,\\
       1,&r=0,2 ,
 \end{cases}
$$
where $3^{-1}x$ uses dyadic character division. The modulus makes
the representative immaterial.

For the arbitrary joint law of §1 put $L=\mathbb E[-\log W]$.
If $|x_i|\ge1/18$ and $r_i=1$, the mask is at most
$\cos(\pi/54)<1$ by the triangle inequality for distance to the
nearest integer. Given $\xi$ and past clocks, each such active
date either has conditional probability at least $\pi(1)/2$ of
$r_i=1$, or has a conditional divergence cost bounded below by
a positive constant. Thus the expected number of active dates is
$O_p(L+K)$. At any jump at least one of $|x_i|,|x_{i+1}|$ is
$\ge1/18$, since $M+Q_i\le13$ and the label is a nonzero integer.
As $x_n=0$, this bounds $B$ as well. Consequently (5) gives
$$
                 H(\xi)\le C(L+K),\qquad
                 \log n\le C(L+K).                               \tag{6}
$$

Finally take the law of $\xi$ proportional to $g(\xi)^d$ on the
indicated orders, with normalizing sum $Z$. If $Z=0$ there is
nothing to prove. Conditional on $\xi$, use density $W/g(\xi)$
relative to $\pi^n$. Directly from the definitions,
$$
         K+L=\mathbb E[-\log g(\xi)],\qquad
         \log Z=H(\xi)-d(K+L)\le (1-d/C)\log n .
$$
This proves (2) under (3).


## 4. Negative drift by the reversed lift

Now suppose $2p\log3>2\log2$. We prove (6) in this case too. The
argument of §3 then applies unchanged. Reverse the paths for the
arbitrary joint law of §1:
$$
           z_i=x_{n-i},\qquad
           4 z_{i+1}=3^{r_{n-1-i}}z_i+c_i,\qquad c_i=-a_{n-1-i}.
$$
Here $z_0=0$, all later $z_i$ are nonzero, the first label is
nonzero, and the mean log expansion
$\bar b=2p\log3-2\log2$ is positive. Let $K'$ be the sum of
the expected conditional divergences of the reversed clocks from
$\pi$ given **both reversed past strings**. Let $H'$ be the sum of
the conditional entropies of $c_i$ given those past strings and
the current reversed clock. We have the exact identity
$$
                         H(\xi)=K-K'+H'.                           \tag{7}
$$
Indeed $(\xi,(r_i))$ and the reversed path data (clocks and labels)
determine each other. Compute their joint entropy in each order,
subtracting the same clock cross entropy.

Only §§2, 3 and 7 of GAPS are needed for the reversed model.
We record why they apply with a variable numerator $3^{r_{n-1-i}}$
instead of fixed $M$, and fixed denominator four.

* With $b_i=r_{n-1-i}\log 3-\log 4$, disjoint irregular zero
  gaps (sum below $\bar b h/2$) have expected total length
  $O(B+K')$ by the same entropy payment and bounded independent
  reference increments as in GAPS (6). The reference law now uses
  the same conditional kernels for the reversed labels after each
  clock is drawn.
* In GAPS §3 the deep-jump expansion uses a product of the variable
  numerators bounded by $9^u$, all coprime to four. At any
  sufficiently deep jump the integer sum is nonzero modulo four
  since $0<|c_i|<4$. Thus the same short-interval depth bound
  (7) of GAPS holds. The rest of its integration proof uses only
  that bound, the positive mean expansion and the irregular-gap
  estimate. The end term is $O(\log(n+1))$ since
  $D_i=1+\log(1/|z_i|)\le1+i\log4$ at $i\ge1$ by the denominator.
  This gives, for any $\epsilon>0$,
  $$
      \mathbb E\sum_{i\ge1:c_i\ne0}\log(1+D_i)
               \le C_\epsilon B+\epsilon K'+C\log(n+1).
  $$
* The phase $z_i$ is determined by the reversed past. The proof
  of GAPS (11) applies: on zero steps $D_{i+1}=D_i-b_i$, and at
  jumps the loss for the bounded potential $1/(H+D_i)$ is
  $O(1/H)$. The increments are bounded, with conditional mean
  differing from $\bar b$ by at most a constant times the square
  root of the corresponding clock divergence. Using the same
  code with probability proportional to $(1+D_i)^{-2}$ on
  jumps therefore gives
  $$
                     H'\le C B+\tfrac14 K'+C\log(n+1).             \tag{8}
  $$

In this direction the logarithmic boundary cost can be absorbed.
For a regular gap of length $h$ beginning at date $i\ge1$,
$\bar b h/2\le i\log4$ by the denominator bound and the expansion
along the gap. Thus the ratio $(i+h)/i$ is bounded. Multiply these
ratios along the path from date one, including also each jump step
with ratio at most two. For an irregular gap use
$\log((i+h)/i)\le\log(1+h)\le C_\epsilon+\epsilon h$.
The first bullet now gives, for every $\epsilon>0$,
$$
                  \log(n+1)\le C_\epsilon B+\epsilon K'.
$$
Use this first with small $\epsilon$ in (8), giving
$H'\le C B+K'/2$. By (7),
$H(\xi)+K'/2\le K+C B$, hence $\log(n+1)\ll B+K$ as well.
The jump payment of §3 used no assumption on drift, so this proves
(6) and completes the claim.

[check_dyadic_fourier.py](check_dyadic_fourier.py) checks the finite
identity behind the mask estimate, the two endpoint conventions and
the frequency/label bijection. The asymptotic estimates use the
arguments above.

