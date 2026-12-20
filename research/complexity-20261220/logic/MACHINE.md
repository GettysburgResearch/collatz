# P-complete first descent with the same parity law and predecessor counts

**PROPOSED, 20 December 2026.** This is a construction for modified maps on ordinary positive integers. It leaves P-hardness for the ordinary shortcut open. No analytic Collatz estimates, advice or unverified simulation lemmas enter the proof.

The question comes from [PR 251, Sparse][sparse], [One unit][one] and [Three][three], all pinned to 738ed839c92ed142c20a1fc18f43d1f605326298. Those notes propose several ways of introducing computation into a nearby rule. Here we ask what happens if **every length of the parity process is exactly preserved in law**, the odd branch has exactly the usual range with multiplicity one, and even an individual step and its inverse branches must have finite memory. We give the full construction below. The new freedom is to permute the odd arguments by an isometry. The modification can be large in ordinary size.

## 1. Statement

Write $T(2z)=z,\ T(2z+1)=3z+2$, and let $\ell$ denote binary length. For **each fixed integer** $A\ge2$ there is a single autonomous positive-integer map $W$ with the following properties.

* $W=T\circ\pi$ where $\pi$ fixes even numbers, permutes positive odd numbers and preserves $v_2(x-y)$ exactly. It also preserves $v_2(x+1)$ for every $x$.
* $W=T$ outside $x\equiv-1\bmod 2^A$. At every point $3\cdot2^A$ divides $W(x)-T(x)$. For all positive $x$,
  $$
       2^{-(2A+8)}x\ \le W(x)\le 1024 x.
  $$
* Each target $z$ has the even predecessor $2z$ and exactly one odd predecessor if $z\equiv2\bmod3$, otherwise none. The maps $\pi,\pi^{-1},W$ and the odd predecessor on its domain are finite-state transductions, reading binary digits from the low end with zero padding. A fixed delay of one digit is allowed for halving. The machine size can depend on $A$.
* For each $d$, the first $d$ departure parities are a bijection of the launch residues modulo $2^d$ onto all $d$-bit words. For each individual positive launch the number of initial consecutive odd departures agrees with $T$.
* On input just $X>0$ in binary, deciding
  $$
       \exists j\in[1,\ell(X)]\quad W^j(X)<X
  $$
  is P-complete under deterministic logspace many-one reductions.

The proof even uses launches with a common parity prefix $1^a0^b$ for every assignment to a given circuit. All YES instances first drop at its end. Every NO instance is above the launch then and survives the rest of the bit-length deadline. The deciding quantity at that prefix is the **ordinary magnitude**. These results give no lower bound on parallel computation of the parity word.

See [Rigidity](RIGIDITY.md) for why requiring sublinear corrections here would force a finite residue table. The finite-memory map below reads arbitrarily far up the digits. A single fixed residue table has a much stronger locality property.

## 2. A reversible tape scan

All fields are read least significant bit first. For odd $u>0$ and $b\ge1$ the scan returns a cut $R$, a rewritten low part $t'$, and a Boolean $c$. Write
$$
                 u=t+Hh,\qquad H=2^R,\quad 0\le t<H.
$$
For $b=1$ take $R=1,\ t'=1,\ c=1$. For $b\ge2$, put
$$
 L=v_2(u+1),\qquad u=(2^L-1)+2^{L+1}v.
$$
Copy the first $L$ ones and the following zero. Copy one header bit of $v$. Then parse cells, each with tag 1, two opcode bits, and a payload bit. A tag 0 ends the scan and is included in the low part. This always happens on a zero-padded integer. $R$ counts all bits up to and including the terminator.

Start with two carry bits $w=r=0$ and an accumulator $c=1$. Copy all tags and opcodes. With old payload $z$, make these changes using the old registers for every expression.

| Opcode | Output payload | Register changes |
|---|---|---|
| 0, reset | $z$ | $w=r=1$ |
| 1, write counter | $z\oplus w$ | $w\gets w\land z$ |
| 2, read counter | $z\oplus r$ | $r\gets r\land z$ |
| 3, value | $z\oplus(w\land\neg c)$ | if $r=1$, set $c\gets c\land z$ |

