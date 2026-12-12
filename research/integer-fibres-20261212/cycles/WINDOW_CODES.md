# One code for all neighbors of repeated winding words

**Proposed written theorem with a Lean proof of the counting bound.**
Consider a family of integer tracks in a common winding calendar.
Suppose they agree on a word of length L at each of a set of
marked dates. The common word can depend on the date. There is a
bound for the number of ways to read the neighboring words at
**all** these dates together. It does not depend on the number
of marks. It also works for marks spread over polynomially many
dates, as long as that span is small compared with $3^L$.

The argument is elementary. We encode several independent choices
of an entire list using different powers of one radix. All the
mixed observations remain in thin strips around a single line
and each is still in one congruence class. The statement is
different from the Subspace Theorem comparison in
[SHORT_BLOCKS](SHORT_BLOCKS.md) for a fixed number of blocks on
a logarithmic horizon.

## 1. A finite counting bound

Let $0\le X_i\le S$ be integers, and at test v let $Y_{vi}$
be integer observations. For every test suppose
$$
 Y_{vi}=q_v Z_{vi}+r_v,\quad q_v\ge Q,\qquad
 |(Y_{vi}-Y_{vj})-\lambda_v(X_i-X_j)|\le R,
 \quad 0\le\lambda_v\le2                                           \tag{1}
$$
for every pair $i,j$, with integral $Z_{vi},r_v,q_v$. Use
integers $S,R\ge0$, $Q\ge1$, $D\ge2$
and $k\ge1$. The bound uses rational slopes, as in the application,
though the argument works with real slopes. If
$2RD^k\le Q$, then
$$
 \boxed{\quad
 \big(\#\{(Z_{vi}\bmod D)_v:i\}\big)^k\le
                   1+\left\lfloor 4D^kS/Q\right\rfloor .
 \quad}                                                           \tag{2}
$$
Neither an independence assumption nor coprimality of the moduli
is required.

Choose one representative per distinct list. For a k-tuple of
representatives take mixed values $X=\sum_{j<k}D^jX_{i_j}$ and
$Y_v=\sum_{j<k}D^jY_{v i_j}$. They obey (1) with R replaced
by $RD^k$, since the sum of the weights is at most $D^k$.
Two such choices giving the same $\lfloor 4X/Q\rfloor$ have
$|X-X'|<Q/4$. Thus $|Y_v-Y'_v|<Q$ at every test. Congruence
gives equality of the mixed Y values, hence also of the
mixed Z values by subtracting the common contribution of $r_v$
and dividing by $q_v$. Reducing the latter equalities modulo D
identifies the first representative. Cancel it, divide by D and
repeat. Hence this one integer identifies the tuple. Its range gives (2).

[WindowCodes.lean](WindowCodes.lean) proves (2) for the finite
representative set and rational slopes using natural-valued
observations. Translation by a common integer per test suffices
when some observations are negative. The observation index can
be arbitrary in the code. Lean 4.36.0 with Mathlib, using
`lean -DwarningAsError=true WindowCodes.lean`, reports only the
standard logical axioms for `Boreal.WindowCodes.count`.

## 2. Winding words

Use the notation of [PAIR_FIBRES](PAIR_FIBRES.md). We need
only tracks $Y_{i,t}$ for $-T\le t\le T$, with $0\le Y_{i,0}\le4S$,
and tags $c_{i,t}\in\{1,2\}$ satisfying
$$
  2^{b_t}Y_{i,t+1}=3Y_{i,t}+c_{i,t},\quad b_t\in\{1,2\},\qquad
  3^n/2\le2^{B(t,n)}\le2\cdot3^n
$$
where $B(t,n)=\sum_{t\le j<t+n} b_j$ on each available interval.
Let A be any set of dates v such that the tags on $[v-L,v)$
are identical across tracks. Read every track on
$$
        \bigcup_{v\in A}
           \big([v-L-h,v-L)\ \cup\ [v,v+h)\big),                  \tag{3}
$$
assuming these dates are available. The common words before
the different v need not agree with each other. Use $h\ge1$,
$D=2^{\lceil\gamma h\rceil+1}3^h$ with $\gamma=\log_2 3$.

If $8T D^k\le 3^L$ then the **total** number of distinct
readings in (3) is at most
$$
                     (1+16\lceil S\rceil D^k/3^L)^{1/k}.          \tag{4}
$$

Indeed use (1) with $X_i=Y_{i,0}$ and observations $Y_{i,v}$.
In the difference of two tracks the tag errors vanish on
$[v-L,v)$, so $3^L$ divides their difference at v. Also
$$
 \big|(Y_{i,v}-Y_{j,v})-\lambda_v(X_i-X_j)\big|\le 4T,
$$
where $\lambda_v$ is the homogeneous multiplier from 0 to v.
All intervening homogeneous multipliers in either direction
are at most two. Thus the inequality follows by summing the
amplified errors, each bounded by two. Use $q_v=Q=3^L$ with
$r_v$ the common least nonnegative residue at v. Thus the
quantity encoded in (2) is $Z_{vi}=\lfloor Y_{i,v}/3^L\rfloor$
modulo D.

Equality of those residues gives divisibility of the Y
difference by $3^L D$. The factor $2^{B(v,h)}$ forces the
tags at v to agree by parity. Cancel and iterate on the
remaining windings to read all h forward tags. For the other
side take the factor $3^{L+h}$, reduce modulo three to identify
the newest tag and divide. The remaining difference is
divisible by one fewer power of three. This reads L+h
departures backward from v and proves (4).

## 3. Repeated differences

As a consequence, in the conclusion of PAIR_FIBRES one may
keep at least $S^{0.007}$ of the disjoint representing pairs
with the following additional property. Put $N=\lceil\log_3(16S)\rceil$ and take
$$
       L=\lceil0.002N\rceil,\qquad h=\lfloor10^{-6}N\rfloor .
$$
In the common signed word $d_t$, mark every run of L
consecutive nonzeros whose neighboring h dates are available
on both sides. At **every one** of these runs, all retained
first members agree on both neighboring words of length h.
The same holds for the second members.

In fact, take the $S^{0.01}$ or more disjoint pairs of
PAIR_FIBRES. Where $d_t$ is nonzero, both tags are individually
forced. Use the first members as tracks and take $k=400$ in
(4). Since $D\le4\cdot3^{2h}$ and $T\le S^{0.001}$,
$8T D^k\le S^{0.0018+o(1)}<3^L$. The logarithm to base S of
(4) is at most $1/400+o(1)$. Keep a largest class. Subtracting
the common signed tags gives the second-member assertion.
This refinement need not retain an externally prescribed
representative.

There is a useful extra marking rule. Wherever the windings
are $1,2$, the possible tag pairs are $11,12,22$. Any nonzero
coordinatewise difference of two such pairs determines both
pairs. Count both dates as marked for the run test whenever
at least one of their signed tags is nonzero. The same
conclusion holds with this enlarged rule.

The statement applies whether or not many such runs occur.
In general (4) is most useful for numerous separated marks.
It does not force a long active run in the difference word,
nor exclude the cycle or escape cases.
