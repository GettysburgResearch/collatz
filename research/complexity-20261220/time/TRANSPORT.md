# Random inputs still require quadratic time on a single tape

**PROPOSED.** Use the [digit matching theorem](MATCHING.md) for the shortcut map $T(2z)=z,\ T(2z+1)=3z+2$. All arithmetic thresholds here are ineffective. For $X$ uniform on positive $n$-bit integers, fix
$$
  0<c<1/(1-\tfrac12\log_2 3),\qquad t=\lfloor cn\rfloor,\qquad Y=T^t X .
$$
Computing $Y$ requires quadratic time on a one-head one-tape machine, **even on average with randomized error**. This includes $c=1$, hence the first state after reading as many departure bits as there are input digits. The same lower bound holds for any integer estimate $\widehat Y$ within relative error $2^{-\delta n}$, for any fixed $\delta>0$.

More precisely, if the information carried with the head, including finite control, is bounded by $S=S(n)\ge1$ bits, then for some constants $\alpha,\kappa>0$ and all sufficiently large $n$,
$$
  \Pr\big[\,|\widehat Y-Y|\le2^{-\delta n}Y,\
          \mathrm{time}\cdot S\le\alpha n^2\,\big]\ \le\ 2^{-\kappa n}.     \tag{1}
$$
Probability includes the input and the coins. Thus success bounded away from zero requires expected time $\Omega(n^2/S)$. In the usual fixed-control model $S=O(1)$. There direct simulation for $t=n$ attains $O(n^2)$ by linear scans over $O(n)$-bit numbers. For general $t=\lfloor cn\rfloor$ the upper bound assumes the deadline given on a second track or cheaply computable, for instance rational $c$.

A version of (1) also holds at $t=n$ when sampling **only from strict growth survivors**, even after excluding all mergers from smaller launches with unbounded incoming time. See §3 for that dependency and the cumulative input convention. The lower bound concerns moving arithmetic information to output locations. It is silent on a random-access algorithm's time and on how many trajectory steps any algorithm must explicitly perform.

## 1. A separated set of digits

Put $\lambda=\log_2 3$, $\beta=1-\lambda/2$, $m=n-\lceil\beta t\rceil$ and
$$
  a=\min(\delta,1-\beta c,(1-\beta)c,1)/32,\qquad r=\lfloor an\rfloor .