The returned $c$ is the final accumulator. This is a bijection on the low parts with a given syntax. Each payload is XORed with a function of earlier digits, so the inverse recovers the old payload before updating its registers. Both scans preserve the first differing digit through the cut. They keep $R$ fixed. For every input, including arbitrary cell strings,
$$
                   H/32\le t,t'<H.                                      \tag{1}
$$
If there is a cell, the last tag 1 has index $R-5$. With no cells, $R=L+3$ and the first $L$ ones suffice. The $b=1$ case is immediate.

## 3. The odd permutation

For $h\ge0$, let $\sigma$ change each pair of bits at positions $2j,2j+1$ from $(p,q)$ to $(p,p\oplus q)$. This is an isometric involution. We have $h/3\le\sigma(h)\le3h$, the upper bound by the sum of $h$ and its left shift, the lower by involutivity. If the highest set bit of $h$ has **even** index $j$, then
$$
                  \sigma(h)\ge3\cdot 2^j>3h/2.                          \tag{2}
$$

For odd $x$ write $x=2^a y-1$, with $y$ odd and $a\ge1$. When $a<A$ set $\pi(x)=x$. In the other cases write $y=2^b u-1$, with $u$ odd and $b\ge1$. Choose the mode by $a$.

| Mode | Condition | $m$ | $\eta$ |
|---|---|---|---|
| Regular | $a>A$ | $3$ | $-1$ |
| Terminal | $a=A$ | $3^A$ | $1$ |

