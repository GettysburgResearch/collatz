# Delayed disclosure with a clock of varying sign

This proposed lemma gives the real observation needed for
[ASSEMBLY](../noether/ASSEMBLY.md). It extends
[DELAY](../pressure/DELAY.md) using the backward location code
[REVERSE](../noether/REVERSE.md). All entropies and logarithms
are binary.

Use the obstruction of [CAUSAL](../noether/CAUSAL.md), including
the conclusions of [GEOMETRIC](../noether/GEOMETRIC.md), and the
notation
\[
 \begin{gathered}
 \mathcal E=(D,r),\quad P=2^t,\quad
 \ell_i=-\log |x_i|,\quad
 A_{i:j}=t(j-i)-(\log 3)\sum_{i\le u<j}r_u,\\
 W_i=\sup_{j\ge i}(d(j-i)-A_{i:j}),\quad
 T_{i:j}=A_{i:j}+W_i-W_j,\quad \widetilde x_i=2^{-W_i}x_i,\\
 S_{i:j}=-\sum_{i\le l<j}2^{-T_{i:l}-W_l}e_l/P,\qquad
 F_{i:j}=\lfloor 2^{T_{i:j}} S_{i:j}\rfloor .
 \end{gathered}
\]
Thus \(d\le T_{i:i+1}\le t\), and
\(\widetilde x_i=S_{i:j}+2^{-T_{i:j}}\widetilde x_j\).
The number d is fixed as in ASSEMBLY §1. Call a nonzero carry
a pulse. Write \(U_N=(e_0,\ldots,e_{N-1})\),
\(A_N^*=\{U_N\ne0\}\) and \(v_N=\nu(A_N^*)=o(N)\).
The chosen normalization is \(\nu(e_0\ne0)=1\).

## 1. A good event for each physical block

Define \(L_i\) as the largest positive integer L for which some
interval \([u,v)\subset[i,i+L)\) of integer sites satisfies
\[
             v-u\ge L^{1/3},\qquad A_{u:v}<2d(v-u).
\]
Use 1 if the set is empty. By GEOMETRIC (6), almost surely
\[
   \max_{|i|\le n} L_i=o(n^\beta)
                    \quad\text{for every fixed }\beta>0.          \tag{1}
\]
Indeed a witness with \(L\ge n^{\beta/2}\), \(0<\beta\le1\),
would violate the corresponding growth test at length \(n+L\)
with an exponent strictly smaller than \(\beta/6\), for large n.
The same growth test as L increases proves finiteness at every
fixed i. In particular \(W_i\le C_0 L_i\) for a fixed \(C_0\)
by bounded increments. Put
\[
             G_N^*=\{\max_{0\le i<N}L_i\le\sqrt N\}.
\]
The event depends only on the environment. Every length N block
containing the origin passes it for all sufficiently large N
almost surely. The same holds when the block is within distance
\(C N\) of the origin, with C fixed.

We will use both of the following integrability statements on pulses.
Here \(Z_i\) is the run occupation cost of
[OCCUPATION](../noether/OCCUPATION.md), and \(C_1\) is a sufficiently
large fixed constant.
\[
 \begin{split}
 c_i^-&=1+Z_i+\log(2+\ell_{i+1}),\\
 c_i^+&=1+Z_i+{\bf1}_{\ell_i>C_1L_i}\log(2+\ell_i),\\
                  \int_{e_0\ne0}(c_0^-+c_0^+)\,d\nu&<\infty.       \tag{2}
 \end{split}
\]
The first line uses [OUTPUT](../pressure/OUTPUT.md). For the extra
term of the second line take
\(m_i=\lfloor(\ell_i-2)/t\rfloor\). If \(\ell_i>C_1 L_i\)
then \(m_i>L_i\) and \(|x_i|P^{m_i}\le1/4\). Apply the deterministic
one-pulse version of [CARRIES §3](CARRIES.md) to the pulses
\(0\le i<n\) in this set with \(X\le m_i\le n\), on a trajectory
of length \(2n\). The actual increments A satisfy its growth
hypothesis on all the required intervals of length at least
\(m_i^{1/3}\) in the next \(m_i\) steps. To spell out the scale
estimate, take dyadic \(m_i^{2/3}\le M\le m_i\), and let q be
the sum of counts from i through \(i+M-1\). The integer
\(3^q x_{i+M}-P^M x_i\) is nonzero modulo \(3^{r_i}\),
by \(0<|e_i|<3^{r_i}\) and coprimality. Its absolute value
is at most \(3^q\le P^M2^{-2dM}\). If there were no pulse in
\([i+\theta M,i+M)\), this integer would be divisible by
\(P^{M-\theta M}\), impossible for fixed positive dyadic
\(\theta<d/t\) and M large. Also two selected dates at
distance r satisfy \(r\gg_t\min(m_i,m_{i+r})\), by the same
nonzero integer argument over r steps and the endpoint
smallness bounds. The crowded and uncrowded scale counting
of CARRIES §3 now applies, with one pulse per scale. Thus their summed
\(\log m_i\) is bounded by a constant times the pulse count through
\(2n\), taking X fixed sufficiently large. Integrate, divide by n
and let n increase. Bounded \(m_i\) cost bounded mass on pulses,
which gives (2). We impose no global input-depth integral.

