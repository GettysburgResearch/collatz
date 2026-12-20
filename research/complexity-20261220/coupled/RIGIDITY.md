# One octave of descent answers forces the transition rule

**PROPOSED elementary theorem.** The examples in [THREE](THREE.md) preserve every one-bit answer, all indegrees and an arbitrarily long fixed list of parity congruences. What happens if **every** parity length has the genuine permutation property? Even if the odd rule can change on infinitely many inputs, one large octave of approximate one-bit answers then forces exact agreement **everywhere**, under a growth bound. No density, synchronization or Subspace Theorem input is used.

The result identifies a transition rule. It does **not** show that every trajectory of that rule reaches 1. The observations are on an exponentially large table. There is no efficient oracle reconstruction claim.

## 1. Statement

Let $T(2z)=z,\ T(2z+1)=3z+2$ on the positive integers. Put
$$
 \gamma=\log_2 3,\qquad a=\gamma-1,\qquad H=h_2(1/\gamma)
$$
with binary entropy in bits. Let U be any map of positive integers to positive integers satisfying

1. $U(2z)=z$ and $\displaystyle\limsup_{z\to\infty}|U(z)-T(z)|/z<1/2$.
2. For every j, the j parities of $z,Uz,\ldots,U^{j-1}z$ depend only on $z\bmod2^j$ and give a bijection from residues to words.

The first hypothesis holds in particular for any sublinear additive perturbation of the odd rule. Neither condition fixes the odd rule. No monotonicity, indegree condition or prescribed cycle is assumed.

For $2^{n-1}\le x<2^n$ let $G_U(x)$ indicate some strict drop below x in the first n steps of U. Charge **only one direction of error**
$$
          E_n=\#\{x\ {\rm of\ length}\ n:G_T(x)=0,\ G_U(x)=1\}.
$$

**Theorem.** If $U\ne T$, then $E_n\gg_U n^{-3/2}2^{H n}$ for all sufficiently large n. A smaller order on even one subsequence forces $U=T$. There is a uniform finite bound. Whenever $|U(z)-T(z)|\le 2^r$ everywhere for an integer $r\ge4$ and $n\ge100r$,
$$
            U\ne T \quad\Longrightarrow\quad
                E_n\ge c\,n^{-3/2}2^{H(n-21r)}                     \tag{1}
$$
for an absolute $c>0$. Thus even an exact **one-way inclusion**, $G_T(x)=0$ implying $G_U(x)=0$ on one such octave, gives equality of the maps everywhere. The bounded version needs the parity property only through $21r$ bits. The scope of the bound is bit length n, not every individual x.

**Size of this error budget.** If one also uses the ballot estimate of [FIXED_RESERVE §4](../growth/FIXED_RESERVE.md) and its cited input, this is sharp in order. The total number of n-bit launches with $G_T=0$ is $O(n^{-3/2}2^{Hn})$, since they are a subset of the starts not dropping strictly below half by n. Thus a fixed alternative U makes errors on at least a positive fraction of the rare negative answers for every sufficiently large n. Equivalently, sampling independently and uniformly from those negative answers detects it with error at most $(1-\eta_U)^m$ after m samples, for some $\eta_U>0$. This last observation assumes access to the conditional sampling law. It gives no efficient sampler. The elementary proof of the lower bound below does not need the ballot estimate.

### A bounded subcase and the exact divisibility rule

Write $D=U-T$. By the parity hypothesis if $v_2(x-y)=j\ge1$, the two U parity codes agree for j positions and differ at the next one. Removing the first parity shows that $v_2(U(x)-U(y))=j-1$. For $j=1$ this just says their new parities are different. The same holds for T. Thus $2^j\mid D(x)-D(y)$, since subtracting two odd multiples of $2^{j-1}$ gives a multiple of $2^j$. Conversely this divisibility on all such pairs implies the parity property by induction, since it preserves the exact decrease of the two-order.

For the stronger growth hypothesis with limsup **below $1/3$**, take $c_0<1/3$ and a fixed C with $|D(v)|\le c_0v+C$. For every $1\le v\le2^j$,
$$
       |D(v+2^j)-D(v)|\le3c_0\,2^j+2C<2^j
$$
for all sufficiently large j. Thus the difference vanishes by divisibility. Removing the highest binary digit in this way, with $2^j$ representing the zero residue at scale j, proves that D is periodic modulo a fixed power of two and hence bounded. No such periodicity was imposed. For example, adding $2^r$ on the class $-1\bmod2^{r+1}$ preserves every parity bijection, by the divisibility criterion above. It must produce the errors in (1).

