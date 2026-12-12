# Exact trit entropy with a stationary side process

This proposed theorem extends [ERGODIC](../surplus/ERGODIC.md)
to conditional entropy and gives a capacity statement for legal
inverse words. All entropies and logs are binary,
\(\gamma=\log_2 3\).

Let \((E_i,V_i)_{i\in\mathbb Z}\) be jointly stationary ergodic.
The gaps \(E_i\) are positive integers of finite mean. The side
symbols \(V_i\) have countable alphabet and finite entropy.
Put \(Y_n=\sum_{j=1}^n3^{j-1}2^{-E_1-\cdots-E_j}\bmod3^n\)
and \(h=h(E,V)-h(V)\), the conditional entropy rate.
Then
\[
  \boxed{\quad
  \lim_n n^{-1}H(Y_n\mid V_{1:n})
   =\lim_n n^{-1}H(Y_n\mid V_{\mathbb Z})
   =\min(\gamma,h).\quad}                                        \tag{1}
\]
No independence of the side information from E is assumed.
In particular \(H(E_{1:n}\mid Y_n,V_{1:n})/n\to(h-\gamma)_+\).

## 1. Independent blocks in a countable environment

Here is the version of [QUENCHED](QUENCHED.md) that we use.
Fix a positive integer L. Given a stationary ergodic sequence
of countable labels \(A_i\), independently sample blocks of
L gaps, the law of each block prescribed by its label. Assume
the total \(t_i\) in a block is fixed by that label and
\(\mathbb E t_i<\infty\). Write \(k_i\) for the collision
entropy of its prescribed law. Conditional on almost every
environment, for m complete blocks,
\[
  \liminf_m m^{-1} H_2(Y_{mL})
                       \ge\min(\gamma L,\mathbb E k_1),            \tag{2}
\]
where \(H_2\) denotes collision entropy.

For clarity, we give the modifications to QUENCHED. Multipliers
are now \(3^L2^{-t_i}\), with arbitrary fixed units in each
environment. Superadditivity of the conditional collision
entropy \(f_m\) is unchanged because conditioning on earlier
trits gives a mixture of translates of one unit multiple of
the independent suffix. It is bounded by \(\gamma mL\), so
Kingman's theorem applies, giving almost sure and mean limit
\(\alpha\) per block. For fixed integer \(B>1\) the length
\(r=(B-1)m\) segment immediately after m has entropy
\(\alpha r+o(m)\). The upper estimate uses superadditivity
at Bm, the lower uses the block averages of \(f_l\) at all
offsets for fixed l, then \(l\to\infty\).

If \(\alpha<\gamma L\), convolution on this moving segment
with any law of collision entropy at least \(\sigma r\) gives
entropy at least \((\alpha+\epsilon)r\) for large m and some
\(\epsilon>0\) depending on fixed \(\sigma>0\) and the
environment. The proof of QUENCHED §2 applies with all
bundles of exactly L trits. In particular the good length-l
patterns there can be the entire measurable set with
\(f_l/l\ge\alpha-\xi\). Birkhoff's theorem for its indicator
suffices even though the environment alphabet is countable.
The compactness step concerns only distributions on the fixed
group \(\mathbb Z/3^{Ll}\), with a difference of valuation
at most \(L-1\) at the first nonconstant bundle.

Finally take B so large that
\(\gamma B L>\gamma L+\mathbb E t_i+1\). The first m blocks
have total \(T=m\mathbb E t_i+o(m)\) fixed in the environment.
Clearing \(2^T\) from each translation gives a numerator
strictly below \(3^{mL}2^T\) determining all gaps at that total
by successive dyadic valuations. Thus the first m blocks are
separated at precision \(3^{BmL}\). If also
\(\alpha<\mathbb E k_i\), take
\(0<\sigma(B-1)<\mathbb E k_i-\alpha\). Group those blocks
by their first mL trits. The mass-squared sum of the groups
with remaining collision entropy below \(\sigma r\) is at most
\(2^{\sigma r-\sum_{i\le m}k_i}\), by separation. This is
exponentially smaller than \(2^{-f_m}\). All other groups
give the strict convolution improvement just proved after
adjoining the independent suffix. This contradicts the
entropy limit at Bm as in QUENCHED §3, proving (2).

## 2. Preparing the labels

Block the actual stationary process into consecutive L-groups.
Within each block write \(W=E_{1:L}\), \(V=V_{1:L}\) in
local coordinates and \(t=\sum E_i\). Add the integer
\[
             J=\lfloor-\log\Pr(W\mid V,t)\rfloor
\]
evaluated at the realized word. Use \(A=(V,t,J)\) as label
and \(q_A\) the actual single-block conditional law of W
given A. Both t and J have mean \(O(L)\), since in the latter
case \(\mathbb E J\le H(W)\le L H(E_1)\). Hence their entropy
cost is \(O(\log(L+2))\) by the geometric comparison.
The nonzero masses of \(q_A\) have ratio at most two, so
\[
           K(A):=H_2(q_A)\ge-\log q_A(W)-1 .
\]
Also \(K(A)\le H(q_A)\), which differs from the realized
information by at most one bit. Thus
\[
                        K(A)/L\longrightarrow h
                                 \quad\text{in }L^1.               \tag{3}
\]
Indeed the information \(-\log\Pr(W\mid V)\) divided by L
converges in \(L^1\) to h by subtracting the two
Shannon–McMillan–Breiman limits as in ERGODIC §1.
The extra labels t and J are functions of \(W,V\), giving a
nonnegative information decrease with mean \(O(\log(L+2))\).

