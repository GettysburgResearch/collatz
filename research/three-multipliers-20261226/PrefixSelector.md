# An exact leading-digit threshold for two affine updates

**Proposed result.** Keep the two updates of [TwoAffine](TwoAffine.md),
$$
 F_E(x)=
 \begin{cases}
 2x+2&\text{if $x$ is odd or $x\in E$},\\
 x/2&\text{otherwise},
 \end{cases}
$$
with $E$ containing only even integers. Let $n$ be the binary length of $x$. Apart from parity, the selector may use $n$ and the first $r$ **most significant** digits, with a computable table that may depend arbitrarily on $n$.

* With any fixed $r$ both hitting 1 and having a finite forward orbit are decidable for each fixed map.
* For any computable nondecreasing unbounded $f$, allowing up to $f(n)$ leading digits suffices to make both questions halting-complete. The second example has a DLOGTIME-uniform DNF selector with $O(\log(n+2))$ terms and a density-zero exceptional set.

The two statements concern a different resource from the number of exceptional integers in [TwoAffine](TwoAffine.md). The sparse-support example there uses all digits. The one here can use an arbitrarily slowly growing number of leading digits plus parity. Neither construction uses a fixed residue selector.

## 1. Fixed number of leading digits

Assume $r\ge1$. At every length $m>r$ the $r$-bit leading words cut the range into finitely many equal integer intervals with even endpoints. Say that a leading word $h$ is active at $m$ if even inputs in its interval use $2x+2$. For an even input of length $m>r$, this update increases length by exactly one and preserves the leading word. Indeed the lower endpoint maps inside the next interval, and even inputs cannot be the odd last point of their interval. Halving a length-$m$ even input also preserves the leading word if $m>r+1$.

For each $h$, either it is eventually always active or there are arbitrarily large inactive lengths. For the former finitely many words choose a common threshold after which they are active. The finite set of words and the threshold are constants for the fixed map. Any even input with such a word above this threshold grows forever with the same leading word.

We claim that the unbounded trajectories which never enter these permanently growing regions form only finitely many coalescence classes. To see this take any finite selection of their launches, and a common large length $m>r+2$ above their initial lengths by at least three and above the threshold. Examine each trajectory's first crossing of $2^{m-1}$.

Every such first arrival is even. Either it is precisely $2^{m-1}$, or it arose by growth from an even input of length $m-1$ with the same leading word $h$, which must therefore have been active at length $m-1$. In fact an odd input of length $m-1$ before this arrival would already have required a length-$m$ even predecessor, since growth always produces an even number. A shorter input can cross only by the exceptional equality $2(2^{m-2}-1)+2=2^{m-1}$.

All the arrivals at the exact power already coalesce. For any other arrival, take the first inactive length $j\ge m$ for its leading word $h$. This length is finite by the exclusion of permanently growing regions. Every such trajectory with word $h$ grows straight to length $j$, and $h$ is active at $j-1$. At an even value $y$ within the length-$j$ interval for $h$, the next step halves. The value $y/2$ has length $j-1$ and the same leading word, so its next step grows whether it is odd or even. Hence
$$
                              F_E^2(y)=y+2 .
$$
This repeats until the upper endpoint of the interval is reached exactly, since the endpoint is even. All these arrivals with the same $h$ therefore coalesce. This bounds the number of classes in the arbitrary finite selection by $1+2^{r-1}$.

The argument of [TwoAffine §2](TwoAffine.md) now applies. In addition to checking input repetition and intersection with the finitely many representative tails, check for entry into any permanently growing region. Choose the threshold above 1. Such an entry certifies divergence and rules out a future visit to 1. As there, this is decidability for each map, with no uniform extraction of the eventual table from an arbitrary program promised to compute it.

## 2. Arbitrarily slowly increasing leading precision

Let $s(n)=\lfloor\log_2 n\rfloor$. We need a slowly increasing computable width $H(n)\le\min(s(n),f(n))$ accessible to the uniformity algorithm. Run one fixed machine for $s(n)$ steps. For $j=1,2,\ldots$ it finds by exhaustive search some $r\ge j$ with $f(r)\ge j$, spends at least $r$ steps writing unary marks, then emits one success flag and proceeds to the next $j$. Let $H(n)$ be its number of success flags. This is nondecreasing and tends to infinity. Any completed $j$ satisfies $j\le r\le s(n)\le n$, hence $j\le f(n)$.

