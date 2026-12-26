# A polynomial bound on the fibers of ordinary Collatz displacement

**PROPOSED.** For a positive integer $u$, write $T(u)=(3^e u+e)/2$ with $e=u\bmod2$. For every fixed nonzero integer $c$,
$$
       \sup_{h\in\mathbb Z}
          \#\{u\ge1:T^p(u)-cu=h\}
                   \le (p+1)^{O_c(1)}\qquad (p\ge1).            \tag{1}
$$
The case $c=1$ measures how much information the ordinary displacement retains. Even with no bound on the input size, specifying the displacement leaves $O(\log(p+1))$ bits of ambiguity. The proof also gives a polynomial-time inversion algorithm, and a nonadaptive reduction to ordinary parity for $c=1$. For $c<0$ we get a uniform elementary $O(p^3)$ bound. For $c>0$ the polynomial form uses a standard lower bound on linear forms in logarithms. The explicit finite estimates in §1 are elementary.

The applications below bound the memory of repeated parity words and **periodic differences** of dense feedback signals. They allow history-dependent encodings and simultaneous reads. They do not bound general nonperiodic memory. This is a finite-trajectory result, with no assumption that every orbit reaches 1.

## 1. Fiber proof

Fix $p,h,c$ and the number $q$ of odd departures. Set $M=3^q2^{-p}$ and
$$
        \beta=\frac{h}{c-M}=\frac{2^ph}{2^p c-3^q}.
$$
The denominator on the right is odd and nonzero. Temporarily extend $T$ to rationals of odd denominator, using the parity of the numerator in reduced form. For every input $u$ in this fiber put $v=u+\beta$. Then the first $p$ parities for $v$ and $u$ coincide, since $\beta$ is divisible by $2^p$ in this ring. Thus
$$
         T^p(v)=T^p(u)+M\beta=cu+h+M\beta=cv.                  \tag{2}
$$
For fixed $i$ and prefix odd count $q_i$, the values
$$
        v_i=T^i(v)=T^i(u)+3^{q_i}2^{-i}\beta
$$
differ by integers. They are distinct for distinct $u$, because equality at a common phase would imply equality at phase $p$ and $c\ne0$. This is the spacing used throughout. The rational points are a counting tool, with no assertion of ordinary cycles.

**Negative $c$.** For $q=0$ at most one input has the specified displacement. Otherwise the positive intercept in $T^p(v)=Mv+\text{intercept}$ forces $v<0$, so $cv>0$. There is a first crossing, with $-1/3<v_i<0$ just before it. Indeed an even step cannot cross, and reaching zero exactly would prevent the required positive endpoint. For each $0\le i<p$, $0\le q_i\le i$, spacing allows at most one such point. Thus each $q$ costs at most $p(p+1)/2$.

**Positive $c$.** Rescale $z_i=c^{-i/p}v_i$ over the reals so that $z_p=z_0$. Let
$$
 S_i=q_i\log_2 3-i-\frac ip\log_2 c,\quad
 \eta=S_p=\log_2(M/c),\qquad
 z_{i+1}=2^{S_{i+1}-S_i}z_i+\frac{e_i}{2c^{(i+1)/p}} .
$$
We can repeat this **real affine recurrence** cyclically. The parity symbols after the first period are prescribed coefficients in that recurrence. We do not require the original rational map to repeat those symbols. Extend $S_{i+p}=S_i+\eta$. Choose $i$ minimizing $S_i$ on $0\le i<p$.

* If $\eta>0$, every partial multiplier from $i$ through the next period is at least one. Solve the return recurrence for $z_i$ by dividing by the full multiplier. The sum of the scaled intercepts is at most $p/2$, since every term was divided by a partial multiplier at least one. Thus $z_i\le0$ and $|z_i|\le p/(2(1-2^{-\eta}))$.
* If $\eta<0$, every suffix multiplier of the period ending at $i$ is at most one. The return intercept is at most $p/2$, giving $0\le z_i\le p/(2(1-2^\eta))$.

Here $c\ge1$, so the individual rescaled intercepts are at most $1/2$. Returning to $v_i$ costs at most a factor $c$. Spacing in an interval of the prescribed sign gives the explicit bound at fixed $q$
$$
       \frac{p(p+1)}2
       \left(1+\left\lfloor\frac{cp}{2(1-2^{-|\eta|})}\right\rfloor\right).
                                                                    \tag{3}
