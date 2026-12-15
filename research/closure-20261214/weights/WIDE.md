# Many ordinary inputs with no choice of row for a long time

**PROPOSED theorem with a finite arithmetic check.** Use the binary matrix $K$ of [START §2](../START.md) and also its compression in [LEADING](../algebra/LEADING.md). For every sufficiently large $X$ there are at least $X^{0.53}$ ordinary indices $r_0\equiv2\bmod6$ in $[X,2X)$ such that for
$$
                     H=\left\lfloor
                       \frac{\lfloor\log_2 X\rfloor-3}{200}
                        \right\rfloor
$$
there are rows $r_i\equiv2\bmod6$ satisfying
$$
 \boxed{\qquad K(r_i)=\{r_{i+1}\},\qquad
                 r_{i+1}>\frac98 r_i\qquad(0\le i<H).\qquad}      \tag{1}
$$
The same identities hold in the compressed coordinates. Every surviving row minus one is on **the same actual positive trajectory** as $r_0-1$. There is no cancellation to exploit in any nonzero polynomial in $K$ of degree at most $H$ applied at such a row. Every surviving term is at least $r_0$. Pruning below the initial row changes nothing for this duration.

The obstruction is already known on special families in START, [DETOUR](../coordinator/DETOUR.md) and [LEADING](../algebra/LEADING.md). Here entire stretches of **variable** odd runs work, even after all large inverse grades and all intervening terms of the original rows have been checked. [SEPARATED](../algebra/SEPARATED.md) treats these runs from the perspective of fastest paths. [RIGID](RIGID.md) shows their relevance to the minimizing date sequence. A key step here is counting the negative-tree matches compatible with those runs, including matches extending **beyond the available ordinary input bits**. This does not construct a fixed positive integer with an infinite such path. That remains **OPEN**.

## 1. Negative-tree matches

Use $T(2x)=x,\ T(2x+1)=3x+2$ and the negative-magnitude map $S_-$ of [BRANCH](BRANCH.md). Put $P_j=\{m\ge1:\ m\text{ first reaches }1\text{ under }S_-\text{ with }j\text{ even departures}\}$. Reversing the steps gives $m\le2^j$ since only an even inversion increases magnitude. Call a binary word separated if it contains neither $00$ nor $010$. Its zeros are at least three positions apart.

Suppose $m\in P_j$ has separated first $s$ parities, where $1\le s\le j$. Write $q_i$ for the number of odd departures before time $i$ and $q=q_s$. Then
$$
                        m\le10+2^j(2/3)^q.                        \tag{2}
$$
Indeed the negative affine formula reads
$$
      m=\frac{2^s}{3^q} S_-^s m+
         \sum_{\substack{i<s\\S_-^i m\ {\rm odd}}}
                                  \frac{2^i}{3^{q_{i+1}}}.
$$
The integer on the right has $j-s+q$ even departures remaining to first hit, so is at most $2^{j-s+q}$. The sum equals
$$
                  1-\frac{2^s}{3^q}
                      +\sum_{\substack{i<s\\S_-^i m\ {\rm even}}}
                                             \frac{2^i}{3^{q_i}}
$$
by telescoping. In the latter sum the first term is at most one and successive terms have ratio at most $8/9$. This proves (2).

For $j\ge3$ forbid as factors the separated length-$j$ parity words of the $m\in P_j$. Denote their number by $f_j$. We use
$$
 \begin{split}
   f_j&=0\quad(3\le j\le60),\\
   f_j&\le S_{\operatorname{bits}(B_j)}\quad(j>60),\qquad
   B_j=\min\{2^j,\lfloor10+2^j(2/3)^{\lfloor 2j/3\rfloor}\rfloor\}.
 \end{split}                                                       \tag{3}