## 2. Statement

Write
\[
 D_*(N)=v_N\int_{G_N^*}
       H(U_N\mid F_{0:N},\mathcal E=\omega)\,d\mathbb P_{\mathcal E}(\omega)
                                                                    \tag{3}
\]
using \(\mathbb P=\nu(\cdot\mid A_N^*)\) in this display. We claim that
\(D_*(N)/N\) has a finite limit, and prove a more precise information
estimate.

Take a finite measure \(\rho\le\nu\) agreeing with \(\nu\) on
\(A_N^*\), of mass \(v=o(N)\). Use the probability \(\rho/v\).
Let B be additional information with
\(vI(U_N;B\mid\mathcal E)=o(N)\), and set
\[
 X=S_{0:N}+2^{-T_{0:N}}\xi,\qquad J=\lfloor T_{0:N}\rfloor,\qquad
 X_j=\lfloor2^j(X-u)\rfloor,\quad 0\le j\le J
\]
with \(\xi\) independent uniform on \([0,1)\) and any fixed shift u.
All estimates below are uniform in u. Conditional entropies and
informations are evaluated for fixed environment and integrated
only on \(G_N^*\) with weight \(v\,d\mathbb P_{\mathcal E}\) for the new
probability. Denote such integrated quantities by \(H_*,I_*\);
in sums with random upper limit J the sum is taken inside this
integral. Extra independent randomness or observations can be
included on an extension of this probability space.

Fix an integer block length b and a cutoff \(K\ge2\).
At each depth j we give announcements \(C_j\) disclosing a
consecutive initial segment of the still unknown word. They
specify all of \(U_N\) by depth J. If \(j<J\), after the
announcements the known prefix contribution s satisfies
\[
                |\widehat X_j-s|\le M_b 2^{-j},
        \qquad M_b=2^{tb+5},                                      \tag{4}
\]
where the hat denotes the cell midpoint. At these depths every
announcement is triggered by failure of (4) and reveals at least
one new pulse. The main estimate is
\[
 \lim_{K\to\infty}\limsup_{b\to\infty}\limsup_{N\to\infty}
       \frac1N \sum_{1\le j\le J}
            I_*(C_{<j};X_j\mid X_{j-1},B)=0.                      \tag{5}
\]
For each fixed \(b,K\) the sum is \(O_{b,K}(N)+o_{b,K}(N)\).

## 3. Rules at an ordinary trigger

Partition \([0,N)\) into the fixed consecutive blocks of b sites,
allowing a shorter final block. A full block starting at l is good
if \(G_b^*\) holds there. Treat a shorter block as bad. The known
prefix ends just before a site p and has contribution \(s=S_{0:p}\).
When (4) fails, announce as below and retest at the same depth,
including when \(j=J\). Otherwise increase the depth or use the
terminal rules of §4. The observer knows when a trigger occurs
from the current cell and earlier announcements.

