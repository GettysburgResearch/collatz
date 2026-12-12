# Local estimates from successive disclosures

Here are the two estimates needed in [ASSEMBLY §4](ASSEMBLY.md).
The input is the information estimate from [REVEAL](../iris/REVEAL.md).
The proof adapts [DELAY §3](../pressure/DELAY.md) and
[SPARSE §1](SPARSE.md). In particular it does not impose a finite
alphabet on the rescaled summands.

Use the obstruction and notation of ASSEMBLY. Renumber the X tail
from 0 and let N be its length. Use a finite restriction of mass
\(v=o(N)\), dominated by \(\nu\) and agreeing with it on the
event of a nonempty word in this tail. All probabilities below
are normalized by v unless the measure is displayed. Put
\[
 X=S_{0:N}+2^{-T_{0:N}}\xi,\qquad J=\lfloor T_{0:N}\rfloor ,
\]
where \(\xi\) is independent uniform noise on \([0,1)\).
Let B be the auxiliary observation of REVEAL and put
\(\mathcal D=(\mathcal E,B)\), with \(\mathcal E\) the whole
environment. We allow restriction in all final sums to an
environmental event G on which the information estimate holds.
For a fixed shift w use the nested grids
\(X_j=\lfloor 2^j(X-w)\rfloor\) with midpoints
\(\widehat X_j\). All the entropy arguments are applied for each
fixed environment and averaged. In particular conditions on J are
known at every depth.

## 1. Exact disclosure hypotheses used here

For a choice of parameters in REVEAL let \(C_j\) be the new
announcements after the observation at depth j. We need these
properties.

* Until the final depth, an announcement is made while
  \(|\widehat X_j-s|>M_b 2^{-j}\), where \(M_b\ge16\) is fixed
  independently of N. Here s is the contribution of a known
  prefix, initially zero. Each such announcement accounts for
  one or more consecutive still unknown nonzero carries and
  updates s by their contributions. Thus at every \(j<J\),
  after the announcements,
  \[
                     |X-s|\le(M_b+1)2^{-j}.                        \tag{1}
  \]
* For arbitrarily small \(\epsilon>0\) we can fix the parameters,
  independently of N, so that
  \[
   \limsup_{N\to\infty}\frac vN
       \int_G\sum_{j=1}^{J}
          I(C_{<j};X_j\mid X_{j-1},\mathcal D=\omega)\,
                                          dP_{\mathcal D}(\omega)
                       \le\epsilon.                               \tag{2}
  \]
  We can use (2) for every fixed shift and also averaged over a
  uniform shift, with parameters independent of the shift.

There is no information assumption on the individual announcement
lists apart from (2). Write \(I_j\) for the integrand term in (2)
at fixed \(\omega\).

## 2. Spread with arbitrary time changes

Fix any parameters for which (2) is finite. We first claim that
the sum over \(j<J\) of the optimal next-bit error probabilities
given \(\mathcal D,X_j\), integrated over G and over a uniform
shift \(w\in[0,1)\), has weighted cost \(O_b(N)\). Here and
below the constants may include other fixed disclosure parameters.

Give the announcements through j as well and predict the bit
from the location of s. For each fixed realization of the word
and noise, the possible values of s as w and j vary belong to
a list of size at most one plus the number of nonzero carries.
This is the list of **all** prefix contributions after nonzero
carries, together with zero. For a fixed such s with
\(r=|X-s|>0\), a mistake requires a boundary of the grid of
mesh \(2^{-j-1}\) between X and s. The probability over the shift
is at most \(\min(1,2^{j+1}r)\). Sum only over indices satisfying
(1), giving a bound depending only on \(M_b\), by a geometric
sum. When \(r=0\) there is no mistake. Thus all the predictions
with the announcements have weighted cost \(O_b(v+N)\) since
the expected weighted number of nonzero carries is at most N.

For binary laws q and p let \(e(q),e(p)\) denote their lesser
probabilities. Then
\[
                       e(p)\le2e(q)+C D(q\Vert p).
\]
Indeed if the lesser symbol of q has p-probability greater than
twice its q-probability, squared Hellinger distance controls that
p-probability. Apply this to the laws with and without the
announcements. Their total expected divergence is charged to
(2) by the conditional information identity. This proves the
claim.

