# A ternary selection with one deleted dyadic cylinder per surviving word

**Proposed written theorem.** For the positive odd map $S$, a single ordered list of ternary residues at each depth determines a nested collection of dyadic classes. One update deletes **exactly one subcylinder from each class**, possibly the entire class. The survivors have exponentially small total density. The open estimate is at the *first positive representative*, where a single surviving integer would matter.

The partial permutation of [LEADING](LEADING.md) singles out a predecessor and [FILTERED](FILTERED.md) identifies the cost of moving through its graph. Here the choice of predecessor uses the full available trit depth. This avoids assuming that the smallest predecessor at each individual step gives the best arrival several steps later. The role of physical lifts is different from the lower-rank merges in [BOUNDARY_FAN](https://github.com/GettysburgResearch/collatz/blob/85dd712f/research/astra-critical-mass/BOUNDARY_FAN.md).

## From near misses to an exact test on one source per trit class

A gap word $w=(a_1,\ldots,a_h)$ is in **forward** order, $a_i\ge1$. Put
$$
 t(w)=\sum_i a_i,\qquad
 C(w)=\sum_{i=1}^h 3^{h-i} 2^{a_1+\cdots+a_{i-1}} .
$$
Appending a letter $a$ updates these two entries to $(t+a,3C+2^t)$. The word is legal at an odd positive endpoint $y$ if $2^t y\equiv C\bmod 3^h$. This depends only on the trit class $r=y\bmod 3^h$, necessarily a unit. The source $(2^t y-C)/3^h$ is positive and odd, and has exactly the prescribed valuations through date $h$. Indeed the congruence makes the last inverse $(2^{a_h}y-1)/3$ integral and positive odd, and the same argument applies successively.

At each unit $r$ choose the word minimizing the pair $(t,-C)$ in lexicographic order. A legal word exists since for every unit target, two of the first six candidate gaps give unit predecessors. In detail, the three candidates of the required parity advance their inverse inputs by $z\mapsto4z+1$ and hence run through all classes modulo 3. Distinct legal words cannot share both entries, by unique forward valuations from their common positive source at any fixed lift. Call the chosen word $w_h(r)$ and put $t_h(r)=t(w_h(r))$, $C_h(r)=C(w_h(r))$.

Take $H=3^h$ and let $y_r$ be the unique positive odd representative less than $2H$. Define
$$
       q_h(r)=\frac{2^{t_h(r)}y_r-C_h(r)}{H},\qquad
       b_h=\min_{r\ {\rm unit}} q_h(r).                                 \tag{1}
$$
Every $q_h(r)$ is odd and lies in $[1,2^{t_h(r)+1})$. The positive sources of this chosen word are precisely
$$
                q_h(r)+2^{t_h(r)+1}\mathbb N_0 .                            \tag{2}
$$
Classes for different words are disjoint. Denote the union by $B_h$. The chronological prefix of any chosen word is again chosen, since replacing it with a better prefix reaching the same intermediate state improves the final pair. This proves $B_{h+1}\subseteq B_h$ and $b_{h+1}\ge b_h$.

**Sufficient estimate for all of Collatz, open.** It suffices to prove
$$
                    b_h\ \ge\ \exp(2^{-20}h)
                     \qquad\text{for arbitrarily large } h.                \tag{3}
$$
This uses only the finite base through $2^{20}$, obtained for example by the direct descent loop in [PR 240](https://github.com/GettysburgResearch/collatz/blob/9bceead4/research/lichtman-sieve/check_survival.py). In general the constant $2^{-20}$ can be replaced by any positive number greater than $1/(3B)$ with a verified base through B.

Indeed take the least positive failure $m>B$, necessarily odd. Its entire positive orbit stays at least $m$. Let $y=S^h m$ and let $t$ be its actual clock. Then $t_h(y\bmod H)\le t$, and
$$
 b_h \le \frac{2^{t_h(y\bmod H)}y-C_h(y\bmod H)}{H}
       <\frac{2^t y}H
       =m\prod_{i<h}\left(1+\frac1{3 S^i m}\right)
       \le m\exp(h/(3m)).
$$
This works even after arbitrarily many turns of a cycle. For $h\le 2m$ the actual word must be the chosen one. A saving of one clock tick would give a source less than $m e^{2/3}/2<m$, and at equal clocks a strictly larger numerator would also give a smaller source. No positive source of $y$ can be below m.

**Unbounded paths.** If an escaping component of odd starts has minimum $m$, then $b_h$ is bounded, uniformly in $h$. Use the same inequality at $m$ and the uniform bound on the sum of reciprocal states on a simple path from [ENVELOPE](../coordinator/ENVELOPE.md). Thus just $b_h\to\infty$ excludes all escapes, without any cycle hypothesis or quantitative conjecture.

For comparison, counting the allowed prefixes alone gives
$$
 \frac{\#(B_h\cap[1,X])}{X/2}\ \longrightarrow\
 \sum_r 2^{-t_h(r)}
 \ \le\ (2/3)^h (5/4)^{\lfloor 5h/3\rfloor}
             +3^h\,2^{-\lfloor5h/3\rfloor}
 \qquad (X\to\infty).                                                     \tag{4}
$$
Here the second term counts at most $3^h$ chosen words above the cutoff. For the first use iid fair geometric gaps and Markov's inequality on $z^{\sum a_i}$ with $z=4/5$. This gives $(2/3)^h(5/4)^{\lfloor5h/3\rfloor}$ for words below the cutoff. Both terms decay exponentially. The bound uses no information on which positive representatives survive.
## The ordered list

The initial table is $(t_1(1),C_1(1))=(2,1)$, $(t_1(2),C_1(2))=(1,1)$. To go from depth h to depth $h+1$, form the periodic list
$$
    r_j=(4^j-1)/3\bmod H,\qquad
    P_j=\left(t_h(r_j)+2j,\,-3C_h(r_j)-2^{t_h(r_j)}\right)
                                                                          \tag{5}
$$
for all integers j. Negative powers use modular inversion before the exact division by three. Put $P_j=+\infty$ at nonunits. The $r_j$ run through all classes exactly once in a period H, because $v_3(4^k-1)=1+v_3(k)$ for $k>0$. This follows directly by cubing and using the geometric sum for powers prime to three. The **indices** in (5) are periodic while the finite keys satisfy $P_{j+H}=P_j+(2H,0)$.

Call j a record if $P_j<P_k$ for every $k>j$. Records repeat every H, and one period suffices to test them. For a unit $r_j$, set
$$
 d_h(r_j)=
 \begin{cases}
      j-j_0,&\text{j a record, with }j_0\text{ the preceding record},\\
      0,&\text{otherwise}.
 \end{cases}
$$
Then
$$
      \boxed{\quad
         w_h(r)\,a\text{ is chosen at depth }h+1
            \quad\Longleftrightarrow\quad 1\le a\le 2d_h(r).
       \quad}                                                               \tag{6}
$$
In particular each extension set is an initial interval of **even** length and $\sum_r d_h(r)=H$.

To prove this, pair the new targets $4^\ell$ and $2\cdot4^\ell$ modulo $3H$. They run through the units once as $\ell$ runs through a period. For $4^\ell$, the last letter must be $2(j-\ell)$ for some $j>\ell$, and for $2\cdot4^\ell$ it must be $2(j-\ell)-1$. Both give the same predecessor residue $r_j$. The candidates' keys at the new depth are exactly $P_j-(2\ell,0)$ or $P_j-(2\ell+1,0)$, respectively. Two different finite $P_j$ cannot tie, since choosing $\ell$ below both would yield different legal words with the same key. In both cases the winning j is the first record after $\ell$. A given record thus wins precisely for $j_0\le\ell<j$, proving (6). The proof gives a direct construction by scanning two periods backwards, in $O(3^h)$ arithmetic operations.

## Exact deletion

Write $q=q_h(r)$, $t=t_h(r)$, $y=y_r$ and $d=d_h(r)$. On (2) the actual endpoint after h gaps is $y+2H z$ for an input $q+2^{t+1}z$. By (6), this input is deleted at the next depth precisely when
$$
                   z\equiv-\frac{3y+1}{2}(3H)^{-1}\pmod {4^d}.                \tag{7}
$$
For $d=0$ this deletes the whole class. Otherwise it deletes exactly one subcylinder. The least lift in (2) for a surviving gap a is given by
$$
       z=\left[\left(2^{a-1}-(3y+1)/2\right)(3H)^{-1}\right]_{2^a},
$$
with brackets for the least nonnegative representative. In particular the least positive representative persists **unchanged** unless the deleted residue in (7) is zero.

This exhibits the missing arithmetic in (3). A small source at depth h must survive many consecutive zero-extension tests. Indeed if $q<2^j$ and $q\in B_h$ with $1\le j<h$, then q itself is the first representative of its class at every depth $j,\ldots,h$, since their moduli are at least $2^{j+1}$. The total measure in (4) does not control this exceptional extension.

## Replay

Run [front.py](front.py) with Python 3.11 or later. It checks the ordered construction up to depth 11, compares the direct clock minimization up to depth 8, and checks the exact subcylinder formulas through the transition from 10 to 11. Direct minimization need only test final letters through $4h+2$ in passing from h to $h+1$, by the elementary rule of taking a unit predecessor among the first four candidates at all but the first chronological step. The 39,366 words at depth 10 have 31,699 nonempty extension intervals, with maximal length 12. These are finite checks only.