With
\[
 a_l=W_0+A_{0:l},\qquad R_l=2^{-a_l}x_l,\qquad
 z_l=-\log|R_l|=T_{0:l}+W_l+\ell_l
\]
we have
\[
 X-s=R_p+2^{-T_{0:N}}(\xi-\widetilde x_N).
\]
Since the last error has magnitude at most \(2\cdot2^{-J}\),
a trigger requires another pulse. Let i be the next one.
Then \(R_p=\cdots=R_i\). At a trigger \(|R_i|\) is within
a factor two of \(|\widehat X_j-s|\) and
\[
                         T_{0:i}\le z_i\le j-tb-4 .               \tag{6}
\]
Send a flag choosing one of two rules.

**Backward rule.** Use this if \(K<\ell_i\le C_1 L_i\).
Put \(H=\lceil-\log|\widehat X_j-s|\rceil+2\). Disclose the
entire interval from p through the first pulse q with
\(z_{q+1}\ge H\). It exists since \(z_p<H\le J\le z_N\)
and \(z_l\) is constant across zero carries. By REVERSE the
conditional code length is bounded by an absolute constant
times the sum of \(c_l^-\) over the disclosed pulses. This
includes the locations and all contents.

Every pulse l in this announcement satisfies
\[
  d(l-i)\le T_{0:l}-T_{0:i}\le H-T_{0:i}
                \le W_i+\ell_i+4\le C_2 L_i .                    \tag{7}
\]
In particular each such pulse sees in its translated environment
the event
\[
     \mathcal R_K=\{\exists j:\ L_j\ge K/C_1,\ |j|\le C_3 L_j\}
\]
for a fixed \(C_3\). By (1) these events decrease to a null event.
This localization is independent of b. It is important that H
is chosen from the current residual magnitude, even when a
preceding announcement has already required much finer precision.

**Forward rule.** Otherwise give i by the chronological rank
code of OCCUPATION §3. Its cost is
\(O(1+\log(2+\ell_i)+Z_i)\), bounded here by
\(O(\log(2+K)+c_i^+)\). The prefix p can lie in the interior
of a zero run. The rank only uses the remaining part of that
run, so its bound is unchanged.

If i lies in a good block, announce all remaining contents
through that block's end. If it lies in a bad block, announce
just the skipped zeros and the pulse at i, with bounded extra
symbol cost. In particular a full good block is charged at
most once for its contents, even if its initial part has
already been covered by a backward announcement.

To verify the content cost let l be the start of the good
block. Once i is known, the prefix before l is known as well.
The observer knows the midpoint and \(S_{0:l}\). Multiplying
their difference by \(2^{T_{0:l+b}}\) gives
\(2^{T_{l:l+b}}S_{l:l+b}\) up to bounded error, by (6),
\(T_{0:l+b}\le T_{0:i}+tb\), and the state bound at the
end of the block. Thus \(F_{l:l+b}\) has a bounded list of
possibilities. Send it within this list and use the conditional
entropy of the block given this floor, the environment and
its activity for the remaining word. Section 5 details the
averaging when a block can be selected adaptively.

## 4. The terminal list

At depth J keep using the ordinary rules whenever (4) fails.
When (4) holds, a pulse i still to come would satisfy
\[
        z_i\ge J-tb-6,\qquad
        d(N-i)\le W_i+\ell_i+tb+7 .                               \tag{8}
\]
On \(G_N^*\), \(L_i\le\sqrt N\). Choose a fixed \(C_4\)
large in terms of \(d,C_0,C_1,t\). For all large N at fixed b,
if \(N-i>C_4\sqrt N\), then \(\ell_i>C_1 L_i\) and
\(N-i\le C\ell_i\). Send a bit for this case and code \(N-i\)
directly for \(O(c_i^+)\) bits. Now use the same content rule
as in forward disclosure. The floor argument still holds
because \(T_{0:l+b}\le J+1\). Update s and retest.

When no such early pulse remains, send the opposite bit and
the whole word in the final \(\lceil C_4\sqrt N\rceil\) sites,
allowing previously disclosed symbols. All intervening
unknown earlier sites are zero. The weighted cost of this
last word is \(O(\sqrt N\log(2+N))\). Indeed each site has
nonzero mass at most one, alphabet bounded and total mass
\(v\le O(N)\); giving a zero flag and then a bounded symbol
costs \(O(\log(2+N))\) in weighted entropy by the binary
entropy bound. This also applies when the terminal history
is included, by averaging and concavity.

