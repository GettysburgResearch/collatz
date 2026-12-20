# Recovering a launch after a long gap in the departure tape

**PROPOSED.** This strengthens [the delayed entropy law](DELAY.md) to **exact recovery with exponentially high probability**, with a deterministic polynomial-time decoder. It uses the $p$-adic Subspace Theorem and has an ineffective asymptotic threshold. It is a theorem about the shortcut $T(2z)=z,\ T(2z+1)=3z+2$ and ordinary positive inputs.

## 1. The two observations

Let $D_a(x)=T^a x\bmod2$, $\lambda=\log_2 3$ and $\beta=1-\lambda/2$. Fix rational parameters
$$
 0<\alpha<1,\qquad 1-\alpha\le c<(1-\alpha)/\beta,\qquad \delta>0 .
$$
For $X$ uniform on positive $n$-bit integers, take
$$
 h=\lfloor\alpha n\rfloor,\quad k=n-h,\quad t=\lceil cn\rceil,
       \qquad H=h+\lfloor\delta n\rfloor .
$$
Supply $n$, the first $k$ departure bits and the $H$ departure bits beginning at date $t$. There is a polynomial-time algorithm returning $X$ itself with probability $1-2^{-\Omega(n)}$. Neither the number of odd steps nor a height measurement is supplied. For example one may use $\alpha=1/2$, $t=2n$ and $\delta=1/100$. This skips roughly $1.5n$ consecutive bits and then reads roughly $.51n$ bits.

The length and date conditions each have a converse with any fixed linear loss.