In particular for any fixed dyadic \(A\ge1\) and
\(0<\eta<1/16\), and any environment-measurable integer
\(m_N\le J\) on G, the desired bound holds:
\[
  v\int_G\sum_{\log_2 A\le j<m_N}
         p_j(\omega)\,dP_{\mathcal D}(\omega)
                                     \ll_{A,\eta,b} N .            \tag{3}
\]
Here \(p_j\) is the mean failure probability of the best interval
of radius \(\eta 2^{-j}\) for X given its randomly shifted coarse
cell of width \(A2^{-j}\), in the indicated conditional law.
Starting with this cell successively predict finer cells down
to width at most \(\eta 2^{-j}\). A first mistake is charged to
the prediction with its true preceding bits. Sum using bounded
overlap of the scales, charging \(O_\eta(1)\) final indices per
law trivially if needed. This is [SPARSE (4)](SPARSE.md) with
the required integrated error.

## 3. Histories with nearly uniform windows

Let \(G_{j,m}\) be the event, for \(j+m\le J\), that at
the observed history \((\mathcal D,X_j)\) the entropy of
\(X_{j+m}\) is at least \(m-1\). We claim that for any fixed shift
\[
  \lim_{m\to\infty}\limsup_{N\to\infty}
     \frac vN\int_G\sum_{j=0}^{J-m}
             \Pr(G_{j,m}\mid \mathcal D=\omega)\,
                                      dP_{\mathcal D}(\omega)=0.  \tag{4}
\]

First fix \(\epsilon\) and parameters as in (2). Take k large
with \(1+\log_2(2M_b+5)\le k/8\). For \(l+k<J\), the
conditional entropy of \(X_{l+k}\) given \(\mathcal D,X_l\) is
at most
\[
  I(C_{\le l};X_{l+k}\mid \mathcal D,X_l)
       + k/8 + k\Pr(\text{announcement in }(l,l+k]
                                                   \mid\mathcal D,X_l),
                                                                    \tag{5}
\]
using the information of the individual history in this display.
Indeed give the earlier announcements, hence s, and the indicated
binary event. In the absence of an announcement (1) bounds the
number of final cells by \(2M_b+5\). The mean of the information
term at fixed \(\omega\) is at most \(\sum_{i=l+1}^{l+k}I_i\)
by the chain rule and nesting.

For \(j+m<J\), partition the m-bit window at j into disjoint
consecutive k-bit windows with a remainder of length less than k.
Use (5) and the trivial bound for the remainder. Since
\(G_{j,m}\) is known at all later histories, the conditional
entropy chain rule at fixed \(\omega\) gives, for large m,
\[
  (3m/4)\Pr(G_{j,m})
       \le \sum_{i=j+1}^{j+m} I_i+
                    k\,\mathbb E[\mathbf1_{G_{j,m}} N_j],           \tag{6}
\]
where \(N_j\) counts the k-bit windows with an announcement.
Here and in (6) the law is conditional on \(\mathcal D=\omega\).
The single endpoint \(j+m=J\) can be charged trivially.

For a counted window take the first announcement and the first
nonzero carry i it accounts for. At depth l its prefix s already
satisfied (1). At the trigger the midpoint residual has size at
least \(M_b2^{-l-k}\). Since
\[
          X-s=2^{-T_{0:i}-W_i}x_i+
                           2^{-T_{0:N}}(\xi-\widetilde x_N),
\]
we have
\[
              |T_{0:i}+W_i-\log_2|x_i|-l|\le C_{b,k}.             \tag{7}
\]
The estimate is only needed for this first pulse.

Sum (6) over j, divide by m, integrate over G and multiply by v.
The information cost is at most the weighted sum in (2).
For a fixed cutoff L the pulses with
\(W_i-\log_2|x_i|>L\) in (7) contribute at most
\[
             CkN\,\nu(e_0\ne0,\ W_0-\log_2|x_0|>L).
\]
Indeed each pulse can be first at at most k starting depths l,
and each l occurs in at most \(m/k\) of the lists in (6).
This bound divided by N tends to zero as L increases, by
finiteness of both variables almost everywhere on the
nonzero-carry set.

Of the other pulses, fewer than \(m/(4k)\) in a given list can
be absorbed on the left in (6). Otherwise \(T_{0:i}\) for all
these pulses belongs to
\([j-C,j+m+C]\) for \(C=C_{b,k}+L\). They are distinct and
belong to an interval of physical length at most
\((m+2C)/d+1\), since every clock increment is at least d.
Charge \(4k/m\) to each. Each can be used at \(O_C(m)\) starts
j. By stationarity and domination by \(\nu\), their total
weighted contribution divided by N is bounded by a constant
times
\[
 \nu\{e_0\ne0,\ \#\{i: |i|\le C' m,\ e_i\ne0\}\ge m/(4k)\},
\]
which tends to zero by the zero-frequency property. Sending N
to infinity first and then m, and choosing L large at fixed
parameters, proves (4) since \(\epsilon\) can be arbitrarily
small. This gives the second local hypothesis of ASSEMBLY.
