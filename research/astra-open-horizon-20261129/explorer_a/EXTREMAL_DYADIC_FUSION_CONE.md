# The extremal dyadic fusion cone of each positive integer

Let \(x\simeq y\) mean a genuine ordinary meeting after the same number of shortcut steps with the same number of odd departures. For each fixed positive integer \(m\), put
\[
 D_m=\bigcup_{k\ge0}2^{-k}\{x\ge1:x\simeq 2^km\},\qquad
 A_m=\{\beta>0:\lfloor2^k\beta\rfloor\simeq2^km\text{ for infinitely many }k\}.
\]
Define the extended corrected height
\[
 H_m=\lim_{t\to\infty} 2^tT^t m/3^{Q_t(m)}\in(0,\infty].
\]
The limit increases by the affine word identity. It is the finite outgoing product \(\xi(m)>m+1\) on escape by uniform reciprocal packing, and is infinite on every eventually cyclic positive orbit by each cycle's positive correction. Use the order topology on \((0,\infty]\).

**Unconditional written theorem.** The literal closure of the dyadically rescaled ordinary fusion partners is
\[
                 \overline{D_m}= A_m\sqcup\{H_m\},\qquad
                 H_m=\sup A_m=\lim_{k\to\infty}2^{-k}
                          \sup\{x:x\simeq 2^km\}.                      \tag{1}
\]
Throughout the positive finite real line the return times are ultimately periodic. The finite elements of \(A_m\) lie in \(\mathbb Z[1/6]\), and the exact return density at odd denominator \(3^r>1\) is \(3^{1-r}\). In the compact space in (1) the Cantor–Bendixson rank of every \(\beta\in A_m\) is **exactly its reduced exponent \(r\) of three in the denominator**. The remaining point \(H_m\) has rank \(\omega\), whether finite or infinite. Even if \(H_m\) is a rational number on a hypothetical escape, it has no successful floor date. For a finite bound \(B<H_m\) the occurring ranks in \((0,B]\) are bounded in terms of \(B,m\).

The [previous fixed-anchor theorem](FIXED_DYADIC_ANCHOR_RETURNS.md) treated one unit interval and the [survival spectrum](ORDINARY_SURVIVAL_SPECTRUM.md) treated the real corrections in an escaping component. The cone here uses one unconditional predicate on positive integers and includes arbitrary positive cycles.

## Compact intervals and the fixed pair

For a compact interval \(I\subset(0,H_m)\), each \(x\simeq2^k m\) with \(2^{-k}x\in I\) visits a fixed finite positive target set after a bounded number of odd departures. In the escaping case its odd date is \(J(m)\) and \(F(x)=x/(2^kH_m)\le\max I/H_m<1\). Uniform reciprocal packing forces a bounded odd site, whose date fixes the odd count. In the cyclic case fix a cycle site \(z\), raw period \(a\), and number \(b\) of odd departures per lap. The invariant \(\mathcal D(x)=b t_x-a q_x\), using the first visit to \(z\), obeys \(\mathcal D(x)=\mathcal D(m)+bk\). The bounded simple-prefix correction in
\[
 t_x=\log_2(x/z)+q_x\log_2 3+O(1)
\]
therefore bounds \(q_x\), as \(a-b\log_2 3>0\). In both cases the upper count is bounded using the upper endpoint alone. All normalized partners are also bounded away from zero: on escape \(F\) has an absolute positive lower bound by packing; in the cyclic case the same displayed identity gives \(\log_2x-k\ge-O_m(1)\). These are the finite-target arguments of the [dyadic-prefix theorem](DYADIC_PREFIX_FUSION_RAYS.md).

Consequently the fixed-anchor proof applies to every \(0<\beta<H_m\). An unbounded returning subsequence has bounded crossing grade and hence \(\beta\in\mathbb Z[1/6]\). For \(\beta=A/(2^\nu3^r)\), with \(\nu\ge0\) and \(3\nmid A\) if \(r>0\), the exact test is
\[
       T^tA=T^t(2^\nu m),\qquad Q_t(2^\nu m)=r+Q_t(A)                \tag{2}
\]
for some \(t\ge0\). The two zero-reaching signed shadows in the fixed-anchor theorem give the return density \(3^{1-r}\) if \(r>0\); at \(r=0\) all late dates return precisely when (2) holds. Sufficiency of (2) and these explicit dates use only the signed finite-word calculation and hold for every positive address. On escape there are no floor returns at \(\beta=H_m\): such a partner would have \(H(x)=2^kH_m\) and \(H(x)-x<1\), whereas the true defect is strictly above one. At \(\beta>H_m\) all sufficiently late floor values exceed their candidate height, so they fail. The combined statements give ultimate periodicity on the whole line.

After \(j\ge1\) odd departures from \(m\), choose a raw clock \(t_j\) at a ternary unit \(y_j\), for example just after the \(j\)-th odd departure and its trailing halvings. Then
\[
                 \beta_j=2^{t_j}y_j/3^j \ \uparrow\ H_m .
\]
These are actual recurrent addresses of exact odd denominator \(3^j\). For \(A=2^{t_j}y_j,\nu=0\), the two arms in (2) meet at \(y_j\) at clock \(t_j\) with counts zero and \(j\). Every recurrent address is a limit of dyadic partners by definition. The level sets \(2^{-k}\{x:x\simeq2^km\}\) are nested by doubling. On escape all their elements are strictly below \(H_m\). This proves the extremal equalities in (1) on both types of orbit.

