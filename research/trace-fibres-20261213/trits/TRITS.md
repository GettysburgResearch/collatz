# An inverse gap process and a second reading of its ternary address

**PROPOSED written theorem.** Throughout, logs and entropies use
base two. Set $g=\log_2 3$. For a two-sided stationary ergodic
gap process $a_i\ge1$ of finite mean A, use the address
$$
 X_i=\sum_{k\ge1}3^{k-1}2^{-a_i-\cdots-a_{i+k-1}}\in\mathbb Z_3^\times,
 \qquad 3 X_{i+1}=2^{a_i}X_i-1.
$$
The forward odd Collatz equation is read here from its arrival
toward successively earlier departures. A gap word specifies
the same number of low trits of its address. It need not be
determined by those trits. Write $h_a$ for the entropy rate
per gap, and $[z]_n$ for the least residue modulo $3^n$.

* If $h_a>0$, then almost surely the ordinary low-to-high trits
  of $P(X_0)$ are normal for every nonconstant integral polynomial
  P. Their joint empirical word frequencies with the corresponding
  gaps are those of **independent** uniform trits and the input law.
* Suppose a second gap law is stationary ergodic of finite mean
  $D\ne A$ and entropy rate $h_b$. For simultaneous genericity
  with address relation $Y_0=P(X_0)$, the packing dimension of the
  possible $X_0$ is at most
  $$
                    \frac{(h_a+h_b-g)_+}{g}.                       \tag{1}
  $$
  Require convergence of all finite word frequencies to the
  respective laws and convergence of both sample means. The same
  bound holds with the second observation a prescribed stationary
  ergodic **ordinary trit** law, with no unequal-mean condition.
  The finite estimate in §3 counts pairs of words, including
  possible multiple representations.
* [SPEED](SPEED.md) treats a second inverse path chosen after
  seeing the entire address, with no genericity assumption on
  that path. In particular, for $h_a>0$ and $A\le g$, almost surely
  the original gaps already have the fastest possible asymptotic
  clock at $X_0$. The bound there is uniform over all competing
  prefixes at each length.

The proof uses the trit entropy theorem in
[PR 231, ERGODIC](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/ERGODIC.md).
We adapt the two-sample slope method of
[PR 233, INTERSECTION](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/INTERSECTION.md).
Here a conditional law of future words can be nonatomic even
when its ternary address is fixed. The proof handles this case
before attempting to recover a slope.

## 1. A stationary identity with two readings

Use either of two conventions for the second tape b. For
inverse gaps take $m_i=b_i,d_i=1$. For ordinary trits take
$m_i=0,d_i=b_i\in\{0,1,2\}$. In both cases
$$
           3Y_{i+1}=2^{m_i}Y_i-d_i.
$$
These equations determine the trit states from their respective
one-sided future tapes. Consider any stationary ergodic system
with both tapes, finite mean symbols, and
$$
 \begin{aligned}
 Y_i&=U_iX_i+V_i,& U_i&\in\mathbb Z_3^\times, &V_i&\in\mathbb Z_3,\\
 U_{i+1}&=2^{m_i-a_i}U_i,&
 3V_{i+1}&=2^{m_i}V_i+U_{i+1}-d_i .
 \end{aligned}
$$
Write $W_i=(a_i,b_i)$, $h=h(W)$ and
$$
  \mathcal F_i=\sigma(W_{<i},U_i,V_i),\qquad
  r=H(W_0\mid\mathcal F_0).
$$
All one-symbol entropies are finite by comparison with a geometric
law. We claim
$$
    r\le h_a+(h_b-g)_+, \quad r\le h_b+(h_a-g)_+,                 \tag{2}
$$
$$
    r=(h-g)_+ \quad\text{if }\mathbb E(m_0-a_0)\ne0.               \tag{3}
$$

The coefficient updates are invertible given the symbols. Thus
$\mathcal F_{i+1}=\mathcal F_i\vee\sigma(W_i)$ and
$H(W^n\mid\mathcal F_0)=nr$, with superscript n denoting dates
$[0,n)$. Given $\mathcal F_0,a^n$ one knows $[Y_0]_n$.
By ERGODIC the latter has entropy $n\min(h_b,g)+o(n)$,
also immediate for the ordinary trit reading. Since $b^n$
determines this residue,
$$
 nr\le H(a^n)+ H(b^n\mid[Y_0]_n)
             =n h_a+n(h_b-g)_++o(n).
$$
Invert the affine relation for the other bound in (2).

## 2. Proof of (3)

**Slope entropy.** Put $J=m_0-a_0$. On the ternary units form
the expected signed occupation measure of the steps from $U_0$
to $U_1=2^J U_0$. For $J>0$ use the sum of point masses at
$2^j U_0$ for $0\le j<J$. For $J<0$ subtract those at
$J\le j<0$. This is a finite signed measure. Its mass is
$\mathbb E J\ne0$, and it is invariant by multiplication by 2
by stationarity and telescoping. On the units modulo $3^n$ that
permutation is transitive, since
$v_3(4^{3^k}-1)=k+1$ by the binomial formula. The measure is
therefore its mass times Haar probability. If the law of $U_0$
charged a Haar-null Borel set, saturating it by all integer
powers of 2 gives an invariant event of positive probability,
hence probability one by ergodicity. This would put the whole
signed measure on that null set. Consequently
$$
                 H([U_0]_n)=ng-o(n).
