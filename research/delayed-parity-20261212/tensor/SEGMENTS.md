# Exact simultaneous grades on several delayed blocks

**PROPOSED written theorem, conditional on the research inputs of
[PRESSURE](../renewal/PRESSURE.md).** The single-grade
formula in [PHASE](PHASE.md) has an extension to several
prescribed grades, which may lie on different sides of
one half. All blocks before a possible early contraction
pay the ordinary entropy cost. The contraction block pays
a partial cost and can supply **all** later blocks for
free on a suitable translation. In the upper estimate one
has to control the cost of a strict record spanning more
than one prescribed block.

## 1. Formula

Keep the notation of PHASE. In particular $T(x)=(3^b x+b)/2$
where $b=x\bmod2$, $\gamma=\log_2 3$, $\mu=1-\gamma/2$,
$\kappa=1-H_2$ and $L/n\to\ell>0$. Use a fixed number d
of consecutive blocks partitioning the n steps. Their
lengths $n_i$ obey $n_i/n\to w_i>0$. Prescribe exactly
$k_i$ odd departures in each, with $k_i/n_i\to p_i$,
$$
                      .4996\le p_i\le .5004 .
$$
Let M be the largest number of starts with these grades in
an interval of $2^L$ consecutive positive integers. We claim
$$
                    \log_2 M=L-nF+o(n),                           \tag{1}
$$
with F the **minimum** of the following list.

* Include $\sum_i w_i\kappa(p_i)$.
* For each block j put
  $$
    A(p)=1-\gamma p,\qquad a=.4995,\qquad
    B(p)=A(a)\frac{1-p}{1-a},\qquad
    X=\ell-\sum_{i<j} w_i A(p_i).
  $$
  Write $w=w_j$, $p=p_j$. If $0\le X\le wB(p)$, include
  $$
        \boxed{\displaystyle
             \sum_{i<j}w_i\kappa(p_i)+z\kappa(v) },               \tag{2}
  $$
  where
  $$
    z=\min\left\{\frac X\mu,\ X+\gamma wp,\
                     \frac{\gamma w(1-p)-X}{\gamma-1}\right\},
           \qquad v=\frac{z-X}{\gamma z}.
  $$
  Use $v=1/2$ if $X=0$.

Here X is the remaining logarithmic width in units of n.
The three bounds on z respectively stop at fair bias,
exhaust the scheduled odd steps and exhaust the scheduled
even steps. They give $0\le z\le w$, $a\le v\le1/2$,
$X=zA(v)$, $zv\le wp$ and $z(1-v)\le w(1-p)$. Indeed
the latter two bounds on z coincide at $X=wA(p)$
with value w. When the odd bound is active $X\le wA(p)$
and $v=wp/z\ge p$. When the even bound is active,
$v=1-w(1-p)/z\ge a$ by $X\le wB(p)$.
We have $B(p)>A(p)$ since $A(u)/(1-u)$ is decreasing.

If the ordinary total cost wins, possibly at a tie,
and $\ell>\sum_i w_i A(p_i)$, then the same asymptotic
holds for the count on **every** interval, uniformly.
In particular it holds at any fixed $\ell>\mu$ when
all biases are sufficiently close to half. This last claim
follows from (2) by continuity and the finiteness of
the list.
At the fair point each available contraction there has
$X>w\mu$, hence $v<1/2$ and strictly positive cost.

## 2. Attaining the list

The ordinary candidate follows by averaging over a
period of $2^n$ starts, using the parity bijection and
the product of binomial coefficients.

A strict block is one on which $\beta i-q_i$ attains
its first maximum at the end, with $\beta=.578$ and
$q_i$ the odd count from its beginning. Every nonempty
suffix then has odd density less than $\beta$. Thus
strict blocks concatenate. The lower input of
[PHASE §2](PHASE.md) supplies, at every positive terminal
prime to three, strict preimages themselves prime to
three with any grade fraction tending to $u\in[a,.5004]$.
Their log count per step tends to $H_2(u)-\gamma u$.
Consequently one can supply finitely many such blocks
in reverse order, multiplying the lower bounds. Forward
determinism ensures distinct starts.

