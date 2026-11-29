# Fixed dyadic anchors have ultimately periodic return times

**Unconditional written theorem.** Let $m\ge1$ be an ordinary integer, $m\le\beta<m+1$, and
\[
 \mathcal R_m(\beta)=\{i\ge0:\lfloor2^i\beta\rfloor\simeq2^im\},
\]
where $\simeq$ means equality of endpoints and odd counts after a common finite number of shortcut steps. Then $\mathcal R_m(\beta)$ is ultimately periodic. For every $\beta\notin\mathbb Z[1/6]$ it is finite. For $\beta=A/(2^\nu3^\mu)$ in reduced odd denominator, all sufficiently late return decisions are as follows.

* If $\mu=0$, either all late dates return or none do, according as $A\simeq2^\nu m$ or not.
* If $\mu\ge1$, there are no late returns unless a single fixed ordinary pair has a common-clock meeting with the required count offset:
  \[
     T^t A=T^t(2^\nu m),\qquad Q_t(2^\nu m)=\mu+Q_t(A)               \tag{1}
  \]
  for some $t\ge0$. If (1) holds, the late return dates are precisely those with
  \[
      2^{i-\nu}A\bmod 3^\mu\ \in\
           \{3^\mu-2^\mu,\;3^\mu-2^{\mu-1}\}.                         \tag{2}
  \]
  Their density among dates is exactly $3^{1-\mu}$. Equation (1) is an actual finite-witness predicate on a fixed ordinary pair. The theorem does not give an algorithm that decides its negative case.

For each fixed $m$ there is an integer $D_m$ independent of the address such that every infinite return set has $\mu\le D_m$. There are at most $O_m((1+i)^{D_m})$ individual integers $x\in[2^im,2^i(m+1))$ satisfying $x\simeq2^im$. Thus even allowing noncoherent choices of $x$ at each date leaves a polynomial population in an exponentially wide interval.

## Uniform finite grades without a preceding successful edge

The finite-target proof in [the dyadic prefix theorem](DYADIC_PREFIX_FUSION_RAYS.md) applies separately to each $x\simeq2^im$ in this interval, without requiring any earlier successful date. In an escaping component, $J(x)=J(m)$ and $x/\xi(x)\le(m+1)/\xi(m)<1$. In a cyclic component, $D(x)=D(m)+bi$ and $\log_2 x-i$ is bounded uniformly. Hence all such $x$ visit a single fixed finite set after at most $D_m$ odd departures. If $q\le D_m$ and $z$ is the first chosen target, the clock $t$ satisfies $3^q x\le 2^t z\le 4^q x$. Thus $t=i+O_m(1)$. The positions of at most $D_m$ odd letters, together with $t$ and $z$, specify $x$ by the affine word identity. This gives the claimed polynomial count.

On an unbounded sequence of returning dates, the real limit of the rescaled affine words in the preceding theorem gives $3^q\beta\in\mathbb Z[1/2]$ for some $q\le D_m$. This proves finiteness off $\mathbb Z[1/6]$ and the uniform bound on $\mu$.

## The two residues

For $\mu=0$, both arms begin with $i-\nu$ halvings, after which they are $A$ and $2^\nu m$. A common witness at any earlier clock persists to that clock, proving the assertion. Now suppose $\mu\ge1$. Fix a unit residue $1\le r<3^\mu$ attained by $2^{i-\nu}A$, and put $w=-r/3^\mu$. Along those dates
\[
              \lfloor2^i\beta\rfloor=2^{i-\nu}A/3^\mu+w
                    \longrightarrow w\quad\text{in }\mathbb Z_2.
\]
The shortcut map extends by the same parity rule to rational binary integers. While $-1<w<0$, either shortcut strictly increases the real value, and the denominator always divides $3^\mu$. The orbit must therefore reach zero or enter the positive reals. In the latter case it has infinitely many odd departures. Any fixed finite parity prefix is reproduced at all sufficiently late dates of this residue class, with all the corresponding positive ordinary states tending to infinity. Prefixes with more than $D_m$ odd departures exclude a late return by the preceding finite-target bound.

The complete inverse tree of zero *inside* $(-1,0)$ is explicit. Its unique direct preimage is $-1/3$. The two preimages of $-1/3$ are $-2/3$ and $-5/9$. At or below $-1/2$ the even inverse $2y$ is outside the open interval, whereas the odd inverse $(2y-1)/3$ stays inside and below $-1/2$. Each subsequent branch is therefore a single repeated odd inverse. Since adding one conjugates this inverse to multiplication by $2/3$, the two sites of exact denominator $3^\mu$ that reach zero are
\[
                    -1+(2/3)^\mu,\qquad -1+2^{\mu-1}/3^\mu.
\]
Both use exactly $\mu$ odd departures. This includes $\mu=1$, with the second site using an initial even step. The two numerators give exactly (2).

For either zero-reaching residue take the fixed shortcut clock $s$ at which $w$ reaches zero. The affine word law on its binary cylinder gives
\[
       T^s\lfloor2^i\beta\rfloor
         =3^\mu 2^{-s}\bigl(\lfloor2^i\beta\rfloor-w\bigr)
         =2^{i-\nu-s}A
\]
for all late dates in that residue. Halve the remaining $i-\nu-s$ times. At clock $i-\nu$ the two arms are $A$ and $2^\nu m$, with odd counts $\mu$ and zero respectively. Any earlier witness extends to this clock and any later witness is precisely (1). Finally, two generates all $2\cdot3^{\mu-1}$ units modulo $3^\mu$, giving the claimed density and ultimate periodicity.
