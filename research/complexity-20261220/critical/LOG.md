# Logarithmic excursions and unrestricted smaller ancestors

**PROPOSED.** The aim here is to place hard decisions inside a **polynomial** height range, while still demanding a long initial segment with no smaller incoming launch at any depth. This strengthens the query part of [One exceptional date](DIP.md) and gives two versions for circuit reductions. [STRIP](STRIP.md) supplies the affine comparison and [TAIL](../growth/TAIL.md) the sliding arithmetic argument, which uses the $p$-adic Subspace Theorem. The asymptotics here are ineffective. The finite simulation of the dip is unchanged.

## 1. Statement

Use all definitions from [DIP](DIP.md). Fix $0<\delta<1/4$, $r=\lfloor(1-\delta)n\rfloor$. For each sufficiently large $n$, distinguishing the following alternatives takes $\Omega_\delta(n)$ classical or quantum bit queries, with bounded error on each promised launch.

* At just one date $t$ through $n$ the orbit drops below $X$, to a height between $.96X$ and $.99X$. The date is common to the construction and lies in $(r,r+\delta n/100)$.
* There is no such dip. The first descent lies strictly after $n+\log_2 n$ and no later than $n+\delta n/4$.

In both cases **every** other date $1\le j\le n$ has height above $X$, and the two simultaneous promises are
$$
 \begin{aligned}
 |S_j-S_i|&\le C_\delta\log_2 n &&(0\le i\le j\le n),\\
 T^i(X)&\ne T^j(Z) &&(0<Z<X,\quad 0\le i\le r,\quad j\ge0).
 \end{aligned}                                                       \tag{1}
$$
Both trajectories also fall below $X/2$ by $n+\delta n/4$. In particular all the first $n$ steps stay in $[X/2,n^{O_\delta(1)}X]$. As in DIP, the degree lower bound holds with any fixed error below one for approximants bounded on the full cube.

The [shared-trit compilation](SHARED.md) strengthens the following circuit claim to a single query at logarithmic width. Using just the argument in this note for the logarithmic strip, $\mathrm{NC}^1$ reduces to this distinction by nonuniform $\mathrm{TC}^0$ **nonadaptive oracle reductions with majority decoding**. Every query is produced without seeing earlier responses, and correctness tolerates arbitrary answers outside the promise. For any fixed $0<\epsilon<1$, change the right hand side of the first promise to $C_\delta n^\epsilon$. Then one has $\mathrm{NC}^1$ hardness by nonuniform $\mathrm{TC}^0$ **many-one** reductions. The observation deadline remains $n$. The end of the proofs identifies the distinction in the advice needed.

## 2. A logarithmic strip of preferred histories

Let $h=\lceil\log_2 n\rceil$. For any fixed $\xi>0$ there are at least $2^{(H-\xi)r}$ length-$r$ words of a common count, all prefix scores in $(0,C_\xi h]$ at positive dates, each with a Haar fraction at least $n^{-C_\xi}$ of trit launches making the word the winner among **all** eligible finite histories. Consequently for every $K$ the restricted test of [STRIP (2)](STRIP.md) passes on at least this fraction of the $3^K$ residues. Here $H=h_2(p)$ and $p=1/\lambda$.

### 2a. Choosing a path with feedback

Take $k=\lceil B h\rceil$ and $L_0=r+k$. Let $w=1^k a$ with $a$ of length $r$. Sample each next bit of $a$ with probability of a one equal to $p-\eta$ when the current score of $a$ is nonnegative and $p+\eta$ otherwise. Choose $\eta>0$ sufficiently small that $p_*=p-\eta>1/2$. The probability of each word is at most
$$
      p^{q(a)}(1-p)^{r-q(a)} 2^{\xi r/3}
$$
by taking $\eta$ small enough. With probability tending to one, every score of $a$ has magnitude at most $C h$. Indeed for small $s>0$ the conditional expectation of $\exp(s|S|)$ after the next step is at most $\theta\exp(s|S|)$ for some $\theta<1$ whenever $|S|>1$, by the drift of size $\lambda\eta$ towards zero. Otherwise it is at most $e^{2s}$. Iterating and using a union bound proves the assertion. Choose $B$ large enough that $w$ is positive and $S_i(w)\ge .4k$ at every $k\le i\le L_0$ on this event.