For (2), take all earlier blocks and $zn+o(n)$ steps
of block j with $zvn+o(n)$ odd departures. Use zero
steps if $z=0$. The integer choices are possible
since the indicated odd and even counts are bounded
by the corresponding budgets in the limit. For instance
take each rounded count clipped at its budget. Fix any
one remaining parity word satisfying all remaining
grades. The parity bijection and the Chinese remainder
theorem allow a positive terminal for the supplied
part, prime to three, with exactly that future.
Its supplied starts have log count
$$
     \sum_{i<j} n_i(H_2(p_i)-\gamma p_i)
                      +nz(H_2(v)-\gamma v)+o(n)
        = L-n\left[\sum_{i<j}w_i\kappa(p_i)+z\kappa(v)\right]+o(n).
$$
Their total contraction exponent is $L+o(n)$, so
[PHASE (5)](PHASE.md) puts all of them inside
$2^{o(n)}$ intervals of the required width. This proves
the lower bound. For the all-translations claim use
strict supply on every block and the interior choice of
terminals in PHASE §2, possible since the contraction
exponent is now smaller than L by order n.

## 3. Mixed tangents on a strict prefix

Write $d_u=\log_2((1-u)/u)$ and
$$
     J_u(b)=H_2(u)+d_u(b-u)-\gamma b .
$$
Consider any strict prefix ending at a prescribed
positive y. In its intersections with the d blocks let
the lengths and odd counts be $l_i,h_i$. Use a fixed
tangent $u_i\in[a,.5004]$ in each block. Its log count
is at most
$$
                \sum_i l_i J_{u_i}(h_i/l_i)+o(n) .              \tag{3}
$$
Omit empty contributions. This claim needs more than
applying the strict estimate separately to each
intersection, since the intersections need not be strict.

Break the prefix into successive pieces, stopping each
piece the first time its own score $\beta i-q_i$ is
positive. This exhausts the prefix, since each nonempty
suffix of the original prefix has positive score. Each
piece is strict. Merge maximal runs of whole pieces
lying in the same prescribed block. Keep pieces crossing
a block boundary separately. There are at most $d-1$
crossing pieces and at most d merged runs. Fixing
their lengths and all their counts within blocks costs
only $O_d(\log n)$ bits. Encode in reverse order, so
the terminal is known. The merged runs are strict and
admit the estimate [PHASE (4)](PHASE.md).

A crossing piece of length r has grade
$h=\beta r+O(1)$, $h<\beta r$, with odd fraction at
least $\beta$ on every proper prefix. At a fixed
terminal its log count is at most
$$
                   (1-\gamma\beta)r H_2(\beta)+O(1).
$$
Indeed the possible starts lie in an interval of length
$O(2^{r-\gamma h})$ by PHASE (5). The first
$\lfloor r-\gamma h\rfloor$ parities, for large r
a proper prefix, determine the start up to bounded
multiplicity, so the binomial tail gives the bound.
This is the argument of [PRESSURE (5)](../renewal/PRESSURE.md).
On the other hand, the contribution of this crossing
piece to the sum in (3) is at least
$$
          r-\gamma h-r\log_2(1.001)
                 \ge r(1-\gamma\beta-\log_2(1.001)).
$$
This follows letter by letter since both symbol
probabilities are at most $.5005$. We have
$(1-\gamma\beta)\kappa(\beta)>\log_2(1.001)$, so
there is even a uniform linear saving on long crossing
pieces. This proves (3).

## 4. A bound on the remaining cost

Let $c=.000003$. We use
$$
 \begin{gathered}
     \kappa(p)\le c A(p)\quad(.4996\le p\le.5004),
                   \qquad \kappa(a)>cA(a),\\
 c<\frac{-\log_2(2a)}{\gamma-1}<\kappa(\beta).
 \end{gathered}                                                    \tag{4}