$$
Here $\operatorname{bits}(m)=1+\lfloor\log_2 m\rfloor$ and $S_l$ counts separated words of length $l$. Indeed $q\ge\lfloor 2j/3\rfloor$ for $s=j$, so $m\le B_j$. For $j>60$ its bit length is at most $j$. At length $\operatorname{bits}(B_j)$ the parity dictionary for $S_-$ is a bijection on residue classes, by the odd numerator multiplier. This proves the second bound.

The first line of (3) is a finite check, reproduced in [check_wide.py](check_wide.py). The program divides $3\le j\le60$ into grade intervals $[l,h]$ with $\max_{l\le j\le h} B_j\le2^l$. It generates only the separated prefixes of length $l$ by the parity dictionary. Lifting an $i$-bit input by $2^i$ adds $3^{q_i}$ at time $i$, so both lifts are explicit. The omitted representative $2^l$ begins with $00$. Every candidate is tested up to first hit or until its value exceeds $2^{h-e}$ with $e$ even steps already spent. The latter case cannot reach one within the permitted budget. Odd steps strictly increase above one, so this test terminates. The eight intervals together require 1,388,360 candidate checks after prefix filtering. This establishes only the displayed finite range.

## 2. Retaining exponentially many words

We give the numerical margins so the cost of avoiding **every** forbidden factor can be checked. Write
$$
           a=1.4655,\qquad b=1.47,\qquad \lambda=1.45.
$$
A separated word has state $0,1,2$ given by the number of trailing ones capped at two, allowing zeros only from state 2. Put weights $1,a,a^2$ on the states. The sum of weights of possible next states is at least $a$ times the present weight, since $1+a^2>a^3$. Similarly with $b$ the inequality reverses, giving $S_j\le b^{j+2}$. Explicitly $S_0,S_1,S_2=1,2,3$ and $S_j=S_{j-1}+S_{j-3}$ thereafter.

We start in state 1, so the first symbol is forced to be one. Write $W_n$ for the sum of terminal weights over length-$n$ words starting in this state and containing no forbidden factor. Then $W_0=a$ and
$$
             W_n\ge a W_{n-1}-a^2\sum_{j=3}^n f_j W_{n-j}.
$$
Indeed each failed extension ends in a forbidden factor. Its weight is at most $a^2$ and the weight of its surviving prefix is at least one. We have
$$
                  a^2\lambda\sum_{j\ge3} f_j\lambda^{-j}
                       <0.014<a-\lambda.                          \tag{4}
$$
Use (3) through $j=200$. Thereafter $\operatorname{bits}(B_j)\le0.62j+3$ since $\log_2(3/2)>0.57$. Thus $f_j\le b^5\,1.28^j$ by $b^{31}<1.28^{50}$ and the remaining sum is geometric. These inequalities, including (4), are checked with rational arithmetic in the script.

Induction now gives $W_n\ge\lambda W_{n-1}$, using $W_{n-j}\le\lambda^{1-j}W_{n-1}$ in the error term. Thus there are at least $\lambda^n/a$ admissible words. This step has removed complete forbidden factors regardless of where in a word they occur.

## 3. Keeping a positive integer lift

Set $n=\lfloor\log_2 X\rfloor-3$ and $M=\lfloor n/10\rfloor$. For each of the words retained in §2 take a positive odd integer $y$ whose first $n+1$ parities under $T$ are the bit 1 followed by this word. Choose $y\equiv1\bmod3$ and $r_0=y+1\in[X,2X)$. This is possible by the parity dictionary for $T$ and the Chinese remainder theorem, since $3\cdot2^{n+1}\le X$. Different words give different $r_0$. The first two departures are odd, and the full word is separated.

Discard words with at most $M/20$ zeros among the first $M$ symbols following the prepended one. There are at most
$$
            2^{M H_2(1/20)}b^{n-M+2}=o(\lambda^n)
$$
such words, using binary entropy $H_2(1/20)<0.3$ and $2^3 b^{90}<\lambda^{100}$. We have at least $H$ zero markers left within these first $M$ positions on each retained trajectory.