Take an independent Haar trit launch $x$ and let $v$ be the winner at $F_w(x)$, which exists almost surely by [STRIP §2](STRIP.md). As in that proof, the event that $w$ passed the strip and $|v|\le r$ has probability $o(1)$. The only probabilistic ingredient of the short-winner argument (5)–(7) there is the lower bound $p_*$ on conditional one probabilities. Take $B$ large enough for the exponential in $k$ to dominate the polynomial factors. For $r<|v|\le L_0$ the same comparison, aligning the suffix $u$ of $w$ of length $|v|$ against $v$, gives $g=q(v)-q(u)\ge0$, with only $O(L_0)$ possible offsets for each $g$ after conditioning on the deleted prefix and the independent trit launch. By (7) there, except with probability $o(1)$ the number of mismatches is $O(h)$, so $g=O(h)$ and all scores of $v$ are $O(h)$.

### 2b. A spacing of offsets for long histories

The density calculation of STRIP used independent Bernoulli letters and cannot be carried over without loss to this adaptive law. Instead, suppose $|v|=L_0+d$ with $d>0$, write $q=q(w)$ and $e=q(v)-q$. Then $e\ge pd$. There is an integer
$$
      c=3^e R(v)-2^d R(w)=2^d x-3^e Y,                        \tag{2}
$$
where $Y$ is the eligible ternary preimage for $v$. Integrality follows because the rational expression with power-of-three denominator belongs to $\mathbb Z_3$. Positivity of both words gives $|c|\le 2(L_0+d)3^e$.

For fixed $w,d,e$ and the length-$d$ prefix $z$ of $v$, reduction of the first expression in (2) modulo $2^d$ gives
$$
                       c\equiv 3^{e-q(z)}D(z)\pmod{2^d}.        \tag{3}
$$
All odd denominators are interpreted by inversion. There are $O((L_0+d)3^e/2^d)$ possible integers $c$ since $3^e\ge2^d$. Each imposes a trit class on $x$ of probability $3^{-e}$ by the second expression in (2). There are at most $2^{Hd}$ choices of $z$ by positivity. Summing over $e$ and $d>C_1 h$ bounds the total probability by
$$
                      O\left(\sum_{d>C_1 h}(L_0+d)^2 2^{-(1-H)d}\right)=o(1)
$$
for sufficiently large $C_1$. This uses independence of $x$ and $w$ only.

For $1\le d\le C_1 h$, fix $d,e,x$ **before** sampling $w$. There are only $O(L_0+d)$ choices of $c$ using $c\equiv2^d x\pmod{3^e}$. Each choice determines $z$ uniquely because the binary preimage $V$ of $v$ must satisfy
$$
                 V=3^{-e}(2^d U-c)\pmod {2^{L_0+d}}
$$
where $U$ is the length-$L_0$ binary preimage of $w$. This follows from (2) by multiplying by $3^q$ and using the binary parity residues. Thus $V\bmod2^d$ is fixed. After its $d$ steps through $z$, the binary residue for the suffix $v'$ of $v$ is
$$
      3^{q(z)-e}U + (D(z)-3^{q(z)-e}c)/2^d \pmod{2^{L_0}} .
$$
This is an affine map of odd binary slope with constant of odd denominator. Consequently [STRIP (7)](STRIP.md) applies to $w$ and $v'$. Their count difference $q(v')-q(w)=e-q(z)\ge-d$ suffices. Summing over polynomially many $d,e,c$ shows that, except on an event of probability $o(1)$, the number of mismatches is $O(h)$ with sufficiently large implied constant. Thus all scores of $v$ are $O(h)$ in this case too.

### 2c. Passing the trit fraction to the winner

For a set of $w$ of probability at least $1/2$, a Haar fraction at least $1/2$ of launches yield winners of length between $r$ and $L_0+O(h)$ with all scores $O(h)$. The per-word probability bound of §2a gives at least $2^{(H-\xi/2)r}$ such $w$ for large $n$.

Fix one. There are only polynomially many possible winners in this event. Indeed their counts differ from $q(w)$ by $O(h)$, and if two cylinders intersect then
$$
  2^{|w|}D(v)\equiv 2^{|v|}D(w)\pmod{3^{\min(q(w),q(v))}} .
