# A hard first descent across a cut between input digits

**Proposed proof, 20 December 2026.** The two separated parties see ordinary binary digits of a positive integer. This note uses the classical $p$-adic Subspace Theorem to turn the additive shares in [IP](IP.md) into an actual submatrix of the first-descent problem. It does not use the pending logspace-hardness draft. The asymptotic threshold is ineffective.

## Statement

Choose the shortcut map $T(2a)=a$, $T(2a+1)=3a+2$, or the ordinary clock that counts an odd step and its compulsory halving separately. Write $\tau(X)$ for first strict descent below the starting value, allowing infinity. For **each** sufficiently large binary length $n$ there are a common deadline $N\in[n-8,n-1]$ and a cut between digits such that distinguishing the two cases below requires $\Omega(n)$ bits of randomized communication across the cut, or $\Omega(n)$ qubits even with prior entanglement, with error at most $1/3$ on each input.

* The first descent is at $N$, to a value in $(X/2,4X/5)$.
* There is no descent through $n+\lfloor n/16\rfloor$, and the height at $N$ exceeds $2^{n/32}X$.

In both cases **every** positive time before $N$ has height strictly above $X$. The lower bound holds for a linear interval of possible cuts specified below, with a family allowed to depend on the cut. In particular it applies to descent by step $n$ and to estimating the height at time $N$ within factor $2^{n/100}$. Under [the sequential conventions](STREAM.md) it gives $P(S+1)=\Omega(n)$ for $P$ passes with $S$ work bits and $T_{\rm run}(S+1)=\Omega(n^2)$ for one two-way sequential input head, including bounded error. Even a real polynomial **only constrained on this promise** needs degree $\Omega(n)$ to approximate its sign within any fixed error strictly below 1. Hence random-access queries require $\Omega(n)$ bits classically or quantumly. The separate [Fourier argument](LATEGAP.md) avoids Diophantine approximation and gives a wider time gap for queries.

## 1. The Diophantine observation

Fix $\delta=1/100000$. Let $h$ be a positive integer, $D$ the largest even integer at most $(1-\delta)h$, and let $s$ satisfy
$$
                   2h\le s\log_2 3\le 12h .
$$
For all sufficiently large $h$, **there is no pair of nonzero integers** $v,C$ satisfying
$$
       |v|\le 2^D,\qquad |C|\le 2^{D+1},\qquad
                       2^{D+h}\mid 3^s v+C.                    \tag{1}
$$
Indeed apply the [$p$-adic Subspace Theorem, Evertse, Theorem 11.1.2](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2) to $(U,V)=(3^s v,C)$. Use independent forms $U,V$ at infinity and at 3, and $U+V,V$ at 2, with $|p|_p=p^{-1}$. The product of the six absolute values is at most
$$
       3^s|vC|\,3^{-s} 2^{-D-h}\le 2^{1+D-h}\le 2^{1-\delta h}.
$$
This is at most $\|(U,V)\|^{-\delta/20}$ for large $h$, since the norm is at most $2^{14h}$. Thus all such points lie in finitely many fixed rational lines. Neither coordinate vanishes, whereas $|U/V|\ge2^{2h-D-1}$ tends to infinity. This is impossible along any unbounded sequence of $h$.

The essential cancellation is at the prime 3. The absolute size of $3^s$ alone would swamp the available precision at 2.

## 2. Many distinct contributions from the low bits