$$
The [rational checks](check_phase.py) verify these
and the crossing comparison in §3.

For any j with $X\ge0$ the list minimum satisfies
$$
                  F\le \sum_{i<j} w_i\kappa(p_i)+cX .             \tag{5}
$$
Indeed use the first later block, including j, where
the residual width lies between zero and the nominal
contraction cost $w_i A(p_i)$. All preceding blocks
cost at most c per unit of nominal contraction. If
no such block exists use the ordinary candidate.
Within the stopping block the first or second bound
on z can be used, so either the extra cost vanishes
or $v\in[p_i,1/2]$. In the latter case
$\kappa(v)/A(v)\le c$ by (4), which gives (5).

## 5. Upper bound

Apply the stopping rule of [PHASE §4](PHASE.md).
Let i be the first date with $i-\gamma q_i\ge L$,
or n if none. Let t be the first maximum of
$\beta j-q_j$ through i, including zero. Write
$h=q_t$, $m=L-t+\gamma h$. The strict prefix ends
at a state y in an interval of length $O(2^m)$,
with $m\ge-1$. The path from y has odd fraction
at least $\beta$ on all prefixes through $i-t$.
Fix these dates and grades, passing if necessary
to a subsequence on which all scaled lengths and
grades have limits. Polynomial factors are harmless.

If there is no threshold crossing and $m\ge n-t$,
cover the y interval by complete periods as in
PHASE. Use (3) on the prefix with $u_i=p_i$. On
the suffix use the product of binomial coefficients
bounded by the same tangents to $H_2$. By linearity
within each block the resulting log count is at most
$L-n\sum_i w_i\kappa(p_i)+o(n)$.

Otherwise the log count of possible y is at most
$m H_2(\beta)+O(1)$ by PHASE §4. Take the block j
containing the cut t, counting a boundary in either
adjacent block. On earlier blocks use $u_i=p_i$
in (3). In block j let b and e be the limiting
length and grade through t within this block, scaled
by n. Then
$$
      0\le e\le wp,\quad 0\le b-e\le w(1-p),\quad
        M_0=\lim m/n=X-b+\gamma e\ge0 .
$$
Also $X\ge0$, since no earlier complete block boundary
exceeded the width threshold by more than one.
Using $u\in[a,1/2]$ in block j, the log count bound
is L less
$$
  n\left[\sum_{i<j}w_i\kappa(p_i)+
      b\kappa(u)-d_u(e-ub)+M_0\kappa(\beta)\right]+o(n).
$$
Denote the last three terms inside the brackets by D.

If $0\le X\le wB(p)$, use $u=v$ from (2). At $v=1/2$
we have $D\ge0$. Otherwise one of the two grade budgets
is active.

* At the odd budget put $\lambda=\log_2(2(1-u))$,
  $\tau=d_u-\gamma\lambda$. Then
  $D=\lambda X-\tau e+M_0(\kappa(\beta)-\lambda)$.
* At the even budget put $\lambda=-\log_2(2u)/(\gamma-1)$,
  $\tau=\gamma\lambda-d_u$. Then
  $D=\lambda X-\tau(b-e)+M_0(\kappa(\beta)-\lambda)$.

In both cases $\tau\ge0$ and $0\le\lambda<\kappa(\beta)$.
For the first, $-\log_2(2u)\ge\log_2(2(1-u))$ and
$\gamma<2$ suffice. For the second use the same log
comparison and (4). Thus D is bounded below by substituting
the active budget and zero for $M_0$. This is exactly
$z\kappa(v)$, as seen by taking $b=z,e=zv$. Hence the
cost is at least the list minimum.

Finally if $X>wB(p)$ use the even-budget identity
at $u=a$. Its lower bound $\lambda X-\tau w(1-p)$
is affine with slope larger than c by (4). At
$X=wB(p)$ it equals $w(1-p)\kappa(a)/(1-a)>cX$.
Thus $D>cX$, sufficient by (5). This proves (1).
