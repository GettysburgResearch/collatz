# Many disjoint digit blocks in one ordinary Collatz decision

**PROPOSED.** This argument uses the classical $p$-adic Subspace Theorem. It needs no unproved Collatz assertion, rank comparison or uniform advice generator. It extends the two-party programming and Diophantine ideas in [IP][I] and [CUT][C] of PR 248 to any fixed number of separate contiguous blocks. The key step is §3, which lets an earlier player's contribution pass through each later player's whole block without changing the prescribed parities there.

Use $T(2v)=v,\ T(2v+1)=3v+2$ on positive integers. On inputs of binary length $n$ put
$$
  F_n(X)=T^n(X)\bmod 2,\qquad
  G_n(X)=[T^i(X)<X\text{ for at least one }1\le i\le n].
$$
For any fixed $r\ge2$ and all sufficiently large $n$, each of these functions admits a partition into $r$ contiguous digit blocks of lengths $\Theta_r(n)$ with the following properties. The partitions may differ between the functions.

* There is a product distribution on the blocks for which the discrepancy of the sign against products of arbitrary complex functions of modulus at most one, each missing one block, is $2^{-\Omega_r(n)}$. The leading digit is always one.
* The randomized number-on-the-forehead communication cost with bounded error is $\Omega_r(n)$ bits. Each player sees **all but one** of the blocks, a different block missing per player.
* Regard a Boolean prediction table on the blocks as a multilinear tensor over $\mathbb F_2$ by indexing the basis in each space by the possible words in that block. Matching the decision with probability at least $1/2+\epsilon$ on the product distribution, for any fixed $\epsilon>0$, requires analytic rank $\Omega_r(n)$. This includes the exact table. The distribution need not be uniform on all $n$-bit integers.

The threshold on $n$ is ineffective here. The results concern communication and a tensor representation, not the unrestricted size or depth of Boolean circuits.

## 1. A local additive program for generalized inner product

For $x_i\in\{0,1\}^d$ put
$$
     b(x)=\bigoplus_{j=1}^d\prod_{i=1}^r x_{i,j}.