$$
For fixed length and count this spaces the possible $R(v)$ by $3^{-O(h)}$ in $[0,O(n)]$. Thus one $v$ wins on at least an inverse-polynomial Haar fraction of the endpoints in the cylinder of $w$. The cylinder measures differ by at most a polynomial factor. The same lower bound up to a polynomial factor holds under the endpoint law of $v$, equivalently under the Haar launch for $v$. Its first $r$ letters inherit preference at their own endpoint for the same trit launches. The map to such prefixes loses only a polynomial factor in cardinality. The discarded suffixes have length $O(h)$, and for each $v$ the same spacing estimate in reverse bounds the number of possible $w$. Fix a common count by pigeonhole. This proves §2.

## 3. Test the longer incoming paths by a residue condition

Set $b=\lceil A h\rceil$ with a large fixed $A$. More generally we may take $b=\lceil A n^\epsilon\rceil$ for the many-one reduction. Put $K=\lfloor b/(2\lambda)\rfloor$. Use the words of §2 with $\xi=10^{-6}\delta$. Insert the body of DIP §2 immediately after the preferred prefix, this time with $m\le10^{-6}\delta n$. Its initial score adjustment costs $O(h)$ steps. Use the same tuple construction and the same Chinese remainder interval of length $2^{n-b}3^K$. The following tail replaces the plateau in DIP.

After the body reserve $L=n-r-m-b$ digits of departures. First prescribe $10B_0$ ones for a sufficiently large fixed integer $B_0$ below. Divide the rest into chunks of length $B_0$ with at most one shorter last chunk. Require the cumulative count at each chunk boundary, starting at the end of the prescribed ones, to be $\lfloor p' j\rfloor$ at length $j$, where
$$
                         p'=p+\frac{2p b}{L-10B_0} .
$$
Every ordering with each specified count is allowed, independently on each chunk. By Stirling and continuity, for $B_0$ sufficiently large and $n$ sufficiently large, each whole chunk of length $B_0$ supplies at least $(H-\xi)B_0$ bits of log cardinality. The relative score from the beginning of the tail stays positive, ends at $2b+O(B_0)$ and never exceeds $2b+O(B_0)$. The score on any subinterval of the tail is at least $-O(B_0)$. As in DIP the last $b$ digits of departures are unrestricted and cannot cause a descent. Thus the claimed height and score conclusions through $n$ hold for every tuple, and the late branch stays above launch through $n+\log_2 n$.

For each fixed instance, tuples are equiprobable when chosen uniformly, with at least
$$
                        2^{Hn-4\xi n}
$$
different launches, by §2, the chunk counts and $m\le\xi n$. We will also use the conditional choice given the initial word. Each allowed tail has the same number of lifts, at least $2^b n^{-C}$ with $C$ fixed independently of $A$, by the trit fraction of §2 and the complete interval count in DIP §3. In particular the chunk interiors are independent before imposing any new tests. Any fixed instance uses one fixed body word. All constants hereafter can depend on $\delta$.

Suppose a smaller partner reaches $T^r X$. Take the last value $W<X$ on its path before arrival and write $r+u$ for its remaining time. Thus $(2X-1)/3\le W<X$ and all subsequent states up to the meeting are at least $X$. Put $e=Q_{r+u}(W)-Q_r(X)$. A delay $u\le b/3$ is impossible. In fact the integral gap comparison in DIP §4a and restricted trit preference force $e>K$ then. But for $r+u\le 2n$ comparison of actual multipliers gives
$$
        -o(1)\le \lambda e-u\le\log_2(3/2)+o(1).                 \tag{4}
$$
Indeed both relative additive corrections through the meeting are between 1 and $\exp(2n/(3W))$, and $X/W\le 3X/(2X-1)$. This contradicts $e>K$ at such short delay.

Let $s=\lfloor\delta n/200\rfloor$. For $b/3<u\le s$, there are only $O(1)$ values of $e$ by (4), with $3^e\asymp 2^u$. For each such $e$ the launch $X$ must lie in one of at most
$$
                    O(n^2)2^{H u}\quad\text{classes modulo }3^e .    \tag{5}
$$
To see this write $w$ for the prefix of $X$ and $v$ for the partner word, and repeat (2) with $d=u$ and $x=X$, $Y=W$. Both normalized intercepts are $O(n)$, since each orbit up to the meeting stays above half its start and hence has prefix multipliers at least $1/3$ for large $n$. Thus $|c|=O(n2^u)$. The first $u$ bits of $v$ have count at least $pu-O(1)$ by the same multiplier bound, allowing $O(n)2^{H u}$ choices. Each fixes $W\bmod 2^u$, hence $c\bmod2^u$ and at most $O(n)$ integers $c$. Each $c$ fixes $X\bmod 3^e$. The lists in (5) can even be taken independently of the Boolean instance.

