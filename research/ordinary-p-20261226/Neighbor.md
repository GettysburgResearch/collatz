# All ordinary prediction fits behind one changed bit

**PROPOSED · finite arithmetic certificates.** Use $T(2x)=x,T(2x+1)=3x+2$. Departures start at date zero. Let $\ell$ denote binary length, $F(X)=T^{\ell(X)}(X)\bmod2$ and $G(X)=[\exists j,\ 1\le j\le\ell(X),\ T^j(X)<X]$. All launches are positive ordinary integers.

## 1. Prediction next to a known orbit

Given binary $x$ and unary $t\ge0$, construct an even $Z$ of length $N=O(t+1)$ and its **entire** $N$-bit departure sequence. Then
$$
 \ell(Z+1)=N,\qquad F(Z)=0,\qquad F(Z+1)=T^t(x)\bmod2.
$$

* The launches differ only in their lowest bit. $18\mid N$. Every aligned block of 18 departures of $Z$ has exactly 12 odd steps.
* For an explicit $L$ with $t\le L\le t+18$, the same block counts hold for $Z+1$ up to date $N-L$. At that date its value is $2^{L-t}x$ modulo $2^{L+1}$. Thus the entire requested parity sequence occurs there after initial halvings.
* $G(Z)=1$ at date one. **Every** positive date through $N$ on the odd trajectory is strictly above $Z+1$. Throughout the last $L$ steps the ratio to $Z+1$ exceeds $2^L$. Thus $G(Z+1)=0$.

