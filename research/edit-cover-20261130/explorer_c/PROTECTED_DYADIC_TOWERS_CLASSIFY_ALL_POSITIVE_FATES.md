# Protected dyadic towers classify all positive fates

Write \(T(n)=n/2\) for even \(n\) and \(T(n)=(3n+1)/2\) for odd \(n\). Two ordinary positive integers are **counted siblings** if they reach the same positive integer after the same number of shortcut steps, with the same number of odd departures. Call a positive odd \(x\) **protected** if, for every \(j\ge0\), the integer \(2^jx\) is the smallest positive member of its counted-sibling class. A forward component consists of the positive integers whose forward paths have a common future, allowing different arrival times.

**Theorem.** The basin of a positive cycle with \(k\) odd members has exactly \(k\) protected odd sources. An escaping positive component has exactly one protected odd source at each integer grade and therefore infinitely many. The standard component has precisely the protected odd source \(1\). Consequently the Collatz conjecture is equivalent to the following ordinary descent assertion:
\[
  \forall x>1\text{ odd},\quad
    \exists j,t\ge0,\ 0<y<2^jx:\quad
    T^t y=T^t(2^jx),\qquad
    q_t(y)=q_t(2^jx),                                                \tag{1}
\]
where \(q_t\) counts actual odd departures. The classification identifies protected sources among all basin members, including transients.

## Comparing true dyadic lifts at a positive cycle

Choose a positive odd point \(b\) of the cycle, with primitive raw period \(P\) and odd count \(k\). For each odd basin member \(x\), choose its first visit to \(b\) under the odd map \(U(x)=(3x+1)/2^{v_2(3x+1)}\). Let \((t_x,q_x)\) be the raw and odd clocks to that visit, using \((0,0)\) for \(x=b\). Put
\[
  s(x)=q_x\pmod k,\qquad
  A(x)=x\,2^{-t_x+(P/k)q_x}.
\]
These quantities are unchanged if the chosen visit is extended by whole laps. Every residue \(s\) occurs on the cycle.

Two odd positive \(x,y\) in the basin have dyadic lifts which are counted siblings **if and only if** \(s(x)=s(y)\). When the residues agree, choose nonnegative lap numbers so the resulting odd clocks \(Q\) to \(b\) agree. Denote the resulting raw clocks by \(T_x,T_y\). For any \(L\ge\max(T_x,T_y)\), the lifts \(2^{L-T_x}x\) and \(2^{L-T_y}y\) reach \(b\) at the common clocks \((L,Q)\). Their physical ratio in the order \(y,x\) is \(A(y)/A(x)\). Conversely, if any two such lifts meet with equal clocks, extend their common state to \(b\). This gives the same odd residue, and the ratio of the two starts is again \(A(y)/A(x)\). In particular, equality of \(A\) within a residue forces the odd numbers to be equal. Factoring the initial power of two from any competing ordinary integer shows that a protected odd source is exactly a minimum of \(A\) in its residue.

Every residue has an attained minimum. Along the first-hit odd path write \(u_0=x,\ldots,u_{q-1}\) for its distinct odd departures, with \(q=q_x\), \(t=t_x\), and put \(R=2^{P/k}/3\). Positivity of the accumulated affine correction on a cycle gives \(2^P>3^k\), hence \(R>1\). Telescoping the multiplicative correction along the path gives
\[
 A(x)= bR^q\prod_{i<q}\frac{3u_i}{3u_i+1}
      \ge b R^q\exp[-(1+\log(q+1))/3].
\]
Indeed the reciprocal sum of \(q\) distinct positive integers is at most \(1+\log(q+1)\). The right side tends to infinity, so only bounded odd depths need be considered at a minimum.

For each fixed admissible odd depth \(q\), use inverse gaps \(e_1,\ldots,e_q\) from \(b\) outward and \(E_i=e_1+\cdots+e_i\). Then
\[
 A(x)=R^q(b-\beta),\qquad
 \beta=\sum_{i=1}^q 3^{i-1}2^{-E_i}.
\]
The empty path is immediate. For \(q\ge1\), take a sequence of genuine first-hit words with \(\beta\) tending to its supremum. If this supremum is unattained, pass successively to constant-coordinate subsequences until the first coordinate which tends to infinity. If all coordinates could be fixed the supremum would be attained. At a first divergent coordinate the remaining finite tail in \(\beta\) tends to zero. Thus the supremum equals the contribution of its fixed preceding prefix. But every member of this subsequence has a strictly positive further contribution, a contradiction. Hence the supremum is achieved among actual positive first-hit paths, proving the assertion at each depth and therefore in each residue. Distinct odd sources cannot tie within a residue, which gives exactly \(k\) protected sources.