## 5. Total disclosure cost

We obtain
\[
 \sum_{j=0}^J H_*(C_j\mid X_j,B,C_{<j})
   \le \lfloor N/b\rfloor D_*(b)
             +N\epsilon_{b,K}+o_{b,K}(N),\qquad
      \lim_{K\to\infty}\limsup_{b\to\infty}\epsilon_{b,K}=0 .      \tag{9}
\]
Here and below the sums use the convention of §2. The contents
of each selected good block cost at most its active weighted
entropy given its own floor and environment, restricted to
its own good event. In fact condition first on the histories
at the point the block is selected, including the current
cell, supplied positions and the floor. Averaging and dropping
the histories bounds the result by the entropy on the
submeasure selecting that block, conditional on the floor
and environment. Weighted conditional entropy is monotone
under enlargement of finite measures by concavity. The
selecting submeasure is dominated by the translated active
measure on the good block, since \(\rho\le\nu\) and each
block is selected at most once. This proves the \(D_*(b)\)
bound by stationarity. The same argument allows disclosure
of a block with some initial part already known. Codes or
conditional entropies may equivalently be applied at the
successive nodes of the disclosure procedure, since the
stopping decisions follow from the messages and the grid.

For the other costs, every backward pulse costs \(O(c_i^-)\)
and is in its translate of \(\mathcal R_K\). Their total
weighted cost is at most
\[
                   C N\int_{\{e_0\ne0\}\cap\mathcal R_K} c_0^-\,d\nu
\]
which is \(o_K(1)N\) by (2). Each forward pulse used for a
location, including at terminal depth, costs at most
\(C(\log(2+K)+c_i^+)\), including all flags and bounded
extra costs. On good blocks the weighted number used is
at most \(\lfloor N/b\rfloor v_b\). Truncate \(c_i^+\)
at a fixed height and bound its excess by stationarity
and (2). As \(v_b/b\to0\), these costs divided by N tend
to zero for fixed K as b grows. On full bad blocks every
charged pulse sees
\(\{\max_{|j|\le b} L_j>\sqrt b\}\), whose indicator
tends to zero by (1), giving the same conclusion. The
short block costs \(O_K(b)\) by stationarity. The one
final flag costs at most v. This proves (9).

## 6. Later information

The announcements may use more of the actual path than the
observer sees. The following direction of the chain rule
suffices. Observing the next digit and then giving its
announcements yields
\[
 \begin{split}
 \sum_{1\le j\le J} I_*(C_{<j};X_j\mid X_{j-1},B)
   &=\sum_{j=0}^J H_*(C_j\mid X_j,B,C_{<j})
                        -H_*(C_{\le J}\mid X_J,B)\\
   &\le\sum_{j=0}^J H_*(C_j\mid X_j,B,C_{<j})
                              -H_*(U_N\mid X_J,B).
 \end{split}                                                       \tag{10}
\]
The last step uses complete disclosure. The final cell is
on a bounded list given \(F_{0:N}\) and the environment, by
the choice of J and the bounded noise. Consequently
\[
 H_*(U_N\mid X_J,B)
  \ge H_*(U_N\mid F_{0:N})-O(v)-v I(U_N;B\mid\mathcal E)
  \ge D_*(N)-o(N).                                                  \tag{11}
\]
For the first inequality use that the floor is determined by
the word and environment. For the second, conditioning on the
activity flag retains the full measure of (3) on nonempty
words.

Apply (9)–(11) first with the active restriction alone and no
B. Nonnegativity gives
\[
         \limsup_N D_*(N)/N\le D_*(b)/b+\epsilon_{b,K}.
\]
The upper limit is finite by fixing \(b,K\). Let b run through
a sequence realizing the lower limit, then let K increase.
This proves convergence. Substituting back into (9)–(11)
for general \(\rho,B\) proves (5). The subsequent window and
spread estimates use only (4), (5) and that each ordinary
announcement advances the prefix through a new pulse.
