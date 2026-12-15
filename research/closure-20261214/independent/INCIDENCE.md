# Sparse affine intersections of one ordinary orbit with another

**Proposed conditional theorem.** Write $x_i=T^i x$, $y_t=T^t y$ for positive ordinary shortcut trajectories, where $T(n)=(3^e n+e)/2$ and $e=n\bmod2$. Assume $x_i\to\infty$ and $y_t\to\infty$. Suppose the parity sequence $\xi_i=x_i\bmod2$ has limiting frequencies of every finite word, given by a nonatomic stationary ergodic binary process $P$ on the two-sided shift. Write $p=P(\xi_0=1)$ and assume

$$
          p>\log_3 2,\qquad
          P(\xi_0=1\mid\xi_{-1},\xi_{-2},\ldots)\ge1/2
                              \quad\text{almost surely}.          \tag{1}
$$

A Bernoulli process with bias strictly between $\log_3 2$ and 1 is an example of a process satisfying the assumptions. Existence of a positive orbit generic for such a process is open. No frequency or growth-rate hypothesis is made on the second escaping trajectory.

For **any** $a>0,b$ rational, consider the ordinary hit times

$$
         H=\{t\ge0:\ y_t=a x_i+b\text{ for some }i\ge0\}.
$$

* If the two trajectories are disjoint, $H$ has density zero. The time $i$ is unrestricted, with no order required among the witnesses.
* If they meet, $H$ has a density given by the frequency of at most one finite parity word. More precisely put $k=-v_2(a)$. For $k\ge0$, look for a length-$k$ shortcut branch whose affine formula is $u\mapsto au+b$. For $k<0$, look for a length-$|k|$ branch whose **inverse** affine formula is this map. If a word $w$ is found the answer is $P([w])$, otherwise it is zero. The empty word has the identity formula.

The proof also gives a version at $p=\log_3 2$ under a timing assumption in §5. Unlike [RATIONAL](RATIONAL.md), it concerns a positive proportion of observations, with arbitrarily long gaps permitted. The restriction on conditional probabilities matters. For example a word of triples $110,101$ with independent choices can have mean $2/3$, while the second orbit in that note gives a disjoint affine match every three steps. This is a conditional illustration because a positive ordinary launch for the triples has not been established.

## 1. A fixed output gap forces the same input gap

We have
$$
                      \log x_i=ci+o(i),\qquad c=p\log3-\log2>0.
$$
Indeed the extra logarithm at each odd departure tends to zero.

For the escaping second orbit the matching indices are distinct, and satisfy $i\le C(t+1)$ for some constant $C$, by the exponential growth of $x_i$ and $y_t+1\le(3/2)^t(y+1)$.

Suppose $t,t+h$ are both hits, with $h>0$ fixed, and the matched indices are $i,i'$. The ratio of the two values of $y$ stays between fixed positive constants. Thus $i'=i+o(i)$ as $t\to\infty$. Compare the two affine formulas for $y_{t+h}$ in terms of $x_i$, one via $h$ steps on $y$, the other via $i'-i$ steps on $x$, using inverse branches if needed. All numerators and denominators of the coefficients are bounded in absolute value by $\exp(O_{a,b}(1+h+|i'-i|))$, by composing the elementary rational maps. Unless the formulas agree identically, their equality forces $x_i$ at most this large after increasing the implied constant. This contradicts exponential growth. Comparing the powers of two in the slopes gives

$$
                            i'-i=h.                                 \tag{2}
$$

Thus for any fixed gap, all sufficiently late occurrences respect both the affine identity and (2).

If the trajectories meet, $y_t=x_{t+r}$ for a fixed integer $r$ and all large $t$. The same argument applied to $x_{t+r}=a x_i+b$ shows $t+r-i=k$ at every sufficiently late hit, with exactly the branch identity in the statement. A forward affine branch of fixed length determines its whole parity word. Indeed reduction of the cleared formula modulo two forces the first parity and one can then remove this step and repeat. This proves the second assertion under the timing-free hypotheses.

## 2. From many hits to a stationary process of formulas

Assume $H$ has positive upper density and $y_t$ escapes. Shift each hit time by $n=v_2(a)$ and compose with the actual next $n$ branches, or invert $-n$ preceding branches when $n<0$. Discard any initial times for which this is impossible. Of the finitely many new formulas one still has positive upper density of hits, say
$$
                           y_t=A x_i+B,\qquad v_2(A)=0.
$$
Here and below we use the shifted time $t$. The intercept $B$ is 2-adically integral. All the reasoning of §1 applies anew. Fix this formula as an anchor and mark its hit times.