$$
For example restrict its density to where it is bounded by a
large constant, use the resulting cell mass bound, then let
the retained mass tend to one.

**Information about the slope in one word.** We have
$H(W^n\mid[U_0]_n)\ge nh$. Indeed, given this initial residue
and all previous n-blocks one knows the residue at each n-block
start. Thus the entropy of k consecutive n-blocks is at most
$ng+k H(W^n\mid[U_0]_n)$. Divide by k and let k grow. Moreover
$$
   H(W^n\mid[U_0]_n,[V_0]_n)\le nr+o(n).
$$
In the chain rule at date i these initial residues and preceding
symbols specify the coefficients to precision $n-i$. For
$l\le i\le n-l$ bound the term by
$H(W_0\mid W_{[-l,0)},[U_0]_l,[V_0]_l)$, then take n and l
to infinity in that order. The finite one-symbol entropy
justifies convergence by truncation. This proves $h\le g+r$.

**When the address has conditional atoms.** Given $\mathcal F_0$
let $\kappa$ be the conditional law of $X_0$. The event
$\kappa(\{X_0\})>0$ is invariant up to null sets. Indeed refining
by the countable partition $W_0$ preserves the event at the
sampled point. A countable mixture has as atoms the union of
atoms of its positive-weight terms, and each term gives zero mass
to the countable set of mixture atoms where that term has no atom.
Then use the injective state update on each specified branch.
Thus if the event has positive probability, the conditional
law is almost surely purely atomic. In that case
$$
           H([X_0]_n\mid\mathcal F_0)=o(n),
           \qquad H([Y_0]_n\mid\mathcal F_0)=o(n).
$$
For each atomic probability approximate it by finitely many atoms
of arbitrarily high total mass, and use dominated convergence
after dividing the entropy by n. The second assertion follows by
the affine relation. If either marginal tape entropy is at least
g, the corresponding residue has entropy $ng+o(n)$ by ERGODIC
or the ordinary reading. Since the residue is a function of
$W^n$, subtracting its information about $\mathcal F_0$ gives
$r\le h-g$. Otherwise condition on both residues and bound
the remaining entropy by
$$
         H(a^n\mid[X_0]_n)+H(b^n\mid[Y_0]_n)=o(n).
$$
This gives $r=0$. In both cases (3) follows from $h\le g+r$.

**Recovering the slope.** In the remaining case draw conditionally
independent copies $W,W'$ of the future given $\mathcal F_0$.
With probability one $j=v_3(X_0-X'_0)$ is finite. We have
$$
                       Y_0-Y'_0=U_0(X_0-X'_0).