The reduction is deterministic logspace, also realizable in logspace-uniform $\mathrm{TC}^0$ for fixed input and clock lengths, including $t=\ell(x)$. Arithmetic uses uniform iterated addition, multiplication and division as in [Hesse, Allender and Barrington](https://doi.org/10.1016/S0022-0000(02)00025-9). All tables are absolute constants. This gives one instance without randomness or advice.

The difference method, 18-step alphabet and nine-wide interpolation are from [PR 249, WIRE §§2–4](https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/WIRE.md). We repeat the needed calculations. The earlier parallel encoder uses a final 17-step block for exact displacement. Here a modular choice keeps every block of the easy trajectory of the same type. A new entrance fits actual length while preserving adjacency and strict survival of the active input.

## 2. Two trajectories

Set $B=2^{18},M=3^{12}=531441>2B$. For the 18-step words of weight 12 let
$$
 {\cal C}=\left\{\sum_{i=1}^{12}2^{r_i}3^{12-i}:0\le r_1<\cdots<r_{12}<18\right\},
 \qquad {\cal D}={\cal C}-{\cal C}.
$$
A word with constant $c$ sends $a$ to $(Ma+c)/B$ precisely when $Ma+c\equiv0\bmod B$. Integrality at the end forces the word, since a first wrong parity leaves a denominator divisible by two that later steps cannot clear. The 18,564 constants occupy different classes modulo $B$.

Track the signed difference (odd-launch arm minus even-launch arm). A change $e\to d$ with common weight 12 is possible precisely when
$$
                    Bd-Me=c'-c\in{\cal D}.                       \tag{1}
$$
The first residue $a=-c/M\bmod B$ makes $a+e$ legal for the second constant by (1). Prescribe the first-arm endpoint $R$ modulo any power of two $P$ by taking its input to be
$$
                    (BR-c)M^{-1}\pmod {BP}.                      \tag{2}
$$
These are specifications of digits. They can all be made before either trajectory runs.

## 3. Choosing the high digits of the difference

Take $L=18\max(1,\lceil t/18\rceil)$ and $P=2^{L+1}$. On the even-launch arm prescribe the last $L$ departures as repetitions of twelve ones then six zeros, and the next parity as zero. Compute the entry residue $R\bmod P$ from (2) with $c=3^{12}-2^{12}$, working back from zero. Choose
$$
 d=M\left((2^{L-t}x-R) M^{-1}\bmod P\right).
$$
This solves the required congruence and makes $Bd/M$ integral.

Three finite facts are verified in **check_bands.cpp**.

1. From $e=-6$, three blocks reach every integer from $-400$ to $400$. The successive set sizes are 61, 371 and 949. Enumerate the first residue and look up the second using (1).
2. For every integer $-B<u<M$ in the nine-by-nine matrix
   $$
                 E_u(i,j)=[u+Bj-Mi\in{\cal D}],\quad 0\le i,j<9 ,
   $$
   at least six rows and at least six columns have at least five ones.
3. $-Mi\in{\cal D}$ for $0\le i<9$.

Put $m=2L+24$ and $y_j=\lfloor (B/M)^{m-j}(Bd/M)\rfloor$ for $0\le j\le m$. We have $0\le Bd/M<BP$ and $B/M<1/2$, hence $y_0=0$. Write $u_j=B y_j-M y_{j-1}$. Floor errors give $-B<u_j<M$. We want differences $y_j+i_j$. At every internal even $j$ choose $i_j$ independently to give a good column in $E_{u_j}$ and a good row in $E_{u_{j+1}}$. This is possible since $6+6>9$. At the endpoints require only the incident condition. Every odd index can then be filled by intersecting two sets of at least five elements. Fact 1 reaches the first difference. Fact 3 takes the last to $d$ in one block because $Bd=M y_m$. Thus $3+m+1$ blocks suffice after entrance and padding.

The band endpoints are quotients of polynomial-bit integers. Witnesses of (1) are fixed finite lookups. Unroll (2) as an affine sum with weights $(B/M)^j$ to obtain all low digits at once. Powers of $1/3$ at finite precision follow from the geometric expansion of $1/(1+2)$ and powering. The encoder never has to run the trajectory of $x$.

## 4. Growth before the copied computation

Use an initial block from §5, sending $Z,Z+1$ to difference $-6$. Its odd-launch arm has all positive-time prefix multipliers strictly above one. Use five or six more blocks with first-arm input $72359\bmod B$ and second-arm input $72353\bmod B$. Both have weight 12, the difference stays $-6$, and the second-arm prefixes have multiplier above one when given just the first block's credit. The finite check compares integer powers.

From the seventh block onward, each entrance through the controlled part has multiplier at least $(M/B)^6>2^6$. At most six even steps can occur within the block. At the start of the final $L$ steps there have been at least $m$ complete blocks, so even $L$ consecutive halvings retain a ratio above $2^L$. Odd steps multiply by more than $3/2$. This proves the height claims.

## 5. Fitting the binary length without moving the changed bit

A first-block option is an even $0\le a<B$ for which $a,a+1$ have weight 12, the output pair has difference $-6$, and every positive prefix multiplier on $a+1$ exceeds one. Write $y=T^{18}(a)$. There are 30 options. Let $H$ be the number of steps **after** this first block, including the last $L$. It is a multiple of 18. Put $D=2^{H+1}$. The previous construction gives a required first-arm residue $r\bmod D$ just after the first block.

We need $Z=a+Bq$ with $D/4\le q<D/2$. Then $Z,Z+1$ have exactly $N=18+H$ bits. Prescribe $y+Mq=r\bmod D$. To find $q$, seek an integer $j$ with
$$
         MD/4+D\le r+Dj<MD/2,\qquad
         j\equiv D^{-1}(y-r)\pmod M .                           \tag{3}
$$
On the circle modulo $M$ mark all 30 residues $D^{-1}y$. Call the length good when the maximum cyclic gap is less than $\lfloor M/4\rfloor-1$. Subtracting $D^{-1}r$ preserves the gaps. Thus the interval of length $M/4-1$ for $j$ in (3) contains a translated mark. Choose its option $a$. Since $0\le y<M<D$, the integer $q=(r+Dj-y)/M$ has the required range. Equivalently, compute $q=(r-y)M^{-1}\bmod D$ for each option and take the first passing one.

For $H=18i$ the marks repeat after 19,683 values of $i$, as $2^{18\cdot19683}\equiv1\bmod M$. The finite test on a full period finds 432 lengths failing the gap test, no two consecutive even across the seam. Five padding blocks therefore suffice or a sixth makes the length good. This choice depends only on $t$.

## 6. A tape-only formulation and the open step

Input a nonempty list of 18-bit words of weight 12, representing $N$ departures. Recover $Z\bmod 2^N$ by the affine sum with terminal precision zero, taking the least nonnegative representative. Check whether it is even, has exactly $N$ bits, and has $F(Z)=0$. The endpoint for the last check follows by substituting $Z$ into the composed word formula. Reject malformed inputs. Return $F(Z+1)$ on the remaining ones. This is a total language in P. The reduction above lands on valid inputs. Conversely use the recovered $Z+1$ as the prediction instance. For malformed inputs use $2$, since $T^2(2)=2$.

This tape problem is P-complete under deterministic logspace many-one reductions **if and only if** ordinary $F$ is. An equivalent view takes the supplied trace as a fixed finite alphabet programming a difference process. With $a$ the reference departure, $b$ the actual departure, $g$ the count gap and $D_t=T^t(Z+1)-3^g T^t(Z)$, one has
$$
 b\equiv a+D_t\bmod 2,\qquad g'=g+b-a,\qquad
 D_{t+1}=(3^b D_t+b-3^{g'}a)/2.
$$
Start with $D_0=1,g=0$ and use odd denominators if $g$ is negative. The driving word is known, including the last reference parity. During the controlled part the gap returns to zero every 18 steps. During the copied computation no such promise is made. A P-hardness proof still has to **compute with unknown data** in this process. One can program an arbitrary difference, but cannot assume the result of a previous gate to select the next word.

## Replay

Run the following with assertions enabled. The Python replay implements the encoder and directly iterates positive integers on every checked instance, including all 62 low words for $0\le t\le4$. The C++ coverage tests are finite inputs to the proof.

~~~sh
python3 -B neighbor.py
c++ -std=c++17 -O3 -Wall -Wextra -pedantic check_bands.cpp -o /tmp/check_bands
/tmp/check_bands
~~~