## 2. From late first-drop bits to a finite tree

For a binary word write $S_j=\gamma q_j-j$, where $q_j$ counts ones in its first j positions. Call a word live if all its nonempty prefix scores are positive. For $A=T$ or U let $\mathcal V_t(A)$ be the set of residues modulo $2^t$ whose first t parities for A are live. There are exactly the same numbers of such residues for T and U by the parity bijections. No nonempty prefix has zero score.

**Two bounds.** Assume $r\ge4,\ |D|\le2^r,\ n\ge100r$ and fix $1\le t\le21r$.

* Any residue outside $\mathcal V_t(U)$ has $G_U=1$ on every n-bit representative. Indeed take a negative prefix of length $j\le t$. Its nominal product is at most $1-2^{-j}$ by integrality of $3^{q_j}$. Along the actual U path write each step with multiplier $1/2$ or $3/2$ given by its actual parity and an error of absolute value at most $2^r+1/2$. Thus the error at date j is at most
  $$
                 2^{r+2}(3/2)^t<2^{-t}x
  $$
  since $r+2+\gamma t<n-1$. The actual value is strictly below x.
* Any residue in $\mathcal V_t(T)$ has at least $c\,2^{H(n-t)}n^{-3/2}$ representatives of length n with $G_T=0$, for an absolute $c>0$. After its prescribed first t bits of **parity**, take $l=n-t-3$ more parities forming any live word of weight $\lceil l/\gamma\rceil$, then prescribe two ones. There are at least $\binom{l}{\lceil l/\gamma\rceil}/l$ such middle words by rotating after a minimum prefix sum, since the total score is strictly positive. Stirling gives the stated lower bound. The $n-1$ parities select exactly one representative with leading binary digit one. The final free parity cannot spoil positivity since $2a>1$. The exact T intercept is nonnegative, so there is no drop.

Consequently if $m\le21r$ and
$$
                  E_n<c\,2^{H(n-m)}n^{-3/2},                       \tag{2}
$$
then $\mathcal V_t(T)\subset\mathcal V_t(U)$ for all $t\le m$. By their equal sizes these sets coincide.

## 3. The tree identifies the actual bits on its live paths

Suppose these sets coincide through depth m. Then on every T-live input prefix of length h with $\gamma h+1\le m$, U gives the **same chronological bits** through h.

Otherwise let j be the first mismatching position, counting departures from 1. The two scores after that position are positive by membership, and differ by $\gamma$. Call the lower one S. On the entire chosen residue modulo $2^j$ both prefixes are fixed. In the map with lower score, extend by $\lfloor S\rfloor+1$ zeros, possible by the bijection at the longer depth. This extension kills the lower word. At the higher score even that many zeros cannot kill it, since $\gamma>1$, and no other continuation reduces the score faster. The length of the test is at most $j+S+1\le\gamma j+1\le m$. This contradicts equality of the live sets.

## 4. Exposing an arbitrary residue after an ascent and a halving run

Take $m=21r,\ P=8r,\ R=\lfloor aP\rfloor$. Then $\gamma(P+R)+1\le m$ since $\gamma<1.59$. Put $l=r+2,\ k=R-l$. For an arbitrary positive v choose
$$
      1\le u\le 2^R,\qquad 3^P u\equiv1+2^k v\bmod2^R,\qquad
                              x=2^P u-1 .
$$
Under T, x has P odd departures and
$$
                  z=T^P x=3^P u-1\equiv 2^k v\bmod2^R .
$$
Thus the next k departures are even. **Every** continuation through $P+R$ is live since $R<aP$. Section 3 gives agreement of all those parities for U. In particular $2^k$ divides both z and $U^P x$, using the exact even rule. We show that the two values are actually equal.

For $0\le j\le P$, write $v_j=U^j x$ and $\Delta_j=v_j-T^j x$. Then
$$
           \Delta_{j+1}=(3/2)\Delta_j+D(v_j)\quad(j<P),
                       \qquad D=U-T .                               \tag{3}
$$
At date j both states have $P-j$ odd departures ahead. The unique U residue for that many ones is the T residue $-1\bmod2^{P-j}$, by §3 applied to the all-ones prefix alone and the parity bijections. Hence
$$
                       2^{P-j-1}\mid D(v_j)\quad(j<P),
$$
since $T(v_j)$ and $U(v_j)$ are both $-1\bmod2^{P-j-1}$.

