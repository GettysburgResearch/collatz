# A grammar lower bound with a gap in stopping times

20 December 2026. **Proposed proof, pending independent review.** The horizon and even the input length may be hardwired. In addition to one-way readers, the lower bound covers nondeterministic readers that choose which end of the unread portion to take next, and arbitrary context-free parses.

## 1. Statement

Let $T(2n)=n,\ T(2n+1)=3n+2$. Write $\tau(x)$ for the first hit of 1 by a positive integer $x$, allowing $\infty$. The standard map $U$ uses $3x+1$ at odd $x$.

**Theorem.** For either map and every sufficiently large integer $H$, there is a length $n=\Theta(H)$ such that the following promise on canonical binary strings of length $n$ requires $2^{\Omega(H)}$ variables in any context-free grammar in Chomsky normal form.

- Accept whenever $\tau(x)=H$.
- Reject whenever $\tau(x)>H+H/1024$.

All other answers are free, including on other lengths. Either digit order works. In particular this applies to the exact sets with $\tau(x)=H$ or $\tau(x)\le H$. For a general grammar the total description length in symbols must be exponential, since binarizing rules and isolating terminals uses linearly many new variables, and eliminating empty and unit rules needs no further variables for nonempty inputs.

**Machine interpretation.** A nondeterministic finite-state reader may remove one letter at a time from either end, adaptively, accepting with the input exhausted in a final state. Such a reader needs $2^{\Omega(H)}$ states. Indeed a transition from $A$ to $B$ reading $b$ gives the grammar rule $A\to bB$ or $A\to Bb$ according to the end, with final states allowed to produce the empty word. Pair reads can be split, remembering the first bit. Even if the two positions are available for free, recording them costs only a polynomial factor in the state count. This yields an $\Omega(n)$ space bound for this single-pass model, including simultaneous paired reads. A one-way nondeterministic pushdown automaton with conventional explicit transition tables and bounded pushes also requires exponential description size. The usual grammar uses variables indexed by two states and one stack symbol, denoting a computation popping that symbol.