Write $y_i=T^i y$. For $1\le i\le M$ suppose there is a match
$$
             y_i+1=2^j d-m+1,\qquad
                    m\in P_j,\quad j\ge3,\quad d\ge2.              \tag{5}
$$
Put $s=n+1-i$. The congruence $y_i\equiv-m\bmod2^j$ identifies the first $j$ positive parities with those of $m$ under $S_-$, since $T(-m)=-S_-(m)$ on signed inputs. For $j\le s$ this would have been a forbidden factor. For $j>s$ we still have the first $s$ parities separated. Moreover $2^j<y_i+1\le(3/2)^i(y+1)$ in (5). Consequently
$$
          j\le1.06n+O(1),\qquad q_s\ge0.60 n-O(1).
$$
By (2), $m\le 2^{0.718n+O(1)}$ since $\log_2(3/2)>0.57$. The number of possible $m$ is at most $b^{0.72n+O(1)}$, again using its first $\lceil0.72n\rceil\le s$ parity bits and the separated-word count. Each $m$ fixes the **entire visible suffix** from position $i$ through $n$. The preceding $i-1$ symbols of the chosen word have at most $b^{0.10n+O(1)}$ possibilities. Since $b^{82}<\lambda^{100}$, summing this bound over $i\le M$ discards only $o(\lambda^n)$ words. This handles matches extending arbitrarily far beyond the tested parities.

Thus at least a constant times $\lambda^n$ starts remain, which exceeds $X^{0.53}$ eventually because $\lambda^{100}>2^{53}$. They exhibit at least $X^{0.03}$ different lists of zero marker positions through $M$. Each such list fixes the first $M$ symbols and hence admits at most $b^{n-M+2}$ completions. Use $2^3 b^{90}<\lambda^{100}$ again.

## 4. Every row is forced

For clarity, the original matrix acts on even indices prime to three. At $r=2^L v$ with $(v,6)=1$, it expands the arguments
$$
                        (3/2)^i r,\quad 1\le i\le L.
$$
Each such argument $N$ is divisible by three, so it contributes the terms at $d$ from $N=2^j d-m+1$ with $m\in P_j$, $j\ge1$, $d\ge2$, using binary addition. At an odd $d$ prime to three the term vanishes. At an even $d$ prime to three it is the free symbol there. Multiples of three are expanded again by the same rule.

Start at $r_0=y+1$. At each zero marker at position $l\le M$, let the preceding odd run have length $L$. Then $L\ge2$, and at its start $r=y_{l-L}+1=2^L v$. The $L$ arguments for that row are exactly $y_i+1$ over $l-L<i\le l$. Thus (5) is excluded throughout. At grade one only $m=2$ occurs, matching just the final argument $y_l+1$. Its child is $d=y_{l+1}+1$. Put $u=y_{l+1}$, which is odd by separation. Since $2u+1=3^L v$, we have $u\equiv1\bmod3$, and so $d$ is a free symbol in class 2 modulo six.

At grade two, $m=4$ would require the unavailable word $00$ and $m=3$ requires $10$. The only possible match is at $l-1$, giving child
$$
                       (u+2)/3=(3^{L-1}v+1)/2 .
$$
It is odd since $u$ is odd and prime to three since $L\ge2$. Its contribution vanishes. This proves that the row has just the single term
$$
                  d=(3^L v+1)/2>(9/8)r .
$$
Here all positions needed for the two-bit tests are present, since $M+1\le n$. Iterate through the zero markers. The next row is always in class 2 modulo six, on which the projection of LEADING is the identity, giving (1) before and after compression. The successive powers through $H$ therefore have single, distinct, strictly increasing supporting indices. This completes the proof.

The count permits an exponentially thin set of ordinary starts and controls a finite initial stretch at each. It leaves open how every fixed start could eventually be eliminated.