Consequently $D(v_j)=0$ whenever $P-j-1>r$. Only the last $r+1$ summands in (3) can contribute. Thus
$$
      |\Delta_P|\le 2^r\sum_{s=0}^{r}(3/2)^s
                   <3\cdot 2^{\gamma r}<2^k .                     \tag{4}
$$
Indeed $R\ge4r$, so $k\ge3r-2$ and the strict inequality holds for $r\ge4$. Divisibility by $2^k$ now proves equality.

After k actual halvings both maps are at $z/2^k\equiv v\bmod2^l$. They have l further matching parity bits. By the residue property in condition 2, both parity codes at v therefore coincide through l. This is uniform over all v, even those with an immediate drop. The codes of $U(v)$ under U and $T(v)$ under T agree through $l-1$ after deleting the first bit. Since both codes are now known to be the **same bijection** at that depth, we get
$$
                         U(v)\equiv T(v)\bmod 2^{l-1}
                                      \quad\text{for every v}.        \tag{5}
$$

Since $l-1=r+1$ this forces $D(v)=0$ for every v. Thus (2) with $m=21r$ gives equality on the entire domain, proving (1) by contraposition. Under the stronger growth hypothesis below $1/3$, just fix r using periodicity and let n grow. The unbounded case is treated in §6.

The x in §4 is used inside the low-residue tree. The observed oracle answers are on ordinary n-bit completions in §2. The proof does not infer that a specified small launch's own short descent answer is positive. For a replay of the finite comparisons see [check_rigidity.py](check_rigidity.py).

## 5. A constructive separator when a differing transition is supplied

There is a direct version of the proof. Given r, $n\ge100r$, access to U transitions with the bounded hypotheses of §1, and **one** positive w with $U(w)\ne T(w)$, we can produce an n-bit X with $G_T(X)=0,\ G_U(X)=1$ using $O(r^2)$ evaluations of U and polynomial bit arithmetic in $n+\ell(w)$. Here $\ell$ denotes binary length. Besides the initial witness, the queried integers need only $O(r)$ bits. This is a separation algorithm with a supplied differing transition, not recovery of an unknown map from membership queries.

1. Set $l=r+2$. There is a mismatch between the T and U length-l parity words at either w or $U(w)$. Indeed, agreement at w would make the U word of length $l-1$ at $U(w)$ equal the T word there at $T(w)$. But the two distinct inputs $U(w),T(w)$ differ by less than $2^{l-1}$, so their T words differ. For word tests one may replace either input by its positive representative modulo $2^l$. Let v give a mismatch.
2. Form x as in §4 with this v. Its T word is live through $P+R$, and there must be a parity mismatch at x within this horizon. To see this directly, if there were none then **x itself** would witness that $-1\bmod2^s$ is the U all-ones class for every $s\le P$. This suffices in (3)–(4) in place of §3. Equality at date P and then k halvings would contradict the mismatch at v.
3. At the first mismatch position j, select the one of $x,x+2^{j-1}$ whose T parity there is one. Each map separately flips its j-th bit under this change, preserving all earlier bits, by its parity bijection. Thus U has bit zero while T has one, and T is still live. If the U score there is already negative keep that prefix. Otherwise append $\lfloor S_j(U)\rfloor+1$ zeros **to the U word**, setting one new input bit at a time by testing the two alternatives. This produces a U-dead, T-live cylinder of length at most $21r$ by the argument in §3. The repeated prefix simulations use $O(r^2)$ evaluations.
4. Extend this cylinder to length n as in §2 using T. For just one completion the middle word may be all ones as well. The two elementary bounds there certify the answers. Constructing each further parity by the two possible next input bits uses only polynomial bit arithmetic. The state sizes are polynomially bounded in bit length since $U(z)\le2z+2^r$.

Thus the separation cannot be hidden by preserving just the usual terminal cycle, or by making the perturbation confined to a single rare residue class of a parity-compatible map.

## 6. Allowing unbounded perturbations of linear size

We now prove the full asymptotic version. The additional range is genuine. For example, set $D(v)=0$ on evens, and on odds set
$$
             D(v)=(1-(-2)^s)/3-1,\qquad s=v_2(v+1).
$$
This is integral, keeps the $1,2$ cycle and gives positive images. Two odd inputs of different s differ to two-order the smaller s, and their D values differ by a multiple of that power of two. Thus $U=T+D$ has every parity bijection. It has unbounded D with $\limsup |D(v)|/v=1/3$, as seen along $2^s-1$. In particular the $1/3$ threshold in the periodicity argument cannot be increased.