* If the second observation has length $h-\Omega(n)$, the number of possible observation pairs alone bounds success by $2^{-\Omega(n)}$.
* For $(1-\alpha)/\beta<c<1/\beta$, even supplying the entire state $T^t X$ together with the first $k$ bits leaves success at most $2^{-\Omega(n)}$. By [MATCHING §5](MATCHING.md#5-getting-past-the-last-fresh-input-bit) the bit length of that state is at most $n-\beta t+\epsilon n$ outside an exponentially small set for any fixed $\epsilon>0$. Choose $\epsilon$ small enough that this is less than $h$ by a linear amount and count pairs again. Every later departure is a function of that state. Taking a fixed intermediate date strictly between $(1-\alpha)/\beta$ and $1/\beta$ gives the same impossibility for $c\ge1/\beta$.

No conclusion about exact recovery at the boundary $c=(1-\alpha)/\beta$ is needed.

## 2. A decoder with an unknown slope

The two observations are in bijection with
$$
                  W=X\bmod2^k,\qquad Z=T^t X\bmod2^H .
$$
A residue is decoded one bit at a time since the next fresh bit flips the next parity. Direct simulation on each trial is polynomial.

Let $\eta>0$ be rational with $10\eta<\min(\delta,1-\alpha-\beta c,\beta c)$. Put $E=\lceil2\eta n\rceil$ and enumerate counts $q\in[0,t]$ satisfying
$$
              |\lambda(q-t/2)|\le\eta n.
$$
Write $A_q=3^q2^{-t}$. Seek positive $x<2^n$ with $x\equiv W\bmod 2^k$ such that for some integer $y\equiv Z\bmod 2^H$,
$$
                         0\le y-A_q x\le2^E .                    \tag{1}
$$
This relaxation does not require the candidate's actual parity count. The true pair and count satisfy (1) except with exponentially small probability by [the typical-count proof](MATCHING.md#5-getting-past-the-last-fresh-input-bit), taking its tolerance less than $\eta/(2\lambda)$. Numbers in the count band can be tested by comparing integer powers after clearing rational denominators in the exponents.

At a specified count write $x=W+2^k u$, $0\le u<2^h$, excluding zero input. Condition (1) is the integer test
$$
          (2^t Z-3^q W-3^q2^k u)\bmod2^{t+H}\ \le\ 2^{t+E}.      \tag{2}
$$
Indeed the least residue is the least nonnegative numerator $2^t y-3^q x$ on the required lift. Count the satisfying $u$ in an interval by two floor sums, as in §5, and if the count is one find its location by bisection. Reject on any multiplicity within a count, or if the combined list does not have exactly one distinct $x$. Return that candidate, optionally checking both observations directly.

## 3. At most one candidate at a fixed count

Two distinct candidates with the same $W$ and $q$ would give, after subtracting (2) and dividing the congruence by $2^k$,
$$
          2^{t+H-k}\mid 3^q v+C,\qquad
       0<|v|<2^h,\quad |C|\le2^{t+E-k}.                         \tag{3}
$$
Here $t\ge k$ makes the difference of the error numerators divisible by $2^k$. For large $n$, $C\ne0$ since the modulus exceeds $2^h$ and the multiplier is odd.

Apply [Evertse, Theorem 11.1.2](https://pub.math.leidenuniv.nl/~evertsejh/Padicsubspace.pdf#page=2) to $(U,V)=(3^q v,C)$, using coordinate forms at infinity and 3 and the forms $U+V,V$ at 2. The product of their absolute values is at most
$$
            2^{h+t+E-k-(t+H-k)}=2^{h+E-H}=2^{-\Omega(n)} .
$$
The height is at most $2^{O(n)}$. Thus all sufficiently large solutions belong to finitely many fixed rational lines. Since
$$
          |U/V|\ \ge\ 2^{k-\beta t-3\eta n-O(1)}
$$
grows exponentially, neither coordinate zero, this is impossible. This is the two-coordinate separation argument of [CUT](../space/CUT.md), here used on a difference of hidden upper digits.

## 4. Few launches admit a different count

For two counts $q_1>q_0$ put $\Delta=q_1-q_0$. If two candidates $x_1,x_0$ pass (1) with common observations, then
$$
 d=3^\Delta x_1-x_0,\qquad
 |d|< 2^{n+2\eta n},\qquad
 \operatorname{dist}(A_{q_0}d,2^H\mathbb Z)\le2^E,\qquad
 d\equiv(3^\Delta-1)W\bmod2^k .                                 \tag{4}
$$
This time the small differences cannot just be discarded. Use ordinary real spacing to count them. Put $D=2^{n+2\eta n}$ and $A=A_{q_0}$. At most $O(1+AD/2^H)$ multiples of $2^H$ are close enough, each allowing $O(1+2^E/A)$ integer $d$. Since $A\le2^E$ and $E<H$ for large $n$, their product is
$$
              O(D2^{E-H}+2^E/A)
        \ll 2^{k-\delta n+4\eta n}+2^{\beta t+3\eta n}
        \le 2^{k-\Omega(n)} .                                    \tag{5}
$$

For each such $d$, the congruence in (4) allows at most $O(n)$ values of $W$. Indeed the exponent of two dividing $3^\Delta-1$ is one for odd $\Delta$ and $2+v_2(\Delta)$ for even $\Delta$, by successive factorization of differences of squares starting at $3^2-1=8$. With $W$ fixed there are at most $2^h$ choices of $x_1$ and $x_0$ is then forced. Summing (5) over all count pairs and either role for the true launch gives $2^{n-\Omega(n)}$ exceptional launches, including any cases $d=0$. This proves the stated success probability.

## 5. Exact finite search by floor sums

For $0\le R<m$ the indicator of $(au+b)\bmod m\le R$ is
$$
           \lfloor(au+b)/m\rfloor-\lfloor(au+b-R-1)/m\rfloor .
$$
For $F(l,m,a,b)=\sum_{0\le u<l}\lfloor(au+b)/m\rfloor$ first remove full multiples of $m$ from $a,b$ using Euclidean division and the sum of the first $l$ nonnegative integers. For $0\le a,b<m$ and $l>0$ let $D=\lfloor(a(l-1)+b)/m\rfloor$. If $D=0$ the sum is zero. Otherwise $a>0$ and
$$
                       F(l,m,a,b)=Dl-F(D,a,m,m-b+a-1).
$$
This counts the number of indices at or above each of the $D$ positive quotient levels. Denominator reduction follows the Euclidean algorithm, so even the naive bisection over the $h$ hidden digits is polynomial bit time. The algorithm need not know the ineffective threshold for (3).

## 6. A version on growth survivors

Let $\mathcal S_n$ be any subset of the strict growth survivors through $n$ below $2^n$, with size at least $2^{H_* n-o(n)}$, $H_*=h_2(1/\lambda)>0.949$. This can include the no-smaller-ancestor condition under [TAIL](../growth/TAIL.md). Use the **same** two observations and search with
$$
 h=\lfloor n/2\rfloor,\quad k=n-h,\quad t=n,\quad
 H=\lceil.60n\rceil,\quad E=\lceil.01n\rceil,\quad
                   |\lambda q-n|\le n/200 .
$$
Then the uniform input on $\mathcal S_n$ is recovered exactly except with exponentially small probability.

In fact $X\ge2^{n/2}$ and the prescribed count band holds outside an exponentially small fraction. Growth implies $\lambda Q_n\ge n-o(1)$ on these large starts, and the upper tail loses a fixed amount in the entropy exponent by binomial counting above $1/\lambda$. The actual error in (1) is bounded by $A_q X(\exp(n/(3X))-1)\le 2^E$ on the remaining inputs. In (3) the product is now at most $2^{-.09n+O(1)}$ and the ratio grows at least as $2^{.485n-O(1)}$. In (4) take $D=2^{1.01n}$, with $2^{-.005n}\le A\le2^{.005n}$. The count in (5) is $O(2^{.42n})$. Thus at most $2^{.92n+O(\log n)}$ launches are ambiguous across counts, exponentially fewer than the size lower bound. This proof does not assume the decoder can recognize membership in $\mathcal S_n$.

[check_decoder.py](check_decoder.py) replays the modular search against brute force on small data and reconstructs ordinary starts from their delayed departure bits. This is a statement about information in two observations of the same trajectory. It does not predict how to generate the later observation without computing it.