$$
From both words through n we know all four initial residues
modulo $3^n$. If the X residues differ they determine j and
the slope through $n-j$ trits by cancellation. Thus
$$
 H([U_0]_n\mid W^n,(W')^n)\le g\,\mathbb E\min(j,n)=o(n).
$$
The one-word bound gives $I(W^n;[U_0]_n)=o(n)$. The chain rule now
gives
$$
 \begin{aligned}
 H((W')^n)&\ge H((W')^n\mid W^n)\\
 &=H([U_0]_n\mid W^n)+H((W')^n\mid W^n,[U_0]_n)
        -H([U_0]_n\mid W^n,(W')^n)\\
 &\ge ng+nr-o(n).
 \end{aligned}
$$
For the middle term reveal $\mathcal F_0$ and use conditional
independence. This proves (3).

For a stationary law the number r is the average of the r's of
its ergodic components. Indeed the invariant field is measurable
modulo null sets from $\mathcal F_0$ by backward averages of
cylinder tests, since all past coefficients can be reconstructed
and the trit states are functions of the symbol tapes. We apply
(2) and (3) component by component.

## 3. Finite observations and generic intersections

Fix $s\ge0$, the ternary valuation of $P'(X_0)$. For $n>s$
consider pairs of an n-gap word and an $(n+s)$-symbol word
in the second reading, each of total at most $Cn$, with
$$
            [Y_0]_{n+s}=[P(X_0)]_{n+s},\quad v_3(P'(X_0))=s .
                                                                    \tag{4}
$$
Extend the words arbitrarily by legal alphabet symbols to define
the addresses. The conditions are independent of the extensions
by Taylor expansion. Discard the first s symbols of the second
reading for alignment, so now $W_t=(a_t,b_{t+s})$. Initial
discarded symbols cost $O_s(\log n)$ entropy.

Here are the finite coefficients for dates $s<t<n$. Put
$x_t=[X_0]_t$, $K_t=\sum_{i<t}a_i$ and $L_{t+s}=\sum_{i<t+s}m_i$,
with sums starting at zero. Let $F_t$ be the composition of the
first t inverse updates of X and $G_{t+s}$ the first $t+s$
updates of Y. Put
$$
 \begin{aligned}
       U_t&=2^{L_{t+s}-K_t}3^{-s}P'(x_t),\\
       V_t&=G_{t+s}(P(x_t))-U_t F_t(x_t).
 \end{aligned}                                                     \tag{5}
$$
The first is a unit and the second is integral at three by
the two prefix tests. Both are functions of the preceding
symbols, including the discarded s. Taylor's formula and (4)
give
$$
      Y_{t+s}=U_t X_t+V_t\pmod {3^{\min(t-s,n-t)}}.
$$
Indeed the quadratic error is divisible by $3^{2t}$ before
division by $3^{t+s}$. The slope update holds modulo $3^{t-s}$
since $x_{t+1}=x_t\bmod3^t$. The intercept update follows to
growing precision in the bulk by substitution into the two
state updates.

Under an arbitrary probability on such pairs sample a uniform
date and take a subsequential limit of fixed windows of the
aligned symbols and coefficients. It is stationary with the
relations in §1. One may pad by constant symbols and arbitrary
coefficients at missing dates. Tightness follows from the total
bounds, compact coefficient spaces and a summable choice of
tail tolerances over dates. If $H_n$ denotes entropy of the
original pair, then along this subsequence
$$
                         \limsup H_n/n\le r.                      \tag{6}
$$
Indeed the chain rule at an interior date can condition on the
last l pairs and the two coefficient residues modulo $3^l$,
by (5). This can only increase entropy compared to the whole
preceding record. Average and forget the date by concavity,
pass to the limit and let l increase. Boundary dates have cost
$O_{l,s}(\log n)$ in total. At fixed l convergence of entropies
holds even for the countable alphabets. For a symbol with mean
bounded by C, its tail above M of probability p contributes at
most $\varepsilon C+p\log\sum_{j\ge1}2^{-\varepsilon j}$
to conditional entropy lost by lumping the tail, by comparison
with these geometric weights. Use $p\le C/M$, then send
$\varepsilon$ to zero.

When both target laws in (1) are fixed, for every
$\epsilon>0$ there are finitely many cylinder frequency tests
and a positive tolerance such that the number of passing pairs
as in (4), at each sufficiently large n, is at most
$$
                2^{n((h_a+h_b-g)_++\epsilon)} .                  \tag{7}
$$
Otherwise use uniform laws on violating families, increasing
the tests along an exhaustion with vanishing tolerances.
Any limit in (6) has the prescribed ergodic marginal laws.
Almost every component has those same marginals, by extremality.
On each, (3) and subadditivity give the claimed exponent, a
contradiction. Each pair covers at most one depth-n cylinder
of $X_0$. On the set passing from any fixed n onward the upper
box dimension is bounded accordingly. Take a countable union
over starting dates, s and integer C, add the finitely many
roots of $P'$, and send $\epsilon$ down to zero. This proves (1).

## 4. Almost-sure normality

With the second reading ordinary digits, we can dispense with
the output tests. For any fixed discrepancy of a specified
sign in any joint cylinder frequency from the product of
the input law and iid uniform trits, there are finitely many
input tests and some $\epsilon>0$ such that the number of
passing discrepant inputs in (4) is at most
$2^{n(h_a-\epsilon)}$ for all large n. Otherwise a limit in
(6) would have $r\ge h_a$, input marginal the given law and
the signed discrepancy. On each component (2) gives $r\le h_a$.
Equality on almost all components forces $h=h_a+g$ by (3)
and $h_a>0$. Thus the entropy of every length-k output block
conditional on the corresponding input block is exactly kg.
Indeed those conditional entropies are subadditive, bounded
by kg and have rate g. The joint law must be the product,
contradicting the discrepancy.

The input tests and a fixed total bound $C>A$ eventually
hold almost surely by ergodicity. The negative logarithm of
the conditional probability of the observed n-gap prefix given
the infinite past is $nh_a+o(n)$ almost surely. The chain rule
writes it as a sum of translates of the integrable one-letter
information. Thus the chance of belonging to one of the
discrepant families while that conditional mass is at most
$2^{-n(h_a-\epsilon/2)}$ is summable, by conditioning on the
past. Apply Borel–Cantelli to a countable list of tests and
discrepancies. The address has no atoms. For instance the
atom argument of §2 with just the gap past would otherwise
give $H([X_0]_n\mid a_{<0})=o(n)$, whereas ERGODIC gives
$n\min(h_a,g)+o(n)$, unchanged by conditioning on the past
since $I(a^n;a_{<0})=o(n)$. Thus the excluded derivative roots
are null. Undoing the fixed shift s in the joint empirical law
preserves the product law. Taking the countable intersection
over polynomials completes the assertion.

Normality refers to almost every address produced by the
stationary gap law. An ordinary positive root has a finite
ternary expansion. The statement does not assert that it
obeys this almost-sure conclusion.