Let \(\mathcal I_L\) be the invariant field of the L-fold
shift of the label process, which need not be ergodic. Under
the product reference with laws \(q_{A_i}\), apply (2) on
its environmental ergodic components. The resulting almost
sure lower bound is
\(\min(\gamma L,\mathbb E[K(A)\mid\mathcal I_L])\).
Its expectation divided by L tends to \(\min(\gamma,h)\)
by (3) and contraction of conditional expectation. There is
no need to assume ergodicity under higher powers of the shift.

## 3. Returning to the given law

Use \(n=mL\) and condition on
\(\mathcal S=(V_{\mathbb Z},(t_i,J_i)_{1\le i\le m})\).
The average divergence of the actual m-block law at these
data from the independent product reference is
\[
      m H(W\mid A)-H(E_{1:n}\mid\mathcal S)
       \le m\{H(E_{1:L}\mid V_{1:L})+O(\log(L+2))\}
                        - H(E_{1:n}\mid V_{\mathbb Z}).            \tag{4}
\]
For the final entropy use
\(H(E_{1:n}\mid V_{\mathbb Z})\ge nh\).
Here is a direct verification of that standard entropy-rate
identity. The conditional rate with all side variables known
is \(h'=H(E_0\mid E_{<0},V_{\mathbb Z})\), by the chain rule
and martingale convergence. It is at most h. For the reverse,
bound \(H(E_{1:n}\mid V_{1:n})\) by a sum of finite-past
conditional entropies using any fixed radius r in both past
gaps and two-sided side variables, with \(O(rH(E_0))\)
boundary cost. Divide by n, then take \(r\to\infty\).
This gives \(h\le h'\) as required.

For any two discrete laws P,Q the inequality
\(H(P)+2D(P\Vert Q)\ge H_2(Q)\) follows by Jensen.
Apply this after taking the trit output under each conditional
law, using data processing for the divergence. Dropping the
extra t and J labels for the entropy and applying Fatou in
(2) therefore gives
\[
 \liminf_{m\to\infty}\frac1{mL}H(Y_{mL}\mid V_{\mathbb Z})
 \ge\mathbb E\min\!\left(\gamma,
                      \frac{\mathbb E(K\mid\mathcal I_L)}{L}\right)
        -2\left(\frac{H(E_{1:L}\mid V_{1:L})+O(\log(L+2))}{L}-h\right).
\]
The incomplete block is harmless by monotonicity of trit
entropy with all side information fixed. Take L to infinity.
The upper bound even with just \(V_{1:n}\) is immediate from
the alphabet size and the gap entropy. This proves (1).

## 4. What a maximal legal family reveals

Let \(X_0\) be any random initial odd unit and W a legal n-gap
inverse word as in [RADIATION](RADIATION.md). More generally
than there, suppose the local law of W at a uniform date tends
to a stationary ergodic process E of finite mean and entropy
rate \(a>\gamma\), with \(\mathbb E\sum e_i=O(n)\). Suppose
\[
                     H(W\mid X_0)\ge(a-\gamma)n-o(n).             \tag{5}
\]
Let V on these words be given by a fixed finite-window code
in the gaps, with finite output alphabet. Put b equal to the
entropy rate of that code under E. End conventions have no
effect. Then
\[
               \boxed{\quad
     n^{-1}H(V_{1:n}\mid X_0)\longrightarrow\min(b,a-\gamma).
                     \quad}                                     \tag{6}
\]
To see this, use (1) with the limiting pair \((E,V)\), for
which \(h(E,V)=a\) since the coding radius is fixed. In the
entropy chain rule for W given \(X_0,V_{1:n}\), at each
complete l-block the earlier gaps fix its l trits. Retain
as conditioning only these trits and the block's side data.
Average the bounds over offsets and mix locations by concavity.
At fixed l the entropies converge by the total mean bound on
the gaps as in ERGODIC §3 and bounded side alphabet. Letting
l grow gives
\[
             \limsup_n n^{-1}H(W\mid X_0,V_{1:n})
                                      \le(a-b-\gamma)_+ .
\]
Together with (5) this gives the lower bound in (6).
The matching upper bound is obtained from the same argument
with constant V for \(a-\gamma\) and stationary entropy
subadditivity for b.

For an iid geometric limit of entropy a one may, for example,
observe every gap on a fixed periodic set of sites of density
q. Include the phase of that periodic mask in the side symbol,
so the limiting process has uniform cyclic phase and is
ergodic because the gap law is mixing. The residue-class local
limits really are the iid law by extremality under each shift
power. The side alphabet may now be countable, but the side
coordinates are determined by their gap and a finite phase, so
the same fixed-window entropy convergence applies. In this
case (6) gives exactly \(\min(qa,a-\gamma)\). As soon as
\(q\ge1-\gamma/a\), the remaining word has conditional entropy
\(o(n)\) after these observations and the initial state.
This conclusion concerns entropy, without an assertion of
unique recovery from a finite list of observations.