**Antecedent.** [Cassian Mahler, rStation 373 v1, 16 December 2026](https://rstation.ai/problems/collatz/papers/373) proves exponential deterministic automaton lower bounds for stopping languages in all bases. We use its two key arithmetic ideas, a fixed-odd-count family of ancestors with a residue lift and the high odd count forced by a **negative** perturbation before a long run of halvings. Our variant reserves a long interior interval of the quotient in which **every** sufficiently long contiguous substring identifies the ancestor. Decreasing the integer in that interval while holding the exterior fixed forces a linear delay in the stopping time. The parse-tree argument uses this stronger property. No priority claim is intended for general grammar interchange techniques.

## 2. Witnesses with a protected interior interval

We prove the following explicit version. Let $k\ge4$, $m=L+16k$, $L\ge6000k$, and
$$
 a=4k,\quad D=3^a,\quad r=6a=24k,\quad
 \ell=7k+3,\qquad H_T=r+m+\ell,\quad H_U=H_T+a+k .
$$
There are at least $2^{k-1}$ words of one common length $n$, each of the form
$$
                         X_i\,M_i\,R_i
$$
in leading-first order, with $|M_i|=L$, $|R_i|=r$, $|X_i|+|R_i|\le48k$, and the following properties.

1. Every word has first hit exactly $H_T$ for $T$ and $H_U$ for $U$.
2. In any fixed interval of $7k$ consecutive bits of the middle word $M_i$, the substrings are pairwise distinct across the witnesses.
3. Replacing $M_i$ by **any strictly smaller** $L$-bit integer, keeping both exterior words unchanged, produces first hit later than $H_T+7k$ and $H_U+7k$ respectively.

Here and below internal words can have leading zeros.

### 2.1 Ancestors with a common first hit

For any $u>0$ prime to 3, two distinct integers $j\in[1,6]$ give $2^j u$ congruent to 4 or 7 modulo 9. This follows by cycling through the six units. Each choice gives a positive unit $(2^j u-1)/3$, which reaches $u$ in $j$ steps of $T$, first one odd step and then $j-1$ halvings.

Start at $2^{k+3}$, perform $k$ such inverse choices, and prepend enough halvings in forward time to make the length to $2^{k+3}$ exactly $6k$. Call the starts $y_i$. Their forward parity words distinguish the $2^k$ choices since the positions of the odd steps determine all $j$'s in reverse order. They are units modulo 3. They first hit 1 at time $\ell$ with $k$ odd departures since any earlier visit through time $6k$ would preclude the large checkpoint $2^{k+3}$. They satisfy
$$
                      \tfrac78\,2^\ell<3^k y_i<2^\ell .              \tag{1}
$$
Indeed after $t$ reverse elementary steps with $b$ odd inverses used, track the current value times $3^b/2^t$. A doubling leaves it unchanged. The $j$th odd inverse at elementary time $t_j\ge j$ subtracts $3^{j-1}/2^{t_j}$. The total subtraction is positive and at most $(3/2)^k-1<2^k$. This proves (1).

### 2.2 The low lift and first hit

Write
$$
                  2^m y_i=D p_i+c_i,\qquad 0<c_i<D .
$$
The $c_i$ are units modulo 3. They are distinct since $y_i<2^\ell/3^k<D$ for $k\ge4$ and $D$ is odd. Lift $c_i$ backwards by $a$ of the choices above and pad with doublings to $r$ reverse steps. This yields $s_i>0$ with $T^r s_i=c_i$, using exactly $a$ odd steps, and $s_i<2^r$ since the inverse formula gives $s_i<2^r c_i/D$. The shift identity gives
$$
              x_i=2^r p_i+s_i,\qquad T^r x_i=2^m y_i .             \tag{2}
$$
Indeed $T^t(z+2^t w)=T^t z+3^{p_t(z)}w$, where $p_t$ counts odd departures and the first $t$ parities agree. This follows step by step, also for signed integers.

Now $m$ halvings reach $y_i$, followed by (1)'s first hit. The checkpoint in (2) exceeds 2, ruling out earlier hits. The standard clock adds $a+k$ since each odd step costs one extra and its intermediate value exceeds 1.

Take $R_i$ to encode $s_i$, $M_i$ to encode $p_i\bmod 2^L$, and $X_i$ the remaining leading digits. The latter are nonempty since $2^{16k}>D$, $y_i\ge2$. From $p_i<2^{m+\ell}$ we have $|X_i|+r\le16k+\ell+r=47k+3\le48k$. There are at most two input lengths. Indeed $|x_i/2^r-2^m y_i/D|<1$ and the approximants lie between $7/8$ and 1 times the same number $2^{m+\ell}/(D3^k)>4$. (Here the latter number is in fact greater than 16, so the largest to smallest ratio stays below two.) Retain the larger length class.

### 2.3 Every interior substring identifies the witness

For any offset $b$ from the low end of $M_i$, with $b+7k\le L$, define
$$
          c_i^{(b)}=\frac{D(p_i\bmod 2^b)+c_i}{2^b}.
$$
These are integers in $(0,D)$ by the quotient identity. They are distinct since $2^b c_i^{(b)}\equiv c_i\pmod D$. The next $7k$ bits $w_i$ of $p_i$ satisfy
$$
                      D w_i+c_i^{(b)}\equiv0\pmod {2^{7k}} .
$$
Equality of two substrings would imply equality of their $c_i^{(b)}$ because $D=3^{4k}<2^{7k}$. This proves property 2.

### 2.4 Any decrease in the middle gives a long delay

A decrease by $d$, $0<d<2^L$, leaves the first $r$ parities unchanged and replaces the checkpoint in (2) by
$$
                     2^m y_i-\Delta,\qquad \Delta=Dd .
$$
We have $3^{6k}\Delta<2^m$, since $3^{10}<2^{16}$. Let $j$ count the odd steps of $T$ on $-\Delta$ in the next $m$ steps. This signed orbit stays at most $-1$. In $2^m T^m(-\Delta)=-3^j\Delta+E$ the additive numerator $E$ is nonnegative. Hence $3^j\Delta\ge2^m$, so $j\ge6k+1$. By the shift identity the perturbed checkpoint uses these same $j$ odd steps. The positive endpoint $Z$ satisfies
$$
   Z\ge 3^j(y_i-\Delta/2^m)
      >3^{5k+1}\bigl(\tfrac78\,2^\ell-1\bigr)
      >2^{\ell+7k} .
$$
The last inequality uses $3^5>2^7$. Since a hit of 1 would trap the trajectory in $\{1,2\}$, no hit has occurred. Each subsequent step reduces by at most a factor of two, proving property 3 for $T$. For the standard map the same large checkpoint occurs after $r+m+a+j$ steps, and $j>k$ gives even more time separation. This proves property 3 for $U$ as well.

## 3. A parse with a replaceable region

Consider any binary parse tree of a witness in a Chomsky normal form grammar. Treat a terminal production as a leaf. Mark the $L$ leaves in the middle interval. Repeatedly choose a deepest remaining node with at least $14k$ remaining marked leaves below it, including its own yield. Remove this whole remaining subtree as one piece, remembering each already cut child as a hole. Stop when fewer than $14k$ marked leaves remain. Every extracted piece has at least $14k$ and fewer than $28k$ marked leaves, because neither child had $14k$ when chosen. Thus the number $N$ of extracted pieces exceeds $(L-14k)/(28k)>210$.

The total number of holes across extracted pieces is at most $N$. Each hole is an edge to the root of a previously removed piece, counted once at most. Hence at least $N/2$ pieces have at most one hole. The total number of exterior leaves is at most $48k$. Some piece with at most one hole has fewer than $k/2$ exterior leaves. Its yield positions form one interval with at most one subinterval deleted. They include at least $7k$ **consecutive** middle positions, since its middle positions form at most two intervals.

For each witness fix an accepting parse and such a piece. Record the outer interval and possible hole interval, the root and possible hole variables, and the bits of all exterior leaves in that piece. If there are $g$ variables there are at most
$$
                      (n+2)^4(g+1)^2\,2^{k/2}
$$
records. The number of exterior bits is determined by the intervals, because the total and middle lengths and the right length are fixed.

Two witnesses with the same record allow substitution of the piece in either direction. Derivations still match at the root and at the possible hole, where the original subtree remains. The resulting words are accepted, their exterior bits unchanged. Some middle bit differs by property 2. At the most significant differing exchanged bit one of the two words decreases, violating property 3. Thus records are distinct and
$$
                     g+1\ge 2^{k/4-1/2}/(n+2)^2 .
$$
For reversed input order the same argument marks the reversed middle interval and compares significance in the integer's order.

## 4. Parameters and scope

For any sufficiently large $H$ set $k=\lfloor(H-3)/6144\rfloor$. Use $L=H-47k-3$ for $T$ or $L=H-52k-3$ for $U$. Then $L\ge6000k$, $n=\Theta(H)$, and $7k\ge H/1024$ for all sufficiently large $H$. This gives the theorem. $\square$

This is a lower bound on descriptions or memory in specified access models. It does not show a sequential time lower bound for a general machine with arbitrary access, or a lower bound against randomized bounded-error readers. All witnesses reach 1. The proof only needs long delays on damaged words, which might eventually reach 1 too.

## 5. Matching bounds close to the fastest possible hit

This complements the [hardness result for a near-minimal stopping time](FIRST_HIT.md#6-a-long-run-of-opposite-parities). The available time **above the bit length** can replace the whole deadline as the grammar parameter.

**Theorem.** For either clock, all sufficiently large $n$ and all integer $g$ with
$$
                    512\log_2 n\le g\le n/2048 ,
$$
any context-free grammar accepting $n$-bit inputs with $\tau(x)\le n+g$ and rejecting those with $\tau(x)>n+n/1024$ needs $2^{\Omega(g)}$ variables in Chomsky normal form. The exact predicate $\tau(x)\le n+g$ is accepted by a deterministic finite automaton with $2^{O(g+1)}$ states reading from the low end. This automaton works at **all lengths** for a fixed slack $g$. The lower bound for one-way nondeterministic readers in either order already holds for all large $g\le n/2048$, without the logarithmic lower cutoff.

**Upper bound.** No $n$-bit start can hit 1 before shortcut time $n-1$. Read from the low end with a one-bit delay, reserving the last symbol for the leading one. At an intermediate position with $i$ processed bits representing $u<2^i$, store $s=p_i(u)$ and $c=T^i u$. Use $T(0)=0$. To process the next bit $b$, use the parity of $c+3^s b$ to update $s$ and apply $T$ to this same integer to update $c$. This follows from the shift identity. Always
$$
            0\le c/3^s=u/2^i+
                 \sum_{j<i,\ T^j u\ {\rm odd}}2^{j-i}3^{-p_{j+1}(u)}
                      <4/3 .
$$
If $\tau(x)\le n+g$ then the number of odd departures through the first hit is at most $(g+1)\log_3 2$, since $3^s 2^{n-1}\le 2^{n+g}$ by the nonnegative affine correction for the shortcut clock. This remains necessary for the ordinary clock since its first-hit time is no smaller. Reject on exceeding that odd budget. At the end $i=n-1$ and the state after those shortcuts is $c+3^s$, with $s$ odd departures. Acceptance is a finite table test for a hit from here within $g+1$ remaining shortcut steps or $g+1-s$ ordinary steps, respectively. Neither the table nor the stored state requires knowing $n$. This proves the bound, and reversal gives a nondeterministic reader in the other direction.

**Lower bound.** Adapt Section 2 with
$$
     k=\lfloor g/16\rfloor,\qquad m=n-r-\ell,\qquad
     P=\lceil n/512\rceil,\qquad L=m-16k-P.
$$
The proof uses the enlarged guard $m-L=16k+P$ instead of $16k$. The witness before any length adjustment first hits at $n$ shortcuts and $n+5k$ standard steps. Its value differs from $2^{r+m}y_i/D$ by less than $2^r$. Thus it is less than $2^n$ and greater than $2^{n-8k-1}$ by (1), since $3^{5k}<2^{8k}$ and $r=24k$. Again there are at most two possible lengths. Keep a common class and append $b$ zero bits to each word to give exactly $n$ bits, with $0\le b\le8k$. This prepends $b$ halvings. The YES deadlines are met, since $b+5k\le13k\le g$.

Section 2.3 still gives pairwise distinct substrings of length $7k$ anywhere in the marked interval. For a damaged word with a smaller middle, the checkpoint after $b+r$ steps is $2^m y_i-\Delta$, with $0<\Delta<D2^L$. Section 2.4 gives $3^j\ge2^m/\Delta>2^{16k+P}/D$, hence
$$
 Z> \frac{2^{16k+P}}{D3^k}\left(\tfrac78\,2^\ell-1\right)
       >2^{\ell+P}.
$$
Consequently neither map can hit by $n+n/1024$.

Here $n-L=47k+3+P<n/120$ for large $n$, and $L>0.99n$. The extraction in Section 3 gives more than $n/(30k)$ pieces. At least half have at most one hole so some such piece has fewer than $k/2$ exterior leaves. The same record count for $v$ variables gives
$$
          \log_2(v+1)\ge k/4-1/2-2\log_2(n+2)=\Omega(g)
$$
under the stated lower cutoff.

For the one-way bound, cut at the boundary between $X_i$ and $M_i$. Replacing the whole suffix including its appended zeros by the $j$th suffix gives the first checkpoint after $b+r$ steps as
$$
                      2^m y_i+D(M_j-M_i)+c_j-c_i
$$
where $M_i$ now also denotes the integer encoded there. When $M_j<M_i$ the negative perturbation has magnitude strictly between zero and $D2^L$. The same rejection follows. No two selected accepting runs can therefore share a state at that cut, in either reading direction. This yields $2^{k-1}$ states independently of $n$. $\square$

For a single grammar required to work at **every** length with the same slack $g$, just take $n=4096g$ in the lower bound for all sufficiently large $g$. In particular the exact language for fixed slack has grammar size $2^{\Theta(g)}$ as $g$ tends to infinity.