## 4. A prescribed residue shortens the binary horizon

We bound the proportion in **one** prescribed class $X\equiv c_0\pmod{3^e}$ after conditioning on the initial word and Boolean instance. Write $N=n-u$. Fixing the first $N$ departures determines $X\bmod2^N$, so the prescribed class leaves $O(1)$ possible $X<2^n$ by (4).

For $b/3<u\le b$, given the entire tail through $n-b$, there are $O(2^{b-u})$ possible launches in the class. Dividing by the lift count, the proportion is at most $n^C O(2^{-u})$. For $b<u\le 300 b$, fix the departures through $N$. The surviving conditional space before imposing the class has at least
$$
                   2^{b+(H-\xi)(u-b)-O(B_0)}n^{-C}
$$
possibilities by retaining the full chunks in the remaining tail and the lifts. Thus after summing (5), the total loss for each of these delays is at most $n^{O(1)}2^{-.01 b}$. The constants in the polynomial do not depend on $A$.

For $300b<u\le s$ we gain a further exponential factor by using the arithmetic and conditional information estimates from [TAIL §§1–2](../growth/TAIL.md). We give the changes, in particular the location and independence of the blocks. The residue fixes an additive contribution, and a larger trit modulus occurs.

### 4a. Sliding across full chunks

Fix all chunk counts as above and, if $N$ cuts a chunk, fix the full content of that chunk. Thus $q_*=Q_N(X)$ is fixed. Put $D=B_0\lfloor .99u/B_0\rfloor$. Consider two length-$D$ blocks of full chunks ending $f$ steps before $N$, one in each of the following ranges of $f$:
$$
                  [\delta n/10,2\delta n/10],\qquad
                  [3\delta n/10,4\delta n/10] .
$$
Both ranges fit well inside the free tail and the blocks are disjoint. Restrict to $f$ giving boundaries between chunks, a progression of step $B_0$. The number $a_f$ of ones in the last $f$ positions through $N$ is fixed at every such location, before looking at the block interiors. Write $Q=q_*+e$.

A location is good if no nonzero integers $v,C'$ satisfy
$$
     3^{Q-a_f}v+C'\equiv0\pmod{2^{D+f+u}},\qquad
       |v|\le2^{D+f}+1,\qquad |C'|\le2^{.995u}.                 \tag{6}
$$
Each of the two ranges has a good location for all sufficiently large $n$. Indeed, suppose all locations in a range are bad. Choose one witness per location. As in TAIL §1 the adjacent determinant
$$
       v_{f+B_0} C'_f-3^{a_{f+B_0}-a_f}v_f C'_{f+B_0}
