# Trading disjoint windows for higher moments

**Proposed written result.** Use the notation of
[OVERHANG](OVERHANG.md) and its estimate (2). Impose in addition
\[
                     \max_{b\bmod M}\Pr(D=b\bmod M)<1/Q          \tag{1}
\]
for each triple. This implies the collision inequality there.
In particular (1) holds for the binary fixed-count examples in
that note.

For every fixed \(1<q<\infty\), uniformly in the prescribed
schedule,
\[
 \boxed{\displaystyle
       \log\|g_{n,j}\|_q\le o_q(n)+
           C_q j\min\{1,(j/n)^{\eta_q}\}.}                       \tag{2}
\]
If \(\eta\) is the exponent in OVERHANG (2), one may take
\[
      N=\lceil q-1\rceil,\qquad
             \eta_q=\left((1+1/\eta)^N-1\right)^{-1}.
\]
The powers are included to expose the loss at high moments.

The input to this argument is just an \(L^2\) estimate on
slightly longer trit tests, and a maximal-mass bound at the
usual depth. In particular we do not take absolute values in a
character expansion for q-th moments. The extra trits will
absorb the whole address of a possibly correlated continuation.

## 1. Two changes of measure

Let \(\pi\) be the original independent digit law for a finite
list, let \(\mu\) be *any* law on lists supported there, and
write d for \(D_{\rm KL}(\mu\Vert\pi)\). The law \(\mu\) need
not have independent digits. Write \(D_\mu(Y)\) for the entropy
deficit of the trit residue Y at full test depth \(R+j\) under
\(\mu\), namely
\((R+j)\log3-H_\mu(Y)\). Then
\[
         \log\|g_{n,j}\|_q
          =\max_\mu\big\{(1-1/q)D_\mu(Y)-d\big\}.               \tag{3}
\]
Indeed prescribing the law of Y minimizes d at the unchanged
conditional law in each fiber, by the relative entropy chain
rule. The remaining variational identity is Gibbs' formula on
the finite set of trit residues, with optimum proportional to
the q-th power of their original probabilities.

Take any contiguous split \(A B C\) of the list, allowing
A or C empty. Put \(\pi=\pi_A\pi_B\pi_C\), and let
\(d_A,d_B,d_C\) be the successive relative entropy costs with
respect to the three product laws, conditioning on all preceding
digits and taking expectations. Then \(d=d_A+d_B+d_C\).
For a segment S write \(R_S\) for its total trit depth and
\(Y_S\) for its affine intercept. We claim
\[
 D_\mu(Y)
 \le d_A+2d_B+d_C+o(n)+
           \log\|g_{B,R_C+j}\|_2^2 .                            \tag{4}
\]
Here \(g_{B,s}\) is the address density of the specified B
list with s extra trits under the original independent law.

To prove (4), the first \(R_A\) trits are determined by A.
Their deficit is at most \(d_A+o(n)\). Indeed the reference
density at this depth has log supremum \(o(n)\), by
OVERHANG §2 applied to (1), and relative entropy does not
increase under a function. Uniformity for shorter pieces
follows by taking the maximum of the error up to n.

For the remaining digits, conditioning on all of A gives an
upper bound on their conditional deficit. Given A, their
residue is, up to a known unit and translation,
\[
                Y_B + 3^{R_B} M_B^{-1}Y_C
                           \pmod{3^{R_B+R_C+j}},
\]
where \(M_B\) is the product of M's in B. Compare the joint law
of the indicated extended \(Y_B\) and C to Haar on those trits
times \(\pi_C\). Every translate of Haar is Haar, so the
indicated sum under the reference is Haar. The joint relative
entropy cost is at most the deficit of this extended \(Y_B\)
plus the conditional cost of C given A and B. Indeed giving
all of B can only increase the expected conditional cost of C.
Average over A to obtain \(d_C\) for this second term. For the
first one apply (3) at order two to B conditionally on A.
Its expected deficit is at most
\(2d_B+\log\|g_{B,R_C+j}\|_2^2\), proving (4).

## 2. Choosing an inexpensive window

For \(j=0\) the claim follows directly from OVERHANG §2. For
\(j\ge n\) it follows by paying at most \(j\log3\) beyond that
supremum bound. Suppose \(1\le j<n\). Put \(x=n/j\),
\(t=\eta_q\), and
\[
       u_i=t\big((1+1/\eta)^i-1\big),\qquad 0\le i\le N .
\]
Thus \(u_0=0,\ u_N=1\) and
\(\eta u_i-(1+\eta)u_{i-1}=t\). We can assume x exceeds
a large constant depending on q and the family. In the
complementary range just pay \(j\log3\) and enlarge \(C_q\).

Take disjoint consecutive windows from the right by cutting
at distances zero and \(\lfloor j x^{u_i}\rfloor\) for
\(1\le i\le N\). For window i as B we have
\[
      |B|\gg_q j x^{u_i},\qquad
       R_C+j\ll_q j x^{u_{i-1}}.
\]
Consequently the final term of (4) is at most
\(o_q(n)+O_q(j x^{-t})\) in **each** window by OVERHANG (2).

The \(d_B\)'s for these windows add to d, since conditioning
in (4) uses all earlier digits. Choose a window with
\(d_B\le d/N\). For this choice (4) gives
\[
 (1-1/q)D_\mu(Y)-d
   \le \frac{(q-1)d_B-d}{q}
                   +o_q(n)+O_q(jx^{-t})
   \le o_q(n)+O_q(jx^{-t}).
\]
This proves (2) by (3). The window choice can depend on
\(\mu\). No event involving the realized word is used to make
that choice.

## 3. Bias of an appended part and exceptional targets

Append an arbitrary **independent** random reverse word of
grade j, with no entropy or length hypothesis on that word,
and test the combined address at its usual total trit depth
\(R+j\). Its density h is a convex combination of translates
of \(g_{n,j}\), so (2) still bounds \(\log\|h\|_q\).

For every \(a,L>0\) there is \(\epsilon_0>0\) such that for
every fixed \(0<\epsilon<\epsilon_0\), \(j=\lfloor\epsilon n\rfloor\)
and all sufficiently large n,
\[
            \operatorname{Haar}\{y:h(y)>e^{a j}\}
                               \le e^{-L j}.                    \tag{5}
\]
Take q with \(q a>2L\), then take \(\epsilon_0\) small enough
in (2) and apply the moment inequality. The assertion is
uniform over even a deterministic all-ones suffix. It
distinguishes the order of a low and high frequency phase.
In the other order j leading reverse ones force a single
class on the first j trits, so their \(L^q\) cost is already
at least \((1-1/q)j\log3\).

For an arbitrary fixed target y, even (5) can leave its one
class exceptional. The cost of going to a single point by
Hölder grows with \((R+j)/q\) while the gain in (2) deteriorates
rapidly as q increases. This argument does not justify
interchanging \(q\to\infty\) with \(\epsilon\to0\).
