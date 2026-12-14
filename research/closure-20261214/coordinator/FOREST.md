# A simultaneous bound for all minima and all escaping orbits

**Proposed written theorem.** The depth-free bound of [COVER](COVER.md) holds for entire collections of targets together. In particular, take every positive integer, stop at the first visit to the minimum of its entire future, and collect all log corrections up to these stops. The open $r$-neighborhood of the **closure** of this set has length $O(1/\sqrt{\log(1/r)})$. The same bound applies to all full corrections of all escaping positive integers together. The argument allows unrelated stopping times and has no hypothesis on their growth.

[PR 229, SHARP](https://github.com/GettysburgResearch/collatz/blob/46657d97a124a06125db19a9890f46edc367a3a3/research/pursuit-20261211/arithmetic/SHARP.md) already includes the union bound for each stopping rule, including the rule for minima, without the sparsity condition. We state explicitly the sum over labeled parts away from the empty marks for use in [PRODUCT](PRODUCT.md). The proof here uses the elementary group count and pair input of COVER.

## Formulation

Use $S$ on positive odd integers, $T$ on all positive integers, and the notation of COVER. Initial even halvings have zero cost. Fix a set $D$ of positive odd targets with
$$
         \#(D\cap[1,X])\le C X^{1-\rho},\qquad 0<\rho\le1.         \tag{1}
$$
For each positive odd $x$ stop at its first visit to $D$, possibly at date zero. If the trajectory never visits $D$, include its entire infinite future when it escapes, and omit it when eventually periodic. Write $\mathcal X$ for the included starts. Define
$$
 U(x)=\prod_{i<\tau(x)}\frac{3S^i x}{3S^i x+1},
 \qquad R(x)=1-U(x),\qquad h(x)=U(x)/x.
$$
All paths here, including the shortcut versions through the stopping state, have distinct states. In fact, if an even state repeated before an odd stop then its next odd state would repeat by the stopping time. Repetition strictly before first arrival in the odd map precludes such an arrival. Thus $U(x)\ge c_*>0$ by packing. Write $K$ for the closure of $R(\mathcal X)$. Partition $\mathcal X$ by first target, using one part per component for the escaping starts that avoid $D$. Here two such starts share a component if their paths meet. Let $K_b$ denote the closure within a part $b$.

For $0<r<1/4$ and $J=\log_2(1/r)$,
$$
    |V_r(K)|+\sum_b|V_r(K_b)\cap[2\sqrt r,1]|
                       \ \ll_{C,\rho}\ J^{-1/2}.                 \tag{2}
$$
The omission near zero in the second term matters. Infinitely many parts can contain the empty mark. The first term alone also applies after replacing $R$ by $-\log_2 U$, with the obvious change to the ambient interval. The second term permits independent translations of the parts, provided one cuts away their original neighborhoods of zero before translating. These assertions concern the geometry of the supports. They do not prove that the set of escaping starts is empty.

## Proof

The following modifications give the full proof from [COVER §§1–4](COVER.md). In each part supply an integer index $n(x)$ decreasing by one under every odd step before the stop. For a finite stop use the remaining number of odd steps. Otherwise choose a reference on its escaping ray and set $n(x)=i-j$ when $S^i x=S^j v$ for the reference $v$. This is independent of the meeting since the path does not repeat. The labels $(b,n)$ range over a countable set. Let the large-seed unions use all starts of each label and sum **over both indices**, allowing arbitrary integer $n$.

For a point of one union choose a covering start $x\le Q$ with maximal $h(x)$, which exists by finiteness. Only starts with a nonempty continuation are used. In an octave $X=2^l$ reduce the synchronization deadline $m$ from $\lfloor l/3\rfloor$ to $\lfloor\gamma l\rfloor$ for sufficiently small $\gamma>0$ depending on $\rho$. There are
$$
             O_C\big( 2^m (3X\,2^m)^{1-\rho}\big)
                          \ll_C X^{1-\rho/2}                      \tag{3}
$$
positive starts up to $3X$ meeting $D$ before $m$ shortcuts. Indeed the possible targets are at most $3X\,2^m$ in size and each has at most $2^{m+1}$ predecessors at these dates. This bound applies also to the early exceptions at the two grouped representatives in COVER. Take $\gamma\le\rho/4$.

The grouping by the states at time $d\le m/2$ and their odd counts is unchanged. All starts of a group avoiding the early exceptions have the same label if they have a mark at all. To see this, append any necessary even halvings at the common endpoint to reach the same odd integer $w$, with the same number $q$ of odd departures. For a common shortcut date $t$ there,
$$
                       h(x)=3^q 2^{-t}h(w).
$$
Thus $h$ is constant in the group as well. If the even near-neighbor $v$ of the comparison in COVER synchronizes with the group by time $m$ and has not hit $D$ sooner, then $v/2^e$, $e=v_2(v)$, is an included odd start with the same label and with $h(v/2^e)=2^e h(x)$. It is within the source cap. Its interval covers the original one, contradicting maximality of $h$. In applying this argument, if $v/2^e$ itself is the first target with no earlier odd departure, then the common count through the target is zero. This cannot occur from an odd start $x$ with a nonempty continuation.

Now use the conditional pair estimate in COVER and (3). For a possibly smaller $\theta>0$ depending on $\rho$ the total length of the large-seed unions over all labels is $O_{C,\rho}(L^{1-\theta}\sqrt{\log(2Q)})$. In particular (6) of COVER holds after summation over parts as well. This argument uses no multiplicity factor for the number of possible terminals.

For a forward edge from $x$ to $Sx$ before stopping one has exactly
$$
                         R(x)-R(Sx)=h(x)/3 .
$$
Along an infinite included orbit $R(S^j x)\to0$ by summability of its log corrections. The same telescope therefore holds, with consecutive intervals indexed now in **decreasing** order of their starting levels as one follows the forward path. Equations (4)–(5) of COVER use only simple-path packing and remain valid. In the large-step proof (8)–(10), each exception interval can still be charged to just one integer over **all** parts since the continuation and mark of each integer are unique. On a finite stopped path the gap argument is unchanged. On an infinite path each later forward state with a large term and a level above $(1-\eta)$ times the current level is reached by the end of the short observed segment, by the same estimate on its last partially completed gap. The descending geometric summation works on every finite selection, so also for the entire path.

Apply the telescope to points $R(x)+[r,2r]$ with $R(x)\ge\sqrt r$. The union lengths of these sets **summed over parts** are bounded by (6)–(7) of COVER and (3) above exactly as for a single root. The same two translations cover their open $r$-neighborhoods, and passing to the closure within a part does not increase that open neighborhood. This gives the sum in (2) for small $r$. In the total union the remaining segment near zero costs at most $2\sqrt r$. Open neighborhoods of a union and its closure coincide. For $r$ bounded away from zero there are uniformly boundedly many parts contributing to the sum, since $R(x)\ge 2\sqrt r-r$ requires visiting a state at most a fixed bound by packing. This proves (2).

## Three specializations

* With $D$ empty the result covers all infinite corrections on escaping components, summed over components away from zero. With $D$ the odd periodic points it covers all starts up to the first visit to a cycle, including all escapes up to infinity. The union of periodic points satisfies (1) by [packing](ENVELOPE.md#elementary-packing).
* Let $D$ be the positive odd $a$ with $T^j a\ge a$ for every $j$. These are exactly the possible absolute minima. Every orbit has a least state and the first visit to $D$ is its first visit to that minimum. For $a\in D$ above 200, $a\le T^m a\le a(3+1/200)^{Q_m(a)}/2^m$. Hence $Q_m(a)>3m/5$. Taking $m=\lfloor\log_2 X\rfloor$ on $[X,2X)$ and using the parity count of COVER proves (1). This gives the simultaneous minimum statement without assuming that the minimum is 1.
* For a single fixed first target one can restrict the argument to its part. More generally if a stopping family is specified by one of the above rules and the part of interest has positive correction bounded away from zero, the sum in (2) can be used directly, without taking a worst-case bound separately for each part.