Put $\lambda=\log_2 3$, and put $\eta=0$ for shortcuts and $\eta=1$ for the ordinary clock. Choose $S$ among $\lfloor(n-1)/(\lambda+\eta)\rfloor$ and the two preceding integers such that $0<\{\lambda S\}\le1/2$. This is possible by [FIRST §1](FIRST.md#1-pick-a-deadline-with-a-short-amount-of-slack), since reducing the integer by one adds $2-\lambda$ modulo 1. Write
$$
 t=\lfloor\lambda S\rfloor+1,\qquad N=t+\eta S,\qquad
                   R=3^S/2^t .
$$
Thus $1/2<R\le1/\sqrt2$ and $1\le n-N\le8$. Choose **any** integer $n/9\le h\le n/8$. Set
$$
 k=t-h,\quad d=\lfloor h/(2\cdot13\cdot59)\rfloor,\quad
 m=13d,\quad p=h-59m,\quad s=S-34m .
$$
Then $p\ge h/2$, $s$ satisfies §1 for large $n$, and the low side consists of the first $k$ bits counting from the least significant. The high side has $n-k\ge h+1$ bits.

Set $u=D/2$. Use length-$k$ parity words
$$
             1^{s-u}0^{k-D-s+u}w ,
$$
where $w$ runs over balanced length-$D$ words with at least as many ones as zeros in each prefix. Both initial lengths are positive for large $n$. In particular $t-S=(\lambda-1)n/(\lambda+\eta)+O(1)>n/5$ and $h+D-u\le3n/16$. Every suffix of $w$ has at most half ones. Thus it has multiplier at most one, and the minimum multiplier over the variable part occurs at the end. The final low-side multiplier
$$
                 3^s/2^k=R\,2^h/3^{34m}
$$
grows exponentially with $h$. The initial run of ones increases the multiplier and the intervening zeros decrease it. Therefore every positive prefix through step $k$ has multiplier greater than one. The additive corrections are nonnegative.

Write $2^D T^D(z)=3^u z+C(w)$ on the parity class $w$. In $C(w)/2^D$ each odd departure contributes $1/2$ times the multiplier of the following suffix, which, at suffix length $j$, is at most $(\sqrt3/2)^j$. This gives $C(w)/2^D\le (1/2)/(1-\sqrt3/2)<4$. In fact a suffix following a one cannot be empty and we can use the sharper estimate obtained by indexing backwards by odd steps. The $i$th one from the right has at least $2i-1$ later letters since the suffix starting there contains $i$ ones. Its contribution is at most $3^{i-1}/2^{2i}$, and the sum is less than 1. Hence $0<C(w)<2^D$.

Let $a_w\in[0,2^k)$ be the unique low word realizing these parities, and $r_w=T^k(a_w)$. Uniqueness and existence follow by lifting a bit at a time, as each unread bit has odd coefficient after division by the corresponding power of two. Write $a_w=a_*+2^{k-D}v_w$ with common $0\le a_*<2^{k-D}$ and distinct $0\le v_w<2^D$. Then
$$
        2^D r_w=3^u T^{k-D}(a_*)+3^s v_w+C(w).
$$
The $C(w)$ are distinct, since at fixed $u$ each determines the corresponding low $D$ input bits modulo $2^D$, and hence $w$. A collision of two $r_w\bmod2^h$ would now give (1) by subtraction. The Catalan count $\binom{D}{u}/(u+1)$, or simply rotation of balanced words at a minimum, gives a set $\mathcal R$ of at least $2^D/(D+1)^2$ distinct residues.

## 3. Put an inner product across the cut

Use the three explicitly checked 59-step rows in [the descent note](../descent/Collatz_first_descent.md) and [IP, sections 2–3](IP.md). The 13-letter program per input pair yields state $i=\mathrm{IP}_d(x,y)=\sum_j x_j y_j\bmod2$ from state 0. The corresponding offsets are 0 and 1. Let $g_1,\ldots,g_m$ be the letters and put $B=2^{59}3^{-34}\bmod 2^h$. The required residue at the cut is
$$
             -B^m+\sum_{j=1}^m B^{j-1}(r_{g_j}-B w_{g_j})
                  = f(x)+g(y)\pmod{2^h}.
$$
Each letter is chosen by one party. The first term sets the final anchor to $-1\bmod2^p$, by the same backward substitution as in IP. The actual endpoint $Y$ after the $59m$ program steps satisfies $Y\equiv -1+i\bmod2^p$. The two local maps are injective, since distinct rows or columns of inner product can be distinguished by a unit vector and the terminal parity is determined by the starting residue.

Average over translations $c\bmod2^h$. For some $c$ at least
$$
           2^d|\mathcal R|/2^h\ \ge\ 2^{d-\delta h-O(\log h)}
$$
Alice inputs have $f(x)+c\in\mathcal R$. For each take the corresponding $a_w$. Keep every Bob input and take
$$
      q_y=2^{n-k-1}+\big(3^{-s}(g(y)-c)\bmod 2^h\big)
$$
with least nonnegative residues. The integer $X=a_w+2^k q_y$ has exactly $n$ bits. At the cut $T^k(X)=r_w+3^s q_y\equiv f(x)+g(y)\bmod2^h$, as required. Pigeonhole once more to fix the top $\lfloor d/4\rfloor$ bits of the low side to a common pattern. At least $L\ge2^{d/2}$ distinct rows remain for large $n$, since $\delta h<d/8$. This creates a linear known spacer for the sequential head bound.

## 4. Read out a first descent on either clock

Each program block contracts in multiplier, with 34 odd and 25 even shortcut departures. At the end of the program the shortcut multiplier is $R2^p$, so no intermediate multiplier in the program is less than $R2^{p-25}$. Ordinary intermediate odd images are larger than the following shortcut outputs. The program ends at clock time $N-p$.

For $i=1$, the next $p$ steps are halvings. Even $p-1$ give multiplier $2R>1$. At $N$ the value is between $RX$ and $RX+(3/2)^S$ by summing the odd contributions backwards. This lies in $(X/2,4X/5)$ for large $n$ since $X\ge2^{n-1}$.

For $i=0$, the next $p$ shortcut departures are odd. They increase height and consume $(1+\eta)p$ clock steps. At $N$ the value is at least $Y\ge R2^p X>2^{n/32}X$. At the end of the odd run it exceeds $R3^p X$. Even if every subsequent step halves it, it stays above $X$ through $n+\lfloor n/16\rfloor$, since $\lambda p-1\ge\lambda n/18-1>8+n/16$ for large $n$.

## 5. The rank and communication bounds

The remaining $L$ rows of the $2^d$-column sign matrix are mutually orthogonal, each with squared norm $2^d$. Its operator norm is $2^{d/2}$. The matrix correlation of any fixed rectangle is at most $2^d\sqrt L$. As in [IP §4](IP.md#4-communication-and-sequential-time), pointwise error $1/3$ requires correlation at least $2^d L/3$, whereas $b$ classical bits allow at most $2^b2^d\sqrt L$. In the quantum version the expected sign matrix has trace norm at most $4^b\sqrt{L2^d}$, by [the same product expansion](STREAM.md#3a-quantum-variant) with unequal dimensions. The resulting correlation is at most $4^b 2^d\sqrt L$. Both require $b=\Omega(\log L)=\Omega(n)$. The known spacer gives the sequential bounds.

For any real polynomial of degree $a$ on the binary digits, the restricted matrix has rank at most $\sum_{j=0}^a\binom nj$, since a monomial factors at the cut. Approximating every sign within $\epsilon<1$ requires rank at least $(1-\epsilon^2)L$ by the equal nonzero singular values. This forces $a=\Omega(n)$, with no bound on unpromised points. The polynomial method for queries is recalled in [IP §5](IP.md#5-polynomial-degree-and-arbitrary-probes).

The proof needs only the given finite switch rows and the cited Subspace Theorem as arithmetic inputs. It makes no time bound for arbitrary parallel arithmetic hardware, no average-case hardness assertion and no claim that the late case never descends.

## 6. Replay

Run `python3 -B space/check_cut.py` from the packet directory. Two fully specified two-by-two inner-product matrices use $h=1535$ and input lengths 12,312 for shortcuts and 12,293 for the ordinary clock. The replay checks the low parity words, common translation, both high words, all heights up to the claimed dates, and the distinction between the two clock conventions. A separate small search sees collisions at finite scales. The proof in §1 is asymptotic.