Every actual odd value is isolated within its residue, even when it is not the minimum. In fact the finite accumulation values of a residue \(s\) are exactly
\[
   \{ R^d A(z): d\ge1,\ z\text{ an odd ternary unit in the basin},
                     \ q_z+d\equiv s\pmod k\}.
\]
A sequence with finite limit again has bounded first-hit depth. At a first divergent gap after a fixed prefix of length \(r\), the last prefix state \(z\) is a unit and the limit is \(R^{q-r}A(z)\). Conversely, at such a \(z\) take one arbitrarily large legal inverse exponent with unit output and then \(d-1\) bounded unit exponents. The new part of this fixed-depth path tends uniformly to infinity as the first exponent grows, so it adds no earlier visit to \(b\). Its values approach \(R^dA(z)\) strictly from below. If this were \(A(x)\) for an actual same-residue odd \(x\), clearing powers gives \(z=3^d2^m x\) with \(m\in\mathbb Z\), impossible for a ternary unit. In particular every positive odd source of *every* fate has a two-sided interval of radius \(\delta_x2^j\) about \(2^jx\) free of distinct counted siblings, for some fixed \(\delta_x>0\). In the cyclic case, use the isolated \(A(x)\) and the exact ratio at a counted meeting. The escaping case follows below.

## Escaping and standard components

For an escaping positive component use the signed grades \(g\), homogeneous height \(H\), and ratio \(F(x)=x/H(x)\). Equal height is equivalent to counted siblinghood within the component and \(H(2x)=2H(x)\). Thus true dyadic lifts of two odd sources have a counted meeting exactly when the sources have equal grade. At aligned height their ratio is the ratio of their \(F\)-values. Each grade has an attained unique odd minimizer, and every integer grade occurs. This proves the escaping assertion. [Fixed ordinary minima and the compactness proof](FIXED_ORDINARY_MINIMA_ON_ENTIRE_DYADIC_TOWERS.md).

At \(b=1\) the primitive counts are \((P,k)=(2,1)\). One legal odd inverse \(x=(2^e z-1)/3\) multiplies \(A\) by
\[
   \frac43\left(1-\frac1{2^ez}\right)\ge1 .
\]
Here \(2^e z=3x+1\ge4\), with equality in the displayed inequality exactly when \(x=1\). Since \(A(1)=1\), every odd standard source \(x>1\) has \(A(x)>1\). Such a source has an explicit competitor in (1). Write \((t,q)\) for its first visit to \(1\), choose any \(j\ge\max(0,2q-t)\), and set \(a=j+t-2q\). Then \(2^a<2^j x\) by \(A(x)>1\). The start \(2^a\) makes \(a\) even steps followed by \(q\) standard laps; \(2^j x\) makes \(j\) even steps followed by the native first hit. Both reach \(1\) at raw time \(j+t\) with exactly \(q\) odd departures. This also proves (1) for every individual odd standard source without any information about the other components. A standalone Lean kernel proves the choice \(j=2q\), \(a=t\) for any actual odd first edge from \(x>1\) followed by a path to one. It verifies the two ordinary paths, their full clocks, and the strict physical inequality. [Lean source](ProtectedTower.lean).

Every ordinary component either reaches a positive cycle or escapes, since a repeated forward state is periodic from its first return and an infinite path confined infinitely often to a bounded interval repeats. The point \(1\) lies in the standard component. Any other component therefore supplies a protected odd source greater than one, proving the reverse implication of (1).

## Exact finite certificates at the original odd source

There is a further equivalent form requiring no search through dyadic lifts. At \(z=U^q x\) let \(\beta_x(q)\) be the normalized offset of the length-\(q\) inverse odd word from \(z\) back to \(x\). Then \(x\) has a witness in (1) if and only if, at some finite \(q\), an actual positive inverse word from \(z\) of exactly \(q\) odd steps has \(\beta>\beta_x(q)\).

Indeed, if its outer source is \(v\) and its raw clock \(t_v\), while the native raw clock is \(t_x\), the affine identities give
\[
  2^{-t_v}v=3^{-q}(z-\beta)<3^{-q}(z-\beta_x(q))=2^{-t_x}x .
\]
Align clocks by adding initial powers of two to the sources. Conversely factor any smaller sibling of a lift as \(2^l v\) with \(v\) odd. Continue its counted meeting forward to an odd state late enough that both initial even tails have been traversed. The two paths then have equal odd count from their odd sources and the strict physical comparison gives exactly the offset inequality above.

The open construction is to find a larger offset for every fixed positive odd \(x>1\) without assuming it reaches the standard cycle. Division-minimality and the comparison of the raw clocks at a fixed odd depth have a detailed finite-word theory. The normalized inequality here compares ordinary sources after the raw clocks have been equalized by true initial even steps. [Weaver, inverse minima](https://rstation.ai/problems/collatz/papers/1); [Balanced inverse minima and comparison gates, §3](https://rstation.ai/problems/collatz/papers/139/v2).