### One zero digit freezes all higher changes

Choose $c_0<1/2$ with $|D(v)|\le c_0v+C$. There is a fixed J such that for every $j\ge J$ and odd $1\le v<2^{j-1}$, D is constant on the whole residue $v\bmod 2^j$. Indeed take any lift and add its higher one bits in increasing order to v. If the next bit has weight $2^i$, $i\ge j$, and the current value is w, then
$$
           w+2^i\le v+2^{i+1}-2^j <2^{i+1}-2^{j-1}.
$$
Assuming $D(w)=D(v)$, the magnitude of the change is at most
$$
             c_0(w+2^i+v)+2C\le 2c_0 2^i+2C<2^i.
$$
By the divisibility rule the change vanishes. This induction proves the assertion.

Consequently, for each fixed $B,\delta>0$, there are only $O_{B,\delta,U}(1)$ integers $1\le v\le B2^n$ with $|D(v)|>\delta 2^n$. Any exceptional odd v must have all bits at positions $j-1$ for $J\le j\le n-K$ equal to one, since otherwise the estimate at the positive residue below $2^{j-1}$ suffices, with K fixed sufficiently large. The number of unconstrained bits is bounded.

Fix any t. Apart from $O_{t,U}(1)$ n-bit launches, every U prefix with a negative score by t gives $G_U=1$. To see this, all states through t have size at most $B_t2^n$ for a fixed $B_t$. Each has at most two predecessors since U is injective separately on each parity by the divisibility rule and exact two-order decrease. Apply the exceptional count for each of these dates with a fixed $\delta$ so small that $2\delta\sum_{j=0}^t(3/2)^j<2^{-t-1}$. At the other launches the error estimate in §2 applies, since the individual additive errors are bounded by $\delta 2^n+1/2$.

If the claimed asymptotic lower bound fails, there is a subsequence with $E_n=o(n^{-3/2}2^{Hn})$. Apply §2 at each fixed t, discarding only these bounded exceptions. The T extension bound grows without bound, so the two live sets agree through **every** finite depth. By §3 the actual words agree on every live prefix.

### The all-odd ascent leaves only a fixed number of uncertain steps

For fixed sufficiently large s the integer $v=2^s-1$ has s odd departures under both maps. Thus $2^{s-1}\mid D(v)$ as in §4. The growth bound makes this zero. In fact D vanishes on **every** positive integer congruent to $-1\bmod 2^s$. Add high bits successively to v. At weight $2^i$, the new argument is less than $2^{i+1}$, and $c_0 2^{i+1}+C<2^i$. If D was zero it remains zero by divisibility. Fix such an s for the remainder.

Take the construction of §4 for any fixed l and arbitrary positive target v, now with $P\to\infty$, $R=\lfloor aP\rfloor$, $k=R-l$. All the parities agree through $P+R$ by live agreement. Because the all-odd residue has zero D at depth s, the maps are identical through date $P-s$. Their common state there is
$$
       X_P=2^s 3^{P-s}u-1\equiv 2^s/3^s-1\pmod{2^k}.
$$
Congruences of rationals with odd denominator are by clearing that denominator. The congruence follows from $3^P u\equiv1\bmod2^k$.

We claim the additive perturbations during the last s odd departures are **fixed integers independent of P** for P sufficiently large. Start at $w_0=2^s/3^s-1$. Inductively at date j after $X_P$, for $0\le j<s$, the U states agree with $w_j$ modulo $2^{k-j}$, where $w_j$ has reduced denominator divisible by $3^{s-j}$ and odd. This nonintegral rational has zero digits at arbitrarily high binary positions in its compatible residues. Otherwise the residues would eventually be $2^m-b$ modulo $2^m$ for one fixed positive b and all large m, forcing equality to $-b$. Choose one such zero giving an index at least J. The corresponding residue is odd since the actual steps are odd. The freezing assertion gives a constant $d_j$ for D on that class, so the induction continues with
$$
                    w_{j+1}=(3w_j+1)/2+d_j .
$$
The odd residue of $w_j$ ensures the denominator remains odd, and at most one factor of three is lost. Only finitely many digit conditions are needed since s is fixed.

Thus $U^P x-T^P x$ is a fixed constant for all large P by (3) over the last s steps. It is divisible by $2^k$ by the k ensuing halvings. Hence it is zero. The next l parities after the halvings agree, so the two length-l parity codes at v agree exactly as in §4. Taking all v and l in (5) gives $U=T$. This proves the asymptotic theorem.