Scan $u$ as above. Let $S$ be $\sigma$ only in terminal mode with $c=0$, and the identity in all other cases. Let $q$ be the unique integer in $[0,m)$ satisfying
$$
                 2^b(t'+Hq)+\eta\equiv0\pmod m.
$$
Define
$$
 F=t'+H(mS(h)+q),\qquad y'=\frac{2^b F+\eta}{m},\qquad
 \pi(x)=2^a y'-1,\qquad W(x)=T(\pi(x)).                                \tag{3}
$$
Fix every even $x$ under $\pi$. Both $F$ and $y'$ are positive odd integers. All quantities in this rule belong to the current state. There is no launch clock.

**Bijectivity.** For fixed $a,b$, the map $u\mapsto F$ is a bijection onto the positive odd integers satisfying $2^bF+\eta\equiv0\bmod m$. Given such an $F$, parse the unchanged syntax to get $R,t'$, reverse the low scan, and recover $c$. The high quotient $\lfloor F/H\rfloor$ must be $q\bmod m$ and is nonnegative. Subtract $q$, divide by $m$, and apply the same $S$ to recover $h$. Now from any odd $y'>0$ take $b=v_2(my'-\eta)$ and $F=(my'-\eta)/2^b$. This is always possible since $my'-\eta>0$ is even. Hence (3) is invertible on each stratum $a$. The stated predecessor property follows by applying $\pi^{-1}$ to the ordinary predecessors.

**Isometry.** For fixed $b$ two $u$'s differing first before the cut still first differ there after the scan. If their low parts agree, the cut, $q$ and $S$ agree, and the first differing digit in the high parts is preserved by odd multiplication and $S$. Thus $u\mapsto F$ preserves valuations of differences. Passing to $y'$ preserves those of $y$ when $b$ agrees. For distinct $b$ the valuation on either side is the smaller $b$, by subtraction in (3) with fixed $a$. For distinct $a$ the same argument applies directly to $\pi$. Even numbers cause no difficulty. Also $\pi(x)+1$ has the same valuation as $x+1$. On a changed stratum $y'-y$ is even, proving the stated divisibility of $W-T$.

For two distinct inputs of equal parity, one $W$ step reduces the valuation of their difference by exactly one. Different parities already distinguish their first digits. This proves the parity bijection. At odd $x$ we have $v_2(W(x)+1)=a-1$, so the first odd run has exactly its ordinary length.

**Size and memory.** From (1) we have $u/32\le F\le96m u$. Indeed $F/H$ lies between $1/32+mh/3$ and $m(3h+1)$, and $u/H$ lies between $1/32+h$ and $1+h$. Use
$$
 2^{a+b-2}u\le x<2^{a+b}u,\qquad
 W(x)+1=3\cdot2^{a-1}(2^b F+\eta)/m
$$
and $W(x)\ge(W(x)+1)/2$ to obtain the bounds in §1. They hold on the unchanged branch too. In particular a linear number of iterations costs polynomial time.

For the finite-state assertion, initial runs of ones can be copied as they pass. Compare $a$ with the fixed $A$ by a saturating counter. On the $y$ stream one computes $2^bF$ by skipping the low zeros of $y+1$ and running the scan on the remaining digits. The first bit of $F$ is always 1. The $b=1$ exception is decided by the time this bit arrives. One can maintain $2^b,H,t'$ modulo $m$ and compute $q$ at the cut by a fixed finite table. The high pair flip, multiplication and addition require only finite carry. Division of a known multiple by a fixed odd $m$ also uses finite carry, choosing each next quotient digit by parity. For the inverse one starts with $my'-\eta$, then uses precisely the inverse scan and high quotient above. Addition or subtraction of one and the shifts surrounding an initial run have the same streaming implementations. Equivalently, the input starts with $a$ ones followed by a zero, after which one recovers the rest of the odd $y$ by restoring its low one. The output of $\pi$ starts with exactly that same prefix. The zero extension convention allows the output to finish above the last nonzero input digit.

## 4. Programming one scan per gate

Use a topologically ordered NAND circuit with $g_0\ge1$ gates and output at the last gate. This version of circuit value is P-complete. For the hardness direction one may unroll a polynomial-time single-tape machine into a polynomial space-time array of cells. Encode the tape symbol and optional head and control at each site. A fixed Boolean function of the preceding three sites updates each site, and fixed NAND subcircuits implement the functions. Initialize with input literals and constants, freeze halting configurations and take the accepting state test at the end. Time, position, local gate and wire indices take logarithmic space, including enumeration of the final OR. This gives the needed logspace uniform construction.

Allow $g\ge g_0$ regular scans with empty extra dates. Assign each circuit wire a record, also giving the final output a wire to date $g+1$. Order records by source date, using date 0 for input bits. A record consists of a reset, two $d$-bit little-endian counters using opcodes 1 and 2 respectively, and one value cell. Take $d=\ell(g+1)$. For a wire from date $i$ to date $j$ initialize its counters to $-i,-j\bmod 2^d$. The initial payload of its value cell is the input bit when $i=0$ and zero otherwise. Reset payloads may be zero.

Each scan adds one modulo $2^d$ to both counters in every record, leaving their overflow bits in $w,r$. Because $g+1<2^d$, a positive date fires once, and date 0 never fires. On scan $j\le g_0$ the two incoming values are read before any outgoing value is written. Induction on $j$ gives their AND in $c$ and its complement written into each fresh output cell. An earlier wire can be used repeatedly by giving it separate records. Empty dates have no events. On scan $g+1$ just one wire is read, so $c$ is the answer. This works with arbitrary fanout and needs no record of the running gate index in the finite control.

## 5. Positive launches

Select $g$ from $g_0,\ldots,g_0+4$ so that with $a=g+A$,
$$
       k=\ell(3^a),\qquad b=k-a,\qquad
       \rho=3^a/2^k\in[7/10,19/20].
$$
Here $b\ge2$ since $a\ge3$. An increment of $a$ sends a ratio $r$ in $[1/2,1)$ to $3r/2$ for $r<2/3$, and $3r/4$ otherwise. The stated interval is reached within four increments by these two rules.

Choose $h_0=256$ if $3^g/2^{\ell(3^g)}\le4/5$, and $384$ otherwise. Double $h_0$ if needed to make the highest set bit of $3^g h_0$ have even index. The normalized ratio of $3^g h_0$ is at most $4/5$, since multiplying the original large ratio by $3/4$ suffices in the second case. Consequently the entire interval
$$
              [3^g h_0,3^g(h_0+1))
$$
has the same highest bit index.

Put a zero header, the records from §4 and a zero end tag in the low bits of $v$, then place $h_0$ immediately above that tag. Let
$$
 \begin{aligned}
 M&=1+\ell(v),\qquad C=2A+8,\qquad L=A+2C(A+M)+2,\\
 u_0&=(2^L-1)+2^{L+1}v,\qquad X=2^a(2^b u_0-1)-1.
 \end{aligned}
$$
Then $n=\ell(X)=a+b+L+M$. In particular all the leading run lengths here are polynomial in the circuit size. Zero padding in the scan is a convention for integers, while the separator zeros in this launch have explicitly allocated positions.

The reduction uses counters, copying and the leading bits of powers of three of polynomial bit length. For the latter use [Hesse, Allender and Barrington, uniform threshold arithmetic][hab] for iterated multiplication. Evaluating constant-depth uniform circuits gate by gate with counters at each level takes logarithmic space. Thus this is a deterministic logspace construction. The only data-dependent digits of $X$ are at the input value cells. The two subtractions in its formula just set a fixed low run pattern since $u_0$ is odd.

## 6. The first descent test

Each regular step decreases $a$ by one, preserves $b$, and replaces $u$ by $F$. Its high part obeys $h_{i+1}=3h_i+q_i$, $0\le q_i<3$. Hence
$$
      3^i h_0\le h_i<3^i(h_0+1),\qquad
      H3^i h_0\le u_i<H3^i(h_0+1),
$$
with unchanged cut $H=2^R$. For $1\le i\le g$ the ratio to $X$ exceeds $(3/2)^i(h_0-1)/(h_0+1)>1$ by the launch formula.

At date $g$ the terminal mode applies. Call its $F$ value $Y$. There remain precisely $A$ odd departures, of which the last $A-1$ use $T$. Thus at dates $g+j$, $1\le j\le A$, the exact states are
$$
                  (2/3)^{A-j}(2^bY+1)-1.                               \tag{4}
$$
In particular the state at date $a$ is $2^bY$ with $Y$ odd. On YES the terminal scan leaves the high argument intact, and on NO it applies (2) to $h_g$. We obtain
$$
 \begin{array}{ll}
 H3^a h_0\le Y<H3^a(h_0+1) &\text{on YES},\\
 Y>\tfrac32 H3^a h_0 &\text{on NO}.
 \end{array}
$$
All states in (4) exceed $X$, since their ratios exceed $(3/2)^{g+j}h_0/(h_0+1)-1/X$. After $b$ further halvings the ratio is bounded by
$$
 \begin{array}{ll}
 \rho\,h_0/(h_0+1)< Y/X<\rho\,(h_0+1)/(h_0-1) &\text{on YES},\\
 Y/X>\tfrac32 \rho\,h_0/(h_0+1)&\text{on NO}.
 \end{array}
$$
This puts YES strictly between $1/2$ and 1 and NO strictly above 1. So the first YES drop is at $a+b$ and the NO case has yet to drop.

**The remaining deadline matters.** On NO the end of the scan preserved $Y=(2^L-1)+2^{L+1}v'$ with $v'$ even by the header. In the decomposition of $Y$ as a new launch we have $a'=L,\ y'=2v'+1,\ b'=1$. For $b'=1$ the regular rule has $F=3u+2$ and the new odd factor after one step is $3y'+6$. This preserves $b'=1$ and increases the full state by a factor greater than $3/2$. There are $L-A$ such steps. The remaining $A+M$ steps each retain at least the fraction $2^{-C}$ of the current state by §1. Our choice gives
$$
                      (3/2)^{L-A}>2^{C(A+M)}.
$$
No step through date $n$ can drop below $X$. This completes the reduction and the P-completeness proof.

## 7. What the example tests

The odd permutation changes which predecessor is attached to which target. It preserves the number and branch types of predecessors at each individual target, with no claim about larger predecessor trees. The input reduction uses the real size of the high suffix to signal the output, even though the parity prefix up to that point is predetermined. For ordinary $T$ fixing this prefix fixes its affine multiplier and intercept, leaving no such independently programmable suffix operation. A simulation of that operation, or another way to access large writable memory, remains missing for the ordinary shortcut.

Run **python3 -B check_machine.py** from this directory. The bounded replay checks both inverse directions, sampled valuation identities, complete parity periods through length 12 at three thresholds, length selection, and 96 circuit launches. It follows YES runs through first descent and NO runs through the full deadline. The exhaustive bounds are local checks only.

[sparse]: https://github.com/GettysburgResearch/collatz/blob/738ed839c92ed142c20a1fc18f43d1f605326298/research/inverse-circuits-20261220/SPARSE.md
[one]: https://github.com/GettysburgResearch/collatz/blob/738ed839c92ed142c20a1fc18f43d1f605326298/research/inverse-circuits-20261220/ONE_UNIT.md
[three]: https://github.com/GettysburgResearch/collatz/blob/738ed839c92ed142c20a1fc18f43d1f605326298/research/inverse-circuits-20261220/THREE.md
[hab]: https://doi.org/10.1016/S0022-0000(02)00025-9