A label $L=(u,v)$ represents an affine formula $z\mapsto uz+v$ with rational coefficients, positive slope of 2-adic valuation zero, and intercept of odd denominator. If the input parity is $e$, the output parity $f$ and the next label are determined by
$$
        f=(e+v)\bmod 2,\qquad
        u'=3^{f-e}u,\qquad v'=(3^f v+f-u'e)/2.                    \tag{3}
$$
The new label again has these properties. This identity follows by applying the two shortcut steps to the relation. Between any two late marks at fixed gap $h$, (2) and the affine identity ensure that iterating (3) through the actual $h$ input bits from the first mark returns exactly to the anchor.

Here are details of a stationary limiting construction, since repeated finite observations need not lie at bounded gaps.

1. At every marked position record the full parity tape of $x$ translated to center it at the matched index $i$, filling missing negative positions by zero. Leave each other position blank, also padding negative output times by blanks. Take empirical shift averages up to $N$ on this compact space of marked sequences, and a weak limit along which the mark density stays positive. The limit is stationary.
2. The measure on recorded tapes at a marked origin is bounded above by $C' P$, without normalizing this restriction. Indeed on any cylinder the count is at most its count on $x$ through index $C(N+1)$, by injectivity and the linear bound on matched indices. This passes to the limit and gives domination on all Borel sets.
3. Almost surely, for every two marks at distance $h>0$ the recorded tapes agree after translation by $h$, and the intervening $h$ input bits return the label to the anchor. For any fixed positions and finite tape comparison, this follows from §1 except at finitely many observations. Take all such comparisons. Condition now on having a nonempty set of marks. This event has positive probability and is shift invariant. Almost surely there are marks arbitrarily far in both directions, since stationarity excludes a first or last mark.
4. The overlapping tapes give a single well-defined input process $E$ aligned to output time. Its stationary law is absolutely continuous with respect to $P$, by step 2 and a countable union over the possible positions of a mark. Ergodicity of $P$ gives exactly $P$. Starting with the most recent mark fixes the current label by (3). The returns in step 3 ensure consistency. Thus we have a stationary joint process $(E_j,L_j)_{j\in\mathbb Z}$ with a **countable** label space, relation (3), and positive probability of the anchor at the origin.

## 3. Why the label cannot predict an extra bit

We claim that
$$
               P(E_0=1\mid E_{<0},L_0)=P(E_0=1\mid E_{<0})         \tag{4}
$$
in the joint law, using $P$ also for its input marginal. This requires proof because selection of the hits was allowed to use the entire future.

In bits, the mutual information $I(L_0;E_0,\ldots,E_{m-1})$ is $o(m)$. For each $\epsilon>0$ keep a finite set of labels carrying mass at least $1-\epsilon$ and group the others into one symbol. This costs bounded entropy for the grouped variable and at most $\epsilon m$ further information. Consequently the conditional entropy of the $m$-bit block given $L_0$, divided by $m$, tends to the input entropy rate. On the other hand, by the chain rule and (3) this quotient is bounded above, for any fixed $j<m$, by
$$
              j/m + \mathsf H(E_0\mid E_{-j},\ldots,E_{-1},L_0).
$$
Indeed the label at each date is determined by $L_0$ and the preceding bits. Take $m\to\infty$, then $j\to\infty$. The conditional entropy with the entire past and the label equals the input entropy rate, proving (4) by strict concavity of binary entropy. No finite entropy of the labels was assumed.

## 4. A stationary integer with one-sided drift

Let $D_j=v_3(u_j)$ for the slope of $L_j=(u_j,v_j)$. The update reads
$$
               D_{j+1}-D_j=\mathbf1_{v_j\text{ odd}}(1-2E_j).
$$
By (1) and (4) this has nonpositive conditional mean given the past input and the current label. Its expectation is zero by stationarity. To justify this even for unbounded $D_j$, truncate each $D_j$ to $[-M,M]$, use stationarity and let $M$ grow, since the truncated differences are bounded by one. Thus the conditional mean vanishes almost surely.

Put $p_d=\Pr(D_j=d,\ v_j\text{ odd})$. The probabilities of crossing from $d$ to $d+1$ and from $d+1$ to $d$ are $p_d/2$ and $p_{d+1}/2$, respectively. They agree by stationarity of $\mathbf1_{D_j>d}$. Hence $p_d$ is constant in $d$, necessarily zero. The input and output bits in (3) therefore agree at all times almost surely.

In particular, for any given label $(u,v)$ the future input parity address $Z\in\mathbb Z_2$ satisfies $uZ+v=Z$. Indeed on a fixed length-$m$ parity word there is exactly one input residue modulo $2^m$, by peeling off the parity steps. Equation (3) gives the same parity word from the second address for every $m$. Unless $(u,v)=(1,0)$ the equation specifies at most one address and thus at most one future bit sequence. The one-sided future of a nonatomic stationary ergodic binary process has no atom. Otherwise its shift orbit of atoms of at least the same mass is finite, giving a periodic process by stationarity and ergodicity. Countability of the labels now forces the identity label almost surely.

In particular the anchor is the identity, so an actual ordinary intersection occurred at a shifted hit time. This proves the disjoint-orbit assertion.

## 5. A critical version

Even without positive exponential growth, retain the assumptions $x_i,y_t\to\infty$, the input process hypothesis and the conditional probability bound in (1). For disjoint trajectories the following configuration is impossible for any fixed $C,\rho>0$. For arbitrarily large $N$, select at least $\rho N$ hit times $0\le t<N$ with matched indices $i_t\le CN$, such that
$$
        \sum_{t<t'\text{ consecutive selected hits}} |i_{t'}-i_t|
                                                        \le CN .
$$
In particular increasing indices suffice. In this version take the marks and tapes separately for each $N$, filling positions outside the sample with blanks. Normalization to an odd slope and selection of one formula along a subsequence preserve these bounds up to constant factors, since discarding intermediate indices only decreases the variation. At any fixed output gap $h$ between marks, the number of pairs with $|i_{t+h}-i_t|>K$ is at most $hCN/K$, by summing the intervening variations. For all remaining pairs the affine comparison uses bounded lengths, so $x_i\to\infty$ suffices to force the identities outside a finite set of matched indices. Take $N\to\infty$ and then $K\to\infty$ at each fixed $h$ to recover step 3 of §2. The rest of the proof is unchanged.

The theorem imposes no upper bound on the number of sparse matches and gives no unconditional exclusion of an escape. Its use for a full proof would require a mechanism forcing many affine matches, or an independent restriction on the allowable parity laws.