$$
For fixed $c>0$, the nonzero linear form $q\ln3-p\ln2-\ln c$ has magnitude at least $(p+1)^{-O_c(1)}$ up to a positive fixed factor, by [Matveev, 2000](https://doi.org/10.1070/IM2000v064n06ABEH000314). One can use the prime factors of $6c$ as the fixed bases, with coefficients of size $O_c(p+1)$. Nonvanishing follows from the odd denominator argument above. Since $1-2^{-|\eta|}$ is bounded below by a constant times $\min(1,|\eta|)$, summing over $q$ proves (1). For a fixed separation from resonance one can use (3) directly.

The small-phase argument is related to [PR 248, reusable gates](https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/last/memory/REUSE.md). The reduction here begins with an arbitrary ordinary displacement fiber. No instruction family, common code or large precision assumption enters (1).

## 2. Listing the whole fiber

The proof actually gives polynomial-time inversion for unary $p$ and binary $h$, for each fixed $c\ne0$. For each $q,i,q_i$ above, the fractional part of $v_i$ is known from $3^{q_i}2^{-i}\beta$. Enumerate all points of that fractional class in the small interval from §1. Use $\{0\}$ as well for the all-even case. In (3) the bound can be computed exactly using $2^{-|\eta|}=\min(M/c,c/M)$. For each trial $w$, compute
$$
              v=T^{p-i}(w)/c,\qquad u=v-\beta .
$$
Keep only positive integer $u$ satisfying the original equation, and remove duplicates. Each valid solution occurs. Rational iteration needs only $O_c(p+1)$ bits for the denominators and the small-phase numerators through this step, since an odd denominator is preserved before the division by $c$ and magnitude grows by at most $(3/2)^p$ times the initial magnitude plus one. The final subtraction and verification use $O_c(p+\log(2+|h|))$ bits.

For **ordinary displacement** ($c=1$) the list uses just a nonadaptive polynomial batch of the original binary-length parity decisions with logspace pre- and postprocessing.

* For each candidate $w$ collect all $p$ departure bits of the rational trajectory from $w$. Require $T^p(w)=w$ and odd count $q$ over these $p$ steps. Put $v=T^{p-i}(w)$. Rotation gives $T^p(v)=v$ and the same odd count. If $u=v-\beta$ is a positive integer then the lift identity gives $T^p(u)=v-M\beta=u+h$. Thus **no trajectory from the newly computed candidate** is needed for verification.
* All parity queries from $w$ are fixed before observing any answers. To query date $t$, only $w\bmod 2^{t+1}$ matters. For $t=0$ compute parity directly. For $t\ge1$ use [Stérin's six-step padding as given in PR 254, FOLD §3](https://github.com/GettysburgResearch/collatz/blob/b560e7e8f58e3c9765350f2f5e74a0ad222c03a3/research/ordinary-rule110-20261222/FOLD.md). Write $U=2^t$. Choose a representative of $w\bmod 2U$ in $[9U/2,9U)$ prime to three, possible since it contains at least two consecutive representatives. Write it as $9a+r$. For $r=1,2,4,5,7,8$ take $s=4,8,24,34,49,48$ respectively. Then $64a+s$ has length $t+6$ and $T^6(64a+s)=9a+r$ with two odd departures. This gives the requested bit at the literal binary-length deadline.
* All candidate fractions, lifts, state recoveries from known parity words, integrality comparisons and indexing use deterministic logarithmic space. For the state recoveries use the affine sum in (1) of [PhraseJumps](PhraseJumps.md), with the rational denominator cleared. Odd inverses modulo $2^l$ follow from $\sum_{j<l}(1-d)^j$ for odd $d$. These are uniform iterated products, sums and divisions as in that note. Deduplicate by comparing each survivor with earlier candidates by rescanning. The advice-free conclusion here concerns a **batch** of parity queries.


## 3. Local repetitions and information loss

Let a family of launches lie in an interval of diameter at most $2^H$, $H\ge0$. A record at date $K$ consists of the actual integer and the odd count from the launch. Suppose each launch has two dates $0\le a<b\le K$ with equal length-$d$ departure factors starting there. The dates can vary by launch and the factors may overlap. Write $\gamma=\log_2(3/2)$.

**Claim.** If $d>H+\gamma K+2$, only $(K+1)^{O(1)}$ records are possible at $K$, and likewise at any fixed later date. More generally, if the differences
$$
                 T^b X-T^a X\bmod 2^d
$$
are each allowed a list of at most $J$ residues depending on $a,b$ and the two prefix counts, the bound is
$$
                J(K+1)^{O(1)}(1+2^{H+\gamma K+2-d}).           \tag{4}
$$

Indeed equal factors imply residue zero by the parity-cylinder bijection. Group by the dates and the two prefix counts. Within the group, at each of the two dates $t$ the values have diameter at most $(3/2)^t(2^H+1)$, since the slope is fixed and the ordinary nonnegative intercept is at most $(3/2)^t-1$. The latter follows by iterating the larger of the two affine rules on zero with the prescribed branch choices. Hence the actual integer differences have diameter at most $2^{H+\gamma K+2}$. Count the choices in each residue and apply (1) with $u=T^a X,\ p=b-a,\ c=1$. The possible $u$ determine all later records together with the count at $a$. This proves (4).

The same reasoning applies to a family of launch residues modulo $2^R$ admitting representatives of diameter at most $2^H$, provided $R\ge K+d$. Choose the representatives together in a positive interval by a common multiple of $2^R$. At date $K$ count the odd count and the state **modulo $2^{R-K}$**. The lift identity makes both independent of the representatives.

For example, a family retaining $w$ independently readable bits at date $K$ via further common steps must have at least $2^w$ distinct records there if the readout uses only those records. Thus $w=O(\log(K+1))$ under the single-repeat hypothesis. One sufficient condition is that each individual word has at most $K$ distinct factors of length $d$ among the starts $0,\ldots,K$. This argument needs just **one scale** and makes no prediction about the rest of the factor profile.

## 4. Dense periodic feedback with a moving background

Consider blocks of $p$ ordinary steps. For a launch label $s$, denote the values at block boundaries by $y_j(s)$. Through $L\ge2$ complete blocks suppose that
$$
        2^p y_{j+1}(s)=3^q y_j(s)+A_j+D_s ,
           \qquad j=0,\ldots,L-1.                               \tag{5}
$$
Here $q$ is the true number of odd departures in each block. The reference $A_j$ may change arbitrarily with the block index. The same difference $D_s$ recurs at each block for a fixed label. There is no limitation on how many bits of the label can affect a departure. The words themselves need not repeat. Require launch diameter at most $2^H$. Then
$$
                   p(L-1)> H+\gamma p+2                       \tag{6}
$$
implies only $(p+1)^{O(1)}$ distinct **launches**.

To see this, put $h_j(s)=y_{j+1}(s)-y_j(s)$. Subtracting two consecutive equations (5), then comparing any two labels, gives
$$
 2^p(h_{j+1}(s)-h_{j+1}(s'))=3^q(h_j(s)-h_j(s')) .
$$
Thus all initial displacements agree modulo $2^{p(L-1)}$. Their ordinary diameter is bounded as in §3 with $a=0,b=p$. By (6) all are equal. Apply (1) directly to the launches. The residue version with precision $pL$ works as in §3. A common high lift changes the $y_j$ by label-independent amounts, preserving (5).

In particular one may group a period of smaller slots into the displayed blocks. If the slot counts follow a common periodic schedule and each slot intercept differs from a moving reference by a label-dependent, periodic amount, the block count is constant. Each slot's intercept contribution is multiplied by fixed powers of two and three depending on its position in the period. Summing gives (5). This covers additive superposition of arbitrarily many periodic masks with a **common** period, on the interval where those masks are in effect. Block counts may also depend on the label if they are constant along each such trajectory and (5) holds separately on the at most $p+1$ resulting classes.

**Boundary.** A family with very spread-out launches may violate (6). A nonperiodic mask, or a joint interaction that changes the difference from the common reference at each repetition, need not satisfy (5). The result does not exclude computation from earlier observations or raw bits through a separate channel.

## 5. Exact finite multiplicity check

At fixed $p,q$, a parity word has intercept numerator $C$ with $2^p T^p u=3^q u+C$ on its input residue. Hence the multiplicity at fixed $h$ equals the number of compatible words for which
$$
       C\equiv 2^p h\pmod {|3^q-2^p c|},
       \qquad u=\frac{2^ph-C}{3^q-2^pc}>0 .
$$
An integral solution automatically belongs to the desired input residue by the parity-cylinder bijection. The modulus is odd. Choose $h$ of sufficiently large magnitude with the sign of $3^q-2^pc$ in any allowed residue class. Thus the largest bucket size of $C$ modulo this modulus is **exactly** the largest fiber size for that fixed count over all integer displacements. Run **python3 -B check_displacement.py** for the enumeration, a maximizing witness in each case, and a test of the record bound's arithmetic.
