# Reading leading bits without the full odd count

**PROPOSED written theorem.** In [RECOVERY](RECOVERY.md) let
$X=A+U$ be uniform on $N=2^L$ consecutive positive integers,
with the address $0\le U<N$. Take the same critical date n,
so $(L-\mu n)/\sqrt L\to t$, and let $Z=t+(\gamma/(2\sqrt\mu))G$
for standard normal G, $\gamma=\log_2 3$, $\mu=1-\gamma/2$.
Write $u=A/N$ and let $b/\sqrt L\to a>0$.

Given only the terminal state $T^n X$, the optimal probability
of decoding the first b bits of U is
$$
 \boxed{\displaystyle
     \min(1,2(u+1)/3)\Pr(Z>a)+o(1).}                              \tag{1}
$$
In particular hiding the count costs exactly a factor $2/3$
in the limit on $1,\ldots,N$. There is no limiting loss on
the next octave $N,\ldots,2N-1$.

More generally give the decoder the terminal state and
$Q_n(X)\bmod d$ for a fixed integer $d\ge1$, and allow a list
of s guesses for the b-bit prefix, s a fixed positive integer.
The optimal probability of including the correct answer is
$$
 \boxed{\displaystyle
       \min(1,(u+1)(1-3^{-ds}))\,\Pr(Z>a)+o(1).}                 \tag{2}
$$
Both errors are uniform in A. The loss comes from nested
widths at successive possible grades. No mixing after a path
has fallen to bounded width is assumed.

## 1. The retained wide paths

Use $S_j,W_j,S_*,\tau$ of RECOVERY and write
$W(q)=2^{L-n}3^q$. Let $r/\sqrt L\to a$. On the event
$S_*>r$ consider the joint **subprobability** of
$q=Q_n(X)$ and $y=T^n X$. In sum norm this is, up to $o(1)$,
$$
       \mathbf1_{\log_2 W(q)>r}
            \ \frac{\pi_n(q)}{W(q)}\,
              D_K(y)\,\mathbf1_{[u,u+1)}(y/W(q)),                 \tag{3}
$$
where $K=\lceil L^{1/8}\rceil$ and $D_K$ has period $3^K$,
is nonnegative, of mean one and independent of q. In
particular this statement holds for arbitrary subsets of
these pairs.

Indeed by RECOVERY (7) the law is bounded above up to
negligible sum error by the corresponding law using
$D^{(K)}_{n,q}$ in place of $\pi_n(q)D_K$, since $r>L^{1/3}$
eventually. Restrict to
$|q-n/2|\le\sqrt L\log_2 L$. The tails on this upper law
are negligible by the binomial tail and period averaging
over intervals of length at least $2^r$. In the formula
[INTERVAL (4)](INTERVAL.md) the ratios
$\pi_{n-K}(q-j)/\pi_n(q)$ are $1+o(1)$ uniformly there
for $0\le j\le K$, by Stirling or elementary binomial
ratios. Removing the binomial factor altogether in that
formula gives $D_K$ of the stated type. These replacements
cost $o(1)$ in sum norm. The total mass of (3) tends to
$\Pr(Z>a)$ by period averaging and the binomial central
limit theorem. The true mass has the same limit by
RECOVERY (8). Thus the one-sided domination suffices for
the asserted sum-norm approximation.

## 2. Successive possible addresses

For a given y and supplied residue, candidate grades satisfy
$$
        q\equiv Q_n\bmod d,\qquad
                     v_q=y/W(q)\in[u,u+1).
$$
As q increases by d the inferred position $v_q$ decreases
by the factor $3^{-d}$. In the central range of §1 the
weight per candidate in (3) is nonincreasing in q.
Indeed $D_K(y)$ is common and
$\pi_n(q+1)/(3\pi_n(q))<1$ there.
For a fixed y and residue keep the smallest s candidate
grades within the retained range of (3). Their total mass
over y and residues is
$$
               \min(1,(u+1)(1-3^{-ds}))\,\Pr(Z>a)+o(1).          \tag{4}
$$
To see this, for any q except the first $ds$ grades at
the bottom of the retained contiguous range, it is among
the first s exactly when
$$
               \max(u,(u+1)3^{-ds})\le v_q<u+1 .
$$
The condition excludes s earlier candidates since the
positions increase geometrically on going backwards.
Averaging the periodic weight over this shorter interval
in y gives its length fraction
$\min(1,(u+1)(1-3^{-ds}))$ with negligible error, uniformly
in its location. The exceptional $ds$ grades have total
mass $O_{s,d}(1/\sqrt L)$. This proves (4).

## 3. Optimality and a decoder

Take $r=b+8\log_2(L+2)$. On $S_*>r$ the true prefix equals
$\lfloor 2^b(v_q-u)\rfloor$ except at cost $o(1)$ by
RECOVERY (10). For the lower bound return those prefixes
for the first s candidates in the central range with
$\log_2 W(q)>r$, supplying fewer guesses if necessary.
Equation (4) and the sum-norm estimate prove the desired
lower bound.

For the upper bound $S_*\le b-8\log_2(L+2)$ costs $o(1)$
in **success probability** for any s guesses by
RECOVERY (11). The gap between the two thresholds has
probability $o(1)$ by RECOVERY (8), since $a>0$.
In the retained range we can again use the predicted
prefix from $v_q$. Discard $v_q<\eta$ for fixed $\eta>0$
at cost $O(\eta)+o(1)$ by (3). For a fixed y and residue
the remaining distinct candidates are separated in $v_q$
by at least $\eta(1-3^{-d})$, so have distinct b-bit
prefixes for large L. Thus s guesses can collect at most
the s largest weights per observation. By (4) and then
$\eta\downarrow0$ the upper bound follows.

Nothing in (1)–(2) asserts that the terminal state recovers
the missing q exactly. The prefix itself is the target of
this decoding problem.