$$
is divisible by $2^{D+f+u}$ but has magnitude at most $2^{D+f+.995u+O(B_0)}$, forcing zero. Thus the ratios $3^{Q-a_f}v_f/C'_f$ are constant. Take the first and last positions $l,r'$ and put $U=3^{Q-a_l}v_l$, $V=C'_l$. The product of absolute values for the six forms of TAIL §1 is at most
$$
         2^{1+l-r'+.99u}\le 2^{-.08\delta n}.
$$
For this computation use the $2$-adic order of $(U+V)/V$ at least $D+r'+u-.995u$ from the last pair. The height is at most $2^{5n}$, while $|U/V|\to\infty$ since $q_*\ge p N-O(1)$ and $a_l\le .4\delta n$. This contradicts the same two-dimensional Subspace Theorem used in TAIL. Choose one such good location in each range. This choice depends only on already fixed counts and on $e$.

### 4b. Two contributions, then the remaining odd count

Expose all further letters through $N$ outside the two chosen blocks. For any surviving launch in the prescribed trit class, $y=T^N X$ satisfies
$$
          y\equiv 2^{-N}(D(w_N)+3^{q_*}c_0)\pmod{3^Q},
$$
where $w_N$ is the departure word through $N$ and $D(w_N)$ denotes the numerator of STRIP. Each block contributes
$$
           A_f=[2^{-(D+f)}3^{a_f} D(w_{\rm block})]_{3^Q}
$$
in least nonnegative representatives. Thus as an ordinary integer $y$ is the sum of these two contributions and one of a bounded number of constants. Indeed the remaining residue is fixed, and $y/3^Q=(X+R(w_N))/(2^N3^e)$ is bounded by (4) and the prefix score bounds.

Each block has
$$
               0<D(w_{\rm block})\le D2^{D+o(u)}<2^{.995u}
$$
by the suffix score formula in [XOR §1](../growth/XOR.md), since its interval scores are $O(B_0+bD/L)=o(u)$ uniformly. By [TAIL §1](../growth/TAIL.md) with $q$ replaced by $Q$, (6) gives injectivity of $A_f\bmod 2^u$ on its allowed words. To spell this out, the difference of two representatives agreeing modulo $2^u$ is $3^{a_f}2^u t$ for some integer $t$ with $|2^u t|<3^{Q-a_f}$. Then $2^{D+f+u}t=3^{Q-a_f}v+C'$ with $C'$ the nonzero difference of numerators if the words differ. This forces $v\ne0$ and contradicts (6).

The two interiors are independent uniform choices over products of the fixed-count chunk classes. Their combined log cardinality $S$ is at least $2(H-\xi)D\ge1.87u$ for large $n$. For any surviving launch the next $u$ departures of $y$ must have at least
$$
                    p(u-b)-O(B_0)\ge .625u
$$
ones from the prescribed tail before the last $b$ unrestricted steps. For each possible wrap integer in the expression for $y$, [XOR (6)](../growth/XOR.md) bounds the log number $M$ of qualifying pairs via
$$
 .25\cdot .15 u\le .01125u+.694(S-M)+.694\cdot .15(2u-S).
$$
This is [TAIL §2](../growth/TAIL.md) applied to the two actual uniform product classes, using only injectivity, the cardinality bound and the triangular parity law. Hence $S-M>.01u$.

The full remaining tail still gives at least $2^{(H-\xi)(u-b)-O(B_0)}$ choices for each pair before imposing the trit class, by retaining its whole chunks. There are at least $2^b n^{-C}$ lifts for each. Once the first $N$ departures and trit class are fixed at most $O(1)$ launches remain. Thus the fraction in the prescribed class is at most
$$
                  n^{O(1)}2^{-.01u-(H-\xi)(u-b)-b}.
$$
Summing over (5) gives $n^{O(1)}2^{-.009u}$. Summing all delays through $s$ and choosing $A$ sufficiently large, we lose only a fraction $2^{-c b}$ of tuples for some fixed $c>0$.

## 5. Longer partners and complexity

As in [DIP §4c](DIP.md), discard $X$ not falling below $X/2$ by $n+s$. For $u>s$ every last-entrance partner $W$ stays above $W/2$ through $n+s$ and its own first descent determines the meeting date to within $O(n)$. By the prefix preference there is at most one $X$ per $W$ and meeting date. The loss including the discarded $X$ is therefore bounded by $2^{Hn-.02s+o(n)}$, exponentially smaller than the tuple count since $.02/200>4\cdot10^{-6}$. This is the only step here allowing unbounded incoming time.

With this total loss bound $2^{-\Omega(b)}$ for each fixed input, the inner-product averaging and cyclic Fourier argument in DIP §5 applies without change, proving the linear query and globally bounded degree results. The use of a global bound on the polynomial is important since an exceptional fraction of pairs can violate the promise.

For a circuit input of length $N_0$, use a polynomially large $n$ so the programmed body fits. If $b=\lceil A n^\epsilon\rceil$, take $N_0=o(b)$ by increasing this polynomial. Then one common tuple works on all inputs by a union bound, as in DIP. For $b=\lceil A\log_2 n\rceil$ use $O(N_0+1)$ independently chosen tuples. For each input the probability that half or more fail is at most $2^{-2N_0}$ for a sufficiently large implied constant and large $n$. Fix a list working for every input simultaneously by a union bound. Use that list as advice. All queries are encoded in parallel as in DIP and the majority is correct even if every failed tuple gives the wrong answer.

**Limits.** The many-one conclusion at logarithmic width requires an additional ingredient, given in [SHARED](SHARED.md). The argument proves hardness for specified finite observations and leaves open the exclusion of a single positive integer at all times. An $O(1)$ discrepancy bound simultaneously with the ancestor promise is also open here.