$$
Use input positions $I=[n-4r,n-3r)$ and output positions $J=[m-8r,m-7r)$, numbering digits from the least significant. By [the count estimate](MATCHING.md#5-getting-past-the-last-fresh-input-bit) with a sufficiently small fixed tolerance, except on a set of probability $2^{-\Omega(n)}$ all of the following hold.

* $L=t-\lfloor \lambda Q_t\rfloor$ differs from $\lceil\beta t\rceil$ by at most $r/10$. The additive term in $Y$ is at most $2^r$.
* The bit length of $Y$ differs from $m$ by at most $r/5$.
* Every pair $i\in I,j\in J$ satisfies $j+L\le i\le j+t$. In fact the lower edge has slack at least $2r$ and the upper one has slack at least $r$ for large $n$.

Call these good inputs, also imposing $Q_t\ge cn/4$. The first two assertions follow from the affine formula using $2^{n-1}\le X<2^n$. For the third use $m+t-n\ge(1-\beta)t-1\ge32r-O(1)$. Thus by [the deterministic bound](MATCHING.md#2-a-deterministic-counting-statement) with $E=r$, given $X_{I^c}$ and $Y_J$ there are at most $2^{o(n)}$ good inputs. This sums over $O(n)$ choices of count. Since $m-8r\ge r$ the observed bits lie in its permitted range.

On success $|\widehat Y-Y|<2^{m-8r}$ and the bit length of $\widehat Y$ differs from $m$ by less than $r/4$. Hence $\widehat Y_J$ leaves only three possible $Y_J$, by rounding the division at position $m-8r$ and reducing modulo $2^r$.

## 2. Counting successful computations

The input is contiguous from a fixed origin, all other cells initially blank or prescribed independently of the input. The output is conventional binary from the same origin with an end marker or blank. Each may use either fixed bit order. The single head starts at the origin, rewrites its current cell and moves by at most one. Its internal state includes all information transferable with it across a cut. Any number of tracks under the same head is allowed. Independent random choices are available, with no free clock, second head or readable random tape.

Use physical positions numbered from zero at the origin. For most-significant-first input all $I$ lie at positions $[3r,4r)$ and we take cuts just before cells in $[5r,6r)$. For least-significant-first input they lie at $[n-4r,n-3r)$ and we take cuts just before cells in $[n-6r,n-5r)$. In either case all successful output positions for $\widehat Y_J$ on good inputs are across **every** such cut. Indeed they are at $[m-8r,m-7r)$ for least-significant-first output and at $[7r,8r)$ shifted by the output length minus $m$ for most-significant-first output. We have $m\ge32r-O(1)$.

For each cell independently fix an infinite random stream consumed on visits there. This realizes fresh randomness in distribution. At one cut, record the state immediately after each crossing. Directions alternate from a known initial side. Given the input outside $I$, these records and the fixed streams determine the final contents on the output side for every halting computation. Run that side's visits in order, starting each from its recorded entry state, retaining all local tape contents and stream positions. The starting side, when relevant, starts at the prescribed origin. If the machine halts on the other side, the last exit already gave this side's final contents. The number of crossings gives the halting side.

With fewer than $r/(16S)$ crossings there are at most $2^{r/16+1}$ possible records by a geometric sum. The successful output length on good inputs costs $O(\log n)$ more bits. Thus for each choice of streams at most
$$
        2^{n-r}\,2^{r/16+1}\,2^{O(\log n)}\,3\cdot 2^{o(n)}
                            =2^{n-15r/16+o(n)}                    \tag{2}
$$
good inputs succeed with that few crossings at this cut. Average over the streams and take a union bound over the $r$ cuts. Outside the resulting exceptional set, success on a good input requires at least $r^2/(16S)$ steps since one movement crosses at most one cut. This proves (1) by decreasing $\alpha$.

This is a different comparison from the [worst-case one-tape bound](../incoming/TAPE.md). That argument handles much coarser estimates of the **length** of an iterate and even a particular Boolean test. Such coarse estimates of the length can be easy on random inputs by concentration. Here a linear number of significant digits is required.

## 3. The hard distribution may consist entirely of exceptional trajectories

Take $t=n$, $m=n$, $r=\lfloor n/16\rfloor$, $\delta=3/5$. Sample uniformly from any sets $\mathcal S_n$ with
$$
  \mathcal S_n\subset\{0<x<2^n:\ T^j(x)>x\ (1\le j\le n)\},\qquad
  |\mathcal S_n|\ge 2^{Hn-o(n)},\qquad H=h_2(1/\lambda)>0.949 .
$$
The input is padded to $n$ digits if needed. These are **cumulative** sets. The output is again unpadded. The proposed [unlimited-competitor count](../growth/TAIL.md) supplies such sets even if no smaller positive launch is allowed to reach **any** observed state, at **any** finite time. The result for sets satisfying the displayed hypotheses is independent of that count.

For any survivor of bit length $l$, the cumulative correction factor up to time $l$ is at most $\exp(l/(3x))$. Hence $\lambda Q_l\ge l-O(1)$ and the parity bijection and binomial bound give at most $2^{Hl+O(\log(l+1))}$ such starts of length $l$. Thus except with exponentially small probability the input length is at least $n-r/20$. For these large starts use the correction bound through $n$ to obtain $\lambda Q_n\ge n-o(1)$. Also $\lambda Q_n\le n+r/20$ except with exponentially small probability by counting parity words of length $n$, since binary entropy is strictly decreasing above $1/2$. The exact affine error satisfies
$$
         e\le 2^{\lambda Q_n-n}x\big(\exp(n/(3x))-1\big)\le 2^r
$$
for large $n$ on this good set. The good-input conclusions of §1 now hold with $m=n$ and the same $I,J$. In particular $|\widehat Y-Y|<2^{n-8r}$ on success.

The cut positions of §2 are still valid because $n\ge16r$. Equation (2) divided by $|\mathcal S_n|$ is exponentially small since $1-15/256=0.94140625<H$. Thus (1) holds on these sets. Any fixed-bit-length version would need an appropriate lower count on that exact octave, or a different input law.

## 4. A consequence for circuits with local wires

Consider even an arbitrary Boolean circuit with fixed wires, possibly randomized, whose $n$ inputs and binary output digits are placed on the same line in increasing order of significance starting at the origin. Give the output a fixed $O(n)$-digit width sufficient for the iterate, padded with zeros. The gates can be anywhere on the line. Count a wire carrying $b$ bits from $u$ to $v$ at cost $b|u-v|$. Success with probability bounded away from zero on the uniform inputs of §1 or the survivor inputs of §3 requires **total cost $\Omega(n^2)$**.

Indeed for each selected cut use the bits carried on all wires crossing it in topological order in place of the crossing sequence. With coins fixed this determines the output side from its own inputs. The bound (2) then rules out fewer than $r/16$ bits across **any** of those cuts. Summing gives the claimed cost. The same counting also forces that many independent binary channels through the circuit in the following sense. Any set of wires whose removal disconnects all $I$ input terminals from all $J$ output terminals in the directed graph must have total capacity at least $r/16$. Given those wires one can evaluate the outputs after fixing the other inputs. This claim permits arbitrary gate functions, but measures wire capacities, not the number of gates.

In a fixed $d$-dimensional grid pack the digits in order by slabs perpendicular to the first coordinate, each slab holding $B=\lceil n^{1/d}\rceil^{d-1}$ consecutive positions. The interval of $r$ admissible cuts contains $\Omega(n^{1/d})$ slab boundaries. With Manhattan wire length, the same count forces cost $\Omega(n^{1+1/d})$. If only $O(B)$ bits can cross a slab boundary per layer this also forces depth $\Omega(n^{1/d})$. Schedules are fixed, so no information is encoded by uncharged transmission times.

These are lower bounds with a specified physical layout. Unrestricted wiring, compressed output in a different representation, and prediction of just one chosen bit require other arguments.