## No extra closure points and exact ranks

We give details since the closure allows arbitrary choices of partners, without any floor coherence. Assume \(\beta_i\in A_m\) are distinct and converge to a point of \(I\). After restricting \(I\) slightly away from its upper physical endpoint, the possible odd denominators \(3^{r_i}\) are uniformly bounded: take arbitrarily late floor returns at each \(\beta_i\), apply the preceding finite-target grade bound, and use the fixed-grade compactness argument of the dyadic-prefix theorem. Extract a fixed \(r=r_i\), and write \(\beta_i=A_i/(2^{\nu_i}3^r)\) in lowest terms. Then \(\nu_i\to\infty\) and \(A_i\) is odd. Each pair satisfies (2).

The \(A_i\) themselves reach a finite set of targets after bounded odd count. On escape, (2) gives \(J(A_i)=J(m)+r\) and \(F(A_i)=\beta_i/H_m\), so the finite-target argument applies. On a positive cycle, (2) gives \(\mathcal D(A_i)=\mathcal D(m)+b\nu_i+ar\); now \(\log_2 A_i-\nu_i\) is bounded, and the same simple-prefix correction argument applies. Extract one fixed reached site \(z\), one odd count \(q\), and a fixed offset \(d\) of its raw reach time from \(\nu_i\), using \(3^q A_i\le2^{\nu_i+d}z\le4^q A_i\). Because \(A_i\) is unbounded and odd, \(q\ge1\).

Of the \(q\) odd positions before this time, extract a subsequence on which each position minus \(\nu_i\) is constant or tends to minus infinity. There are \(q'\ge1\) positions of the latter kind because the first is zero. Choose \(d'\le d\) so the suffix from \(\nu_i+d'\) to \(\nu_i+d\) is fixed and contains exactly the other \(q-q'\) odd departures. At \(\nu_i+d'\) the state is a fixed integer \(y\), uniquely determined by this suffix and \(z\). It is a ternary unit, as a previous odd departure occurred. The normalized affine formula through this clock gives
\[
             \lim_i\beta_i=\frac{2^{d'}y}{3^{r+q'}} .                \tag{3}
\]
All earlier correction terms vanish after division by \(2^{\nu_i}\), because all their odd positions are \(\nu_i-\omega(1)\). This limit is itself recurrent. To check (2), put \(d_+=\max(d',0)\), \(d_-=\max(-d',0)\). At time \(\nu_i+d'\) on the original pair (2), the arms are \(y\) and \(T^{d_+}(2^{d_-}m)\), with count difference \(q'-Q_{d_+}(2^{d_-}m)\) in the first arm minus the second. Any witness can be extended past this date. For the new pair \(2^{d_+}y,2^{d_-}m\), use \(d_+\) initial steps, putting it in exactly those states, with the first arm's count reduced by \(q'\). The continued witness therefore has the required offset \(r+q'\). Removing any common initial powers of two in the displayed representation only removes equally many halvings. Since \(3\nmid y\), (3) has exact denominator exponent \(r+q'>r\).

The dyadic members of \(A_m\) are exactly \(D_m\), by doubling and the exact dyadic test. Thus the preceding limit argument proves the remaining closure assertion. It also shows that any accumulation point below \(H_m\) of addresses of denominator exponent at least \(r\) has exponent at least \(r+1\). Conversely every address of exponent \(r\ge1\) is a limit of distinct recurrent addresses of exponent \(r-1\). Write it as \(A/(2^\nu3^r)\), take arbitrarily large \(e\) with \(2^e A\equiv4,7\bmod9\), and put \(y_e=(2^eA-1)/3\). This odd ternary unit reaches \(A\) in \(e\) shortcut steps with odd count one. Appending the witness in (2) proves (2) for
\[
                   \frac{y_e}{2^{e+\nu}3^{r-1}}
                        \ \longrightarrow\ \frac{A}{2^\nu3^r}.
\]
The high ranks \(\beta_j\) approach \(H_m\). Induction now identifies every finite derived set with the addresses of at least that denominator exponent together with \(H_m\). Their intersection is exactly \(H_m\); its next derivative is empty.

On escape the primitive addresses in a fixed positive grade \(r\) can equivalently be read as \(H_mF(y)\) over the ternary-unit sites of date \(J(m)+r\). Indeed (2) gives this representation in one direction. Conversely for such \(y\), write \(H(y)=2^c3^rH_m\). After the appropriate initial dyadic lifts the two independent clocks to a common future site agree by the height equality and date difference, giving (2). At grade zero ternary nonunits are also allowed as isolated addresses. An ordinary mechanism forcing \(\sup D_m=\infty\) for every \(m\) would rule out escape. No such lower bound, nor an exclusion of additional positive cycles, follows from this reconstruction. These are written proofs.