Use the same encoding $A=1+4^{m+1}+\sum_{j=0}^{m-1}w_j4^{j+1}$ for the input $w$ and the same clocks $X(A,t)=2^t A-2$ as in [TwoAffine §3](TwoAffine.md). The binary representation $P_A$ of $A-1$ has length $\ell(A)$ and no adjacent ones. All these lengths have the same parity. For each $n$ make the following leading words active:
$$
                       P_A\,1^{H(n)-\ell(A)}
$$
for valid codes with $A\le s(n)$, $\ell(A)+4\le H(n)$ and $U(w)$ not halted within $s(n)$ steps. All other even inputs use the default halving rule. We may restrict all active lengths to $n\ge16$.

Every $X(A,t)$ begins with $P_A$ followed by $t-1$ ones and a final zero. For sufficiently large $t$ the code is eligible, independently of the simulation outcome, and stays eligible forever. Compute a starting $t$ with this property using the width and code inequalities and $t\ge5$. This clock cannot match another eligible label. Two distinct lengths of $P_A$ differ by at least two, so the longer code would need two consecutive ones at the first two positions after the shorter code. Equal lengths determine equal codes. Since $H(n)\le s(n)<n$ on the active lengths, the clock always has enough trailing ones.

Thus a nonhalting input grows along its clock forever. A halting input eventually halves and goes through $2^t A$ and successive halvings to $A$. The even numbers on this part have no adjacent ones. On the remaining default trajectory put $z=\lfloor(A-1)/2^j\rfloor$. Its successive stages start at $z+1$ and may include $2(z+2)$ and $z+2$. Since $z$ has no adjacent ones, $z+1$ and $z+2$ have no run of four ones. In detail adding a single power of two either sets one bit between at most two isolated ones or carries past a single one and sets the next bit. A shift adds no ones. As every active prefix contains four consecutive ones, no release state can be inadvertently reactivated. The unchanged cycle of 1 finishes the reduction.

At each length there are at most $s(n)$ candidate terms in a DNF in addition to oddness. Each tests just $H(n)$ leading bits. The direct-connection test runs the two fixed simulations and reads the needed code digit in $O(\log n)$ time, as in [TwoAffine §4](TwoAffine.md). There are $O(2^{H(n)/2})$ possible sparse codes of length at most $H(n)$ by their base-four form, so the fraction of even exceptions on that length is $O(2^{-H(n)/2})$. This tends to zero, which also gives natural density zero.


## 3. A constant-clause alternative

If the density-zero condition is dropped, even five CNF clauses suffice in §2. On lengths with $H(n)\ge4$, test whether the **last four** of the inspected leading bits are all ones. Activate every even input passing this test, with a possible veto for one word. Choose the candidate code $A=v_2(n)$. Veto precisely the prefix $P_A1^{H(n)-\ell(A)}$ if this is a valid code with $\ell(A)+4\le H(n)$ whose machine has halted by $s(n)$. On shorter widths activate no even inputs.

The four tests are single literals. The veto is one disjunction expressing inequality to a known word, or a constant true clause if there is no veto. Add the oddness literal to each clause. This gives at most five clauses. For any code $A$ choose the start at large enough length so $H(n)\ge \ell(A)+4$ and $t\ge5$. Its clock passes the four tests at every later length. Only a veto for its own code can stop it by the prefix separation above. Every fixed $A$ occurs at arbitrarily large lengths as $v_2(n)$, so the clock stops exactly for a halting input. The release argument uses only the four consecutive ones and still applies. The same uniformity bound holds.

## 4. Checks

Run `python3 -B check_prefix_selector.py` alongside `check_two_affine.py`. The finite checks cover 2,946 candidate arrivals at an inactive interval and 4,095 distinct clock codes, including the absence of four consecutive ones on every even release state. These test the local identities. The general threshold is a written proof for review.