$$
Use [Stérin's rows][T] with offsets $(d_0,\ldots,d_4)=(0,1,3,7,10)$, radix $B=2^{59}$, and $A=3^{34}$. For the three permutations in the table,
$$
  T^{59}(R_g+d_i+Bv)=W_g+d_{g(i)}+Av
$$
with 34 odd departures, for every integer shift giving positive input. The fifteen unshifted checks are included in [the replay](blocks.py). In each step an even input difference is multiplied by one or three and halved, proving the lift.

| $g$ | $R_g$ | $W_g$ |
|---|---:|---:|
| identity | 481830689072578523 | 13939505713147609 |
| $(012)$ | 186625194282217882 | 5399122598275177 |
| $(01234)$ | 183098079513016552 | 5297082114779110 |

One can compute the AND of $r$ bits by a word of length $l_r$ depending only on $r$, ending either at the identity or the double transposition $(01)(23)$, with each letter chosen by one player. Here is a direct construction. Write $c=(012)$. The three nonidentity double transpositions fixing 4 form, with identity, a Klein four-group. Conjugating by $c$ cycles its three nonidentity elements. If $U$ is either identity or one of these elements $h$, append the next input bit $a$ by replacing the word by
$$
                   U\ c^a\ U\ c^{-a}
$$
in chronological order. The result is identity unless both tests pass. On success it is the product of $h$ and one of the other two elements, hence the third. This transformation permutes the three choices of $h$. Choose the base $h$ to end at $(01)(23)$ after $r-1$ such operations. Each base element has a fixed word in the generators in the table, as can be checked by enumeration. Use identity padding on the false branch, and implement $c^{-1}=c^2$. Thus no branch changes the length.

Concatenate for $d$ coordinates, with extra identities to any desired $m\ge l_r d$ letters. Starting in state 0 the terminal offset is $b(x)$. For any $p\ge1$ let $h=59m+p$ and choose a constant terminal anchor $a$ modulo $2^p$. Writing $J=B/A$ in the dyadic residue ring, the initial anchor required modulo $2^h$ is
$$
            J^m a+\sum_{j=1}^m J^{j-1}(R_{g_j}-J W_{g_j})
                      =\sum_{i=1}^r f_i(x_i)\pmod {2^h}.          \tag{1}
$$
Indeed work backwards by one letter at a time, losing 59 bits of precision per forward row. Each summand is a function of a single input string or constant. Distribute constants arbitrarily among the $f_i$. The resulting endpoint is $a+b(x)\bmod 2^p$.

## 2. A block loaded after an arbitrary odd slope

Fix $\lambda=\log_2 3$, a small constant $0<\delta<1/2$ and a constant $C>2$. Let $H$ grow, $D$ be the largest even integer at most $(1-\delta)H$, and $u=D/2$. Suppose
$$
                     2H\le s\lambda\le CH .
$$
For all large $H$, there are no two nonzero integers $v,c$ with
$$
   |v|\le 2^D,\quad |c|\le 2^{D+1},\qquad
                2^{D+H}\mid3^s v+c.                             \tag{2}
$$
In fact apply the [$p$-adic Subspace Theorem, Theorem 11.1.2][E], to $(U,V)=(3^s v,c)$. Use the coordinate forms at infinity and at 3, and $U+V,V$ at 2. The product of local absolute values is at most
$$
       3^s|vc|\,3^{-s}2^{-D-H}\le2^{1-\delta H}.
$$
This is bounded by a negative fixed power of the maximum norm, since the norm is at most $2^{(C+2)H}$. Thus the points lie on finitely many rational lines, incompatible with $V\ne0$ and $|U/V|\ge 2^{2H-D-1}$ tending to infinity.

At the start of the block, suppose the state has fixed part $a$ plus $3^{s-u}z$, where $0\le z<2^D$ is the block to be written. Use a nonnegative $a$, allowing zero or taking positive lifts. Let $w$ be any word of length $D$ with $u$ ones and with at least as many ones as zeros in each prefix. Since $3^{s-u}$ is odd, there is a unique $z_w$ in the range realizing this parity word, by the parity bijection. At the end we have
$$
  2^D r_w=3^u a+3^s z_w+C(w),\qquad
   C(w)=\sum_{j:w_j=1}2^j 3^{\#\{k>j:w_k=1\}},
$$
where $j$ is zero-based. The $i$-th one from the right has at least $2i-1$ letters following it because each suffix has at most half ones. Therefore
$$
   0<C(w)/2^D\le\sum_{i=1}^{u}3^{i-1}/2^{2i}<1 .
$$
The constants are distinct by reduction modulo $2^D$ and the parity bijection. If two distinct $r_w$ agree modulo $2^H$, their difference gives (2). Thus the reachable set $\mathcal R$ of residues modulo $2^H$ has size at least
$$
              \binom{D}{u}/(u+1)\ \ge\ 2^D/(D+1)^2 .             \tag{3}
$$
The conclusion is uniform in the baseline $a$, and $s$ here is the **cumulative** number of odd steps. No reset of the odd slope was assumed.

## 3. Consecutive independent blocks

Plan an initial fixed prefix of length $k_0$ followed by $r-1$ such variable blocks, then an unrestricted last block. Determine the variable lengths backwards. Put $H_{r-1}=h$ and for $i=r-1,\ldots,1$ choose $D_i$ as in §2 with $H=H_i$. Set
$$
            H_{i-1}=H_i+D_i,\qquad
            L_i=H_i-h=\sum_{j>i}^{r-1}D_j .
$$
Thus $H_0\le 2^{r-1}h$. Write $s_i$ for the cumulative count after block $i$. We choose $k_0$ and the initial word below so that all $s_i$ satisfy §2. Let $q_i$ denote the sum of the counts of the **later variable** blocks, so $q_i=\sum_{j>i}^{r-1}D_j/2$.

Inductively, after block $i$ and before adding unread high digits, arrange the state modulo $2^{H_i}$ to be
$$
        c_i+2^{L_i}3^{-q_i}\sum_{j\le i}f_j(x_j).                 \tag{4}
$$
Here $c_i$ is a constant common to the retained Cartesian product of inputs. At the initial cut use the actual fixed state as $c_0$ and an empty sum. At entry to block $i$, $L_{i-1}=D_i+L_i$, so the previously encoded term is invisible throughout its $D_i$ parity tests. A digit block $z$ in the launch adds $3^{s_{i-1}}z$ at entry. Compute its response on the fixed representative $c_{i-1}$ alone. The prior encoded term is multiplied by $3^{D_i/2}/2^{D_i}$, exactly the change needed in (4). Any ambiguity by a multiple of $2^{H_{i-1}}$ is harmless after this operation. In particular the chosen block depends on $x_i$ alone.

Choose $c_i$ by averaging over translations modulo $2^{H_i}$. The fraction of strings $x_i$ with
$$
             c_i+2^{L_i}3^{-q_i}f_i(x_i)\in\mathcal R_i
$$
is at least $|\mathcal R_i|/2^{H_i}$ for some choice. For each such string write a corresponding block. Fix this translation before processing the next group. The last unrestricted group then writes
$$
          z_r=3^{-s_{r-1}}\big(f_r(x_r)-c_{r-1}\big)\pmod{2^h},
$$
which gives (1) at the end of the variable blocks. The initial fixed digits can be included with the first party. The restriction to the retained input strings has product measure at least
$$
                  2^{-\delta\sum_{i=1}^{r-1} H_i-O_r(\log h)}     \tag{5}
$$
under independent uniform strings. The loss exponent can be made as small a multiple of $h$ as desired for each fixed $r$.

## 4. Exact deadlines

**Prediction.** Take $t=n-6$ and $m=\lfloor n/(59\cdot16\cdot 2^r)\rfloor$, $p=1$, $h=59m+1$, $d=\lfloor m/l_r\rfloor$. Use $a=0$ in (1). Set $k_0=t-59m-\sum_i D_i=t+1-H_0$. Take an initial word with $\lfloor k_0/2\rfloor$ ones followed by zeros, using its canonical low lift. Since $H_0\le n/32+O_r(1)$, all $s_i\lambda$ lie between $2H_i$ and $C_rH_i$ for an appropriate fixed $C_r$. The construction produces a $(t+1)$-bit residue $Z$ with $T^t(Z)\bmod2=b(x)$, including arbitrary higher lifts. We need the input length to agree with the clock.

Use the six-step prefix from [Stérin][S], retaining independence of blocks as follows. Put $U=2^t$. Lift $Z$ to the least $Y\ge 9U/2$ in its class modulo $2U$, adding another $2U$ if necessary to avoid a multiple of three. Thus $9U/2\le Y<9U$. Write $Y=9v+c$. For $c=1,2,4,5,7,8$ take $r_c=4,8,24,34,49,48$ respectively. Then $X=64v+r_c$ has length $n$ and $T^6X=Y$.

To see that this remains a Cartesian encoding, first pigeonhole each local block to one fixed residue modulo 9. In the highest block also fix its top two bits. This costs only a constant factor depending on $r$. The lift $Y=Z+2Uj$ now has a fixed $j$ since the threshold for the first lift depends on whether $Z<U/2$. The remainder $c$ is fixed too. In long division by nine from high digits to low, the incoming remainder at each block boundary is determined by the fixed residues already imposed and by $j$. Hence the output quotient digits of each block depend only on its own block. Leading zeros of the quotient can be removed in the highest block and $r_c$ adjoined to the lowest. This gives $r$ disjoint contiguous blocks of lengths $\Theta_r(n)$ and $F_n(X)=b(x)$.

**First descent.** Take $S$ among $\lfloor(n-1)/\lambda\rfloor$ and the preceding two integers such that $0<\{\lambda S\}\le1/2$. This is possible because each decrement adds $2-\lambda$ modulo one, between $0.41$ and $0.42$, and $\lambda$ is irrational. Set
$$
 t=\lfloor\lambda S\rfloor+1,\qquad R=3^S/2^t,\qquad
 h=\lfloor n/(16\cdot 2^r)\rfloor,\quad
 m=\lfloor h/118\rfloor,\quad d=\lfloor m/l_r\rfloor,\quad p=h-59m .
$$
Then $1\le n-t\le 5$, $1/2<R\le 1/\sqrt2$, and $p\ge h/2$. Use $a=-1$ in (1). Choose $k_0=t-H_0$ and the initial word $1^{s_0}0^{k_0-s_0}$ with
$$
                       s_0=S-34m-\sum_i D_i/2 .
$$
Both runs have positive linear lengths for large $n$, and $s_i\lambda$ satisfy §2 since $H_0\le n/32$. The last block can use its low $h$ bits freely and set the highest digit of the full launch to 1, with any intervening digits zero. The variable blocks have fixed counts and finish at time $t-h$. At that time the multiplier (product of all branch slopes so far) is
$$
             R\,2^h/3^{34m}>1.
$$
Inside each variable block the multiplier is at least its end value because every suffix has at most half ones. Each whole variable block contracts, so the end of the last one is the minimum over these blocks. The opening run of ones increases the multiplier and the subsequent zeros decrease it to a value still above one. Thus no positive date through this time gives a drop.

The program letters also contract, since $3^{34}<2^{59}$. At their end the multiplier is $R2^p$, and throughout the program it is at least $R2^{p-25}$ since a partial letter contains at most 25 halvings. We are now at time $t-p$, with state congruent to $-1+b(x)$ modulo $2^p$. When $b=1$ the next $p$ branches are even. Through the first $p-1$ of these the multiplier is at least $2R>1$. At time $t$, the actual height divided by $X$ lies in
$$
             [R,\ R+(3/2)^t/X)\subset(1/2,4/5)
$$
for large $n$, by the affine correction bound $(3/2)^t-1$. When $b=0$, the next $p$ prescribed branches are odd, giving multiplier $R3^p$ at $t$. Even $n-t$ more halvings cannot give a drop through $n$. Consequently $G_n(X)=b(x)$ with an exponential height gap on the no side. The other blocks of $X$ are unaffected by the choice of top digit.

## 5. Discrepancy and analytic rank

For the uniform independent strings, the standard [Babai–Nisan–Szegedy argument][B] gives
$$
 \left|\mathbb E(-1)^{b(x)}\prod_i g_i(x_{-i})\right|
     \le (1-2^{1-r})^{d/2^r}=2^{-\alpha_r d}
$$
whenever $|g_i|\le1$. Indeed apply Cauchy–Schwarz in the other variables to remove $g_i$ and introduce two copies of variable $i$, once per variable. The last exponent over $\mathbb F_2$ is the sum over coordinates of the product of all $r$ differences of the paired bits. Its mean sign is $(1-2^{1-r})^d$. Thus $\alpha_r>0$.

Multiply by the indicators restricting each $x_i$ to its retained subset, absorbing each indicator into any factor other than $i$. Divide by the product probability of the restrictions. Since $d=\Theta_r(h)$, choose the fixed $\delta>0$ small enough that the loss in (5), including any constant-factor pigeonholing, costs at most $\alpha_r d/2$ bits for all large $n$. The remaining discrepancy is at most $2^{-\alpha_r d/2}$. Pushing the independent laws forward by the individual block maps preserves this estimate, since each missing-block test pulls back to a missing-variable test. Local maps need not be injective.

A deterministic protocol with $c$ bits has at most $2^c$ transcript leaves, each a product of missing-block indicators. Include a final bit announcing the result if needed. Its correlation is at most $2^c$ times the discrepancy. Averaging over coins gives the same bound for randomized protocols, proving linear cost for any fixed advantage.

For the last assertion write $\mathcal B$ for the multilinear extension of a proposed predictor table using basis inputs $v_1,\ldots,v_r$ indexed by individual digit blocks. Let $Y_i$ be independent uniform vectors in the full spaces over $\mathbb F_2$. Put $\beta=\mathbb E(-1)^{\mathcal B(Y)}$, which is positive by averaging the last variable and allowing the first one to be zero. The analytic rank is $-\log_2\beta$. Expanding $\mathcal B(v+Y)$ by multilinearity gives the identity
$$
 (-1)^{\mathcal B(v)}
    =\beta^{-1}\mathbb E_Y\prod_{S\subsetneq[r]}
             (-1)^{\mathcal B(v_S,Y_{S^c})}.                    \tag{6}
$$
Each factor on the right misses a block, so the correlation of this sign with the true answer is at most $\beta^{-1}2^{-\alpha_r d/2}$. Advantage $\epsilon$ therefore requires analytic rank at least $\alpha_r d/2+\log_2(2\epsilon)$. This last argument uses no analytic-to-partition rank comparison.

## 6. External information

The same product law forces $\Omega_r(n)$ external information in a public blackboard protocol with fixed advantage, even with independent private coins. Use [INFORMATION §2](rankwork/INFORMATION.md), which is elementary and independent of the convergence claims there. For the expected sign of any public answer, replace each transcript likelihood ratio by the cap at log height $K$. The expectation of the absolute error is at most $(I+1/e)/K$, where $I$ is mutual information between the block tuple and the transcript conditional on the public coins, in natural units. The correlation of the capped answer with the correct sign is at most $e^K2^{-\alpha_r d/2}$ by the Fourier integral of that note and the complex form of §5. Take $K=\alpha_r d(\ln 2)/4$. A fixed advantage now gives the claimed bound. This argument permits unbounded transcript length. It even permits a final decoder with the view of one fixed player in addition to the public transcript. At fixed coins and transcript, absorb the decoder's bounded sign into the product factor which omits that player's hidden block. Thus for $o(n)$ external information, the posterior probability of the decision bit given the public history and that player's visible blocks tends to $1/2$ in mean absolute deviation.

## Replay scope

[blocks.py](blocks.py) checks the fixed instruction rows, the controlled word for several party counts, the independent carry calculation through small consecutive blocks, and the deadline wrappers. It cannot check the ineffective onset of (2) or the asymptotic estimates. The proof keeps $r$ fixed throughout.

[C]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/space/CUT.md
[I]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/space/IP.md
[T]: https://tristan.st/computing_with_collatz/a5-constants.txt
[S]: https://tristan.st/computing_with_collatz_2/collatz_logspace.pdf
[E]: https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf
[B]: https://www.cs.toronto.edu/~toni/Courses/CommComplexity/Papers/adi-book.pdf
