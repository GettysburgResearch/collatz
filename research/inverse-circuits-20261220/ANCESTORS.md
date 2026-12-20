# The smallest k ancestors from a single batch of first-descent questions

**PROPOSED.** Use $T(2x)=x,\ T(2x+1)=3x+2$. Given a positive binary target $v$ and unary $t,k$ with $k\ge1$, take the $k$ smallest **distinct** positive integers $x$ that hit $v$ at some date $0\le i\le t$. Return all of them if there are fewer, and give each first date. In particular the first entry is the least ancestor with this time budget.

The list is computable in deterministic polynomial time without enumerating the inverse tree. Using the written [state-verification reduction of PR 248, Records §§1–2](https://github.com/GettysburgResearch/collatz/blob/4968953493a9005fb31779d90ebee0fc37fb428e/research/complexity-20261220/oracle/RECORDS.md), it also reduces by a **single deterministic uniform threshold truth table** to
$$
       G(X)=[T^j X<X\text{ for some }1\le j\le\ell(X)],
$$
with $\ell$ binary length. The candidate construction itself is unconditional. The horizon is a budget, not a required exact arrival time. The order here is the ordinary numerical order, separate from [the fixed-count intercept optimizer](Collatz-Winner-Pairs.md).

## 1. Many competitors below a deep drop

If $3\nmid w$, write $N_d(w)=\#\{z>0:T^d z=w\}$. Set $L_d=0$ for negative indices, $L_0=\cdots=L_3=1$, $L_4=L_5=2$ and
$$
                       L_d=L_{d-4}+2L_{d-6}\qquad(d\ge6).
$$
Then
$$
                     N_d(w)\ge L_d\ge 2^{(d-3)/4}.                \tag{1}
$$
For the first inequality sort the preimages by the last odd departure. There is always the all-even history. With $a$ steps from that departure to the terminal, its odd source must be $B_a(w)=(2^a w-1)/3$. This formula also works for even $w$. In each group of six consecutive exponents starting at $6j+1$ there are two admissible $a$ giving an integral source coprime to three. Indeed 2 has order six modulo nine, with three exponents giving integrality and one giving a multiple of three. In increasing order these two exponents are at most $6j+4,6j+6$. The nondecreasing sequence $L$ satisfies
$$
      L_d=1+\sum_{j\ge0}(L_{d-4-6j}+L_{d-6-6j})\quad(d\ge0)
$$
by subtraction of the equation six dates earlier. Induction and the distinct last odd departure therefore prove the bound. The exponential inequality follows on the first six values and then by $2^{-1}+2\cdot2^{-3/2}>1$.

Let $u$ be an odd launch of rank at most $k$ in the budgeted ancestor list. On its path to the first hit let $m$ be its minimum. If $m<u$, then $3\nmid m$ since the first departure from $u$ is odd, and all subsequent states are units modulo three. If the minimum occurs at date $s$, let $d=\lfloor\log_2(u/m)\rfloor$. Since one step shrinks by at most a factor of two, $d\le s$. Every $d$-step ancestor of $m$ is at most $2^d m\le u$ and hits $v$ in budget. By (1) there are at least $L_d$ such starts. Thus
$$
                 u/m < 2^{d+1}\le16 k^4.                         \tag{2}
$$
The bound is automatic when $m=u$. The restriction to an odd launch is important. A target divisible by three can have a long chain of pure doublings on the inverse side.

## 2. Polynomial lists at every clock

Suppose $T^i u=v$ at the first hit, with $q$ odd departures. Set $D=16k^4$ and $B=\min(tD,t+(k-1)D)$. The inputs before the first hit are distinct by determinism. Each input less than $u$ is an earlier-ranked ancestor, so there are at most $k-1$ of them. For $u_j=T^j u$, (2) yields
$$
 \frac{2^i v}{3^q u}
    =\prod_{j<i,\ u_j\ {\rm odd}}\left(1+\frac{1}{3u_j}\right)
    \le \exp(B/(3u)).
$$
Either $u\le B$, or $0\le 2^i v/3^q-u\le B$, using $\exp(s/3)\le1+s$ for $0\le s\le1$. This bounds an **additive** search window even when $v$ has thousands of bits.

Enumerate the small odd $u\le B$ and the odd positions in the last $B+1$ integers ending at $\lfloor 2^i v/3^q\rfloor$ for all $1\le q\le i\le t$. Also include $v$. Multiply each positive candidate by $2^a$ for $0\le a<k$, $a\le t$. This covers every launch $x$ of rank at most $k$. Indeed strip initial even steps up to the first odd input or the target, whichever comes first. Every step gives a smaller ancestor, hence there are at most $k-1$ steps stripped, and the resulting core is either $v$ or an odd launch of rank at most $k$. The argument applies without change to a target on a cycle.

Verify each proposed start at every date through $t$, include the trivial check at date zero, take the first hit, remove duplicate starts and count smaller successful entries. This uses only polynomially many candidates of $O(\ell(v)+t+\log(k+1))$ bits. Forward iteration gives the unconditional time bound. For the threshold reduction, use parallel arithmetic and the pinned result for exact state verification, OR over counts and dates, and pairwise comparisons and threshold sums for ranks. No later query depends on an earlier answer. The same batch gives the answer at every shorter budget too.

## 3. Scope and experiment

For a fixed ordinary $v$ the first $k$ ancestors in the unrestricted union stabilize at finite deadlines. There are at least $k$ ancestors by doublings. No bound on the last needed arrival date follows from this proof. In particular it leaves open both a uniform all-depth decision bound and the exclusion of a persistent least launch on an escaping orbit.

Run **python3 -B ancestors.py**. It uses the integer bound $2^{1+\max\{d:L_d\le k\}}$ in place of $16k^4$ and directly compares the returned lists and dates with exhaustive inverse sets, including pure-doubling and cycle cases. The script tests forward verification, not the threshold-circuit reduction.

## Formal coverage

[Rank.lean](Rank.lean) proves the floor (2) for **every** intermediate state up to a hit in budget of a top-k odd ancestor. It uses the simpler four-step subtree $w\gets16w$ and $w\gets 2^{4-a}B_a(w)$ with an admissible $a\le4$, iterated to obtain $2^r$ distinct ancestors after $4r$ steps. Rank is expressed by an upper bound on the size of every finite set of eligible starts through u. The formal theorem does not require first arrival or the minimality of m. The sharper recurrence, circuit reduction and list construction above are written arguments. Use Lean 4.24.0 with Mathlib f897ebcf72cd16f89ab4577d0c826cd14afaafc7 on the search path.
