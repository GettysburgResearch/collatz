# Sharp cardinal coverage on true segments through the square-root scale

**PROPOSED written theorem, source-qualified.** We use
[CARDINAL](CARDINAL.md) and [STRICT_WINDOWS](STRICT_WINDOWS.md),
including the record and scalar fusion inputs there.
Let \(V=\lfloor2^{\mu k}\rfloor\) and \(\mu=1-(\log_2 3)/2\)
as in CARDINAL. For an integer v use its first M ordinary
shortcut states
\[
                  A_M(v)=\{T^i v:0\le i<M\}.
\]
On every fixed compact interval \(I=[a,b)\subset(0,\infty)\)
of positive length and for every \(\epsilon>0\), there is
\(c=c_{I,\epsilon}>0\) such that for all sufficiently large k,
for **every** \(M\ge1\), a proportion at least
\(1-\epsilon\) of the integers \(v\in[V,2V)\) satisfy
\[
       \boxed{\displaystyle
       N_k(A_M(v))\ge c 2^k
             \min\left(1,(M/\sqrt k)^{1/3}\right).}                 \tag{1}
\]
The upper bound of this order holds for every v by CARDINAL (1).
In particular the first \(\lceil\sqrt k\rceil\) states suffice
for a positive fraction of the grid from most anchors, where
the fraction obtained can depend on the exceptional tolerance.
The assertion concerns each M separately.

A second conclusion applies to a **prescribed** set of seeds.
Fix \(0<\delta<1,\ B\ge1\), put
\(H=\lfloor V^{1-\delta}\rfloor\) and let
\(\varnothing\ne A\subset[V,2V)\) be any integer set with
\[
     \max_x \#(A\cap[x,x+H))\le B |A| H/V .
\]
Then
\[
                       \boxed{ N_k(A)\gg_{I,\delta,B}2^k .}       \tag{2}
\]
Thus a uniform upper bound on local population at a single scale
suffices. No lower bound in any interval is required.
Section 5 applies (2) to ordinary orbits.

## 1. Discarding unlikely inputs before counting intersections

For (1) we need only \(1\le M\le\sqrt k\), using
\(\lfloor\sqrt k\rfloor\) for larger sizes.
Use \(n=\lceil(\sqrt k/M)^{2/3}\rceil\), \(r=Cn\), \(t=k-r\)
with C a fixed large integer. Condition the anchor on any
residue z modulo \(2^l\), \(l=M-1\), with \(0\le z<2^l\).
It has the form \(v=z+2^l J\), with J uniform in a consecutive
integer interval of length \(L\asymp V/2^l\).
Let
\[
  v_i=T^i v,\quad
  P_i=Q_i(z),\quad a_i=3^{P_i}2^{-i},\quad
  v_i=T^i z+2^l a_i J \qquad (0\le i\le l).
\]
The last equality is the parity prefix identity, using T also
at zero. The coefficients satisfy
\(2^{-\sqrt k}\le a_i\le(3/2)^{\sqrt k}\).
Uniformly in the conditioned residue and in J, we have
\(a_i V\le v_i\le3a_iV\) for large k by the affine
intercept bound \((3/2)^i\) on ordinary words.

At position i take the n grades
\[
      q=\left\lfloor\log_3\frac{2^k}{a_i V}\right\rfloor
                   -B_0 n-j,\qquad 0\le j<n
\]
for a fixed large integer \(B_0\). Use the output restrictions
of CARDINAL §2, including a wrong first bit, strictness of the
first t bits and their grade u in the indicated window
\(|u-(q-r/2)|\le K\sqrt r\).
The same proof gives \(\asymp_I 2^k/\sqrt k\) outputs per label.
In fact \(v_i3^q2^{-k}\le3\cdot3^{-B_0 n}\) and
\(q=k/2+O_I(\sqrt k)\), so the local binomial lower bound
still holds with a uniform positive constant.
Choose \(B_0,K\), then C large enough as there so that
\[
                           2^t3^{-u}\le a_i V.                    \tag{3}
\]
Indeed the ratio of the left side to the right is at most
\(3^{1+(B_0+1)n+K\sqrt r}2^{-\mu r}\).

Here is the additional restriction. Represent words at the
label by the first k parity bits of a Haar binary input X.
Set \(m=\lfloor k/10\rfloor\),
\(H_0=\lceil 2^{C_1\sqrt k}\rceil\) for a large fixed
\(C_1\). Call X good if for at least half the integers
\(0\le h<H_0\), the two ordinary trajectories of
X and \(X+h\) agree in both state and grade by m.
This is determined by the low m bits as in CARDINAL §3.
By the scalar estimate and Markov's inequality
\[
                         \Pr(X\text{ not good})\ll_{C_1} k^{-1/4}.
\]
The probability of this failure **and** \(Q_k(X)=q\) is
\(O_{C_1}(k^{-3/4})\) by the maximal binomial atom on the
fresh \(k-m\) bits. Thus we may discard every nongood
word at every label, preserving the lower count separately.
Goodness is a property of a word because its low input bits
are recovered from the initial parity word.

## 2. Intersections through a logarithmic loss

Use two distinct labels \((i,q),(j,q')\), oriented so that
\(q\ge q'\). The common Haar input U in CARDINAL (8) gives
\[
     X=v_i+3^{-q}U,\qquad
     X'=v_j+3^{-q'}U=3^{q-q'}X+\lambda J+e ,
\]
where X is Haar independent of J given the initial residue,
\(e=T^j z-3^{q-q'}T^i z\) and
\[
                 \lambda=2^l(a_j-3^{q-q'}a_i).
\]
This is a nonzero integer by distinct binary valuations for
different dates and by the grade difference otherwise.
We have \(|\lambda|\le H_0\) on choosing \(C_1\) sufficiently
large once and for all, and \(L|\lambda|\ge L\gg H_0\)
for large k.

Write \(G_q\) for the strictness and t-grade window as in
CARDINAL. We bound
\(\Pr(G_q(X),G_{q'}(X'),X'\text{ good})\).
Add to \(X'\) an independent uniform integer h in
\([0,H_0)\). For every realization in the event at least half
of these perturbations fuse by m. On a fused perturbation
the second test is preserved, except possibly for a strictness
violation on a suffix longer than \(t-m\). Its probability
for \(X'+h\) is exponentially small since this input is
marginally Haar. Thus our probability is at most
\[
              2\Pr(G_q(X),G_{q'}(X'+h))+O(e^{-c' k}).            \tag{4}
\]
This is where discarding at the single-label stage helps.
No scalar error probability needs to be multiplied by the
number of pairs.

Conditional on X the perturbed input ranges through a translate
of an interval of length comparable to \(L|\lambda|\) with
each index having probability \(O(1/(L|\lambda|))\).
Indeed at most \(1+H_0/|\lambda|\) choices of J can contribute
to an index. By STRICT_WINDOWS (2), (3) above and the
\(O_I(\sqrt n)\) grades, the second test costs at most
\[
 C_I\sqrt{n/k}\left(1+\log_+
               \frac{a_j}{|a_j-3^{q-q'}a_i|}\right).
\]
The first test costs \(O_I(\sqrt{n/k})\) by its binomial
window. On the last r bits impose the exact first grade
as in CARDINAL (8), giving the extra factor
\(O(1/\sqrt n)\). Consequently the expected intersection
of the retained output sets at these two labels has size
at most
\[
       C_I 2^k\frac{\sqrt n}{k}
                   (1+L_{|i-j|}),\quad
       L_0=0,\qquad L_h=\log(1/\|h\log_3 2\|)\quad(h\ge1),         \tag{5}
\]
where the norm denotes distance to the nearest integer.
Indeed \(3^{q-q'}a_i/a_j\) is a power of three times
\(2^{j-i}\), so its distance from one is bounded below by
a constant times the angular distance for distinct dates.
At the same date it differs from one by at least two.

## 3. Summing over the true dates

Use the finite Diophantine type and interval discrepancy
of the rotation by \(\log_3 2\), as in
[DYNAMICS_REACH §2](DYNAMICS_REACH.md). We have
\[
                    \sum_{1\le h\le M} L_h\ll M .
\]
Indeed \(L_h\ll\log(2M)\), and the proportion with
\(L_h\ge u\) is \(O(e^{-u}+M^{-c''})\) for some positive
\(c''\), using natural logs here. Integrate to the cutoff.
Hence the average of the loss in (5) over the ordered
label pairs is bounded. The squared multiplicity estimate
of CARDINAL §4 applies unchanged with \(M n\) labels.
Markov and Cauchy–Schwarz prove (1), in fact conditionally
on every anchor residue z used in §1.

## 4. A prescribed set regular at one scale

We now prove (2). The additional input is
[PR 212, coalescing grade paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md),
including true counted fusion in its common-base case.
Here \(H=\lfloor V^{1-\delta}\rfloor\). For a Haar binary X
and for each prescribed first parity, there are constants
\(c_2,c_3>0\) depending only on \(\delta\) such that with
probability at least \(c_2\) we have that parity and at least
\(c_3H\) integers \(h\in[0,H)\) for which X and \(X+h\)
have fused in grade and state by
\[
                        m=\lfloor(1-\delta/2)k\rfloor .          \tag{6}
\]

To prove this fix such an h and restart at
\(m_0=\lfloor(1-3\delta/4)k\rfloor\).
Write \(X=z+2^{m_0}u\) with the least nonnegative residue z.
The grades \(Q,Q'\) of X and \(X+h\) at the restart lie
within \(C\sqrt k\) of \(m_0/2\) with arbitrarily high
probability for sufficiently large fixed C, by their marginal
binomial laws. Also both real intercepts are at most
\(e^{\sqrt k}\) outside a negligible probability by their
bounded square-root moments. We may impose the prescribed
first parity and still retain a positive absolute probability.
These restrictions only use z.
Put \(P=\min(Q,Q')\) and take the fresh Haar variable
\[
                 u'=3^P u+\lfloor3^P z/2^{m_0}\rfloor .
\]
The current states are \(3^{Q-P}u'+d\) and
\(3^{Q'-P}u'+d'\), where d and d' are integers by evaluating
on the lift \(u=0\). Their absolute values are bounded by
\[
           3^{|Q-Q'|}+e^{\sqrt k}+h3^{Q'}2^{-m_0}
                                \le e^{O_C(\sqrt k)} .
\]
The last summand even tends to zero by the choice of \(m_0\).
Over \(m-m_0\asymp_\delta k\) fresh steps the probability of
counted fusion is bounded below uniformly. Indeed along a
subsequence with the grade gap divided by \(\sqrt{m-m_0}\)
converging in its fixed compact range, the PR 212 limit is
the complementary error function of that limit, positive
even at the upper endpoint. This is exactly the restart
used in [PR 230, MAXWELL §3](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/MAXWELL.md).
Averaging over h, then using that the fused fraction is
at most one, proves (6).

For the rest take \(n=1\), fixed large \(r=C\), \(t=k-r\)
and one grade
\(q=\lfloor\log_3(2^k/V)\rfloor-B_0\)
common to all seeds. For each seed retain words as in §1,
requiring the appropriate wrong first bit and (6) in place
of goodness. We check that there are still
\(\gg_{I,\delta}2^k/\sqrt k\) per seed.
Within (6) we may require additionally that
\[
     |Q_m-m/2|\le C_4\sqrt k
       \quad\text{and every suffix of the first m bits has }
         22\,\text{length}-35\,\text{grade}\ge-C_4 .
\]
For large fixed \(C_4\) this loses at most half the probability,
by the binomial tail and the positive drift of the reversed
score. For the latter, a small exponential moment of the
negative increment is below one, so a union bound over all
suffix lengths suffices. The remaining bits are fresh.
Choose the final r bits as in CARDINAL §2. On the intervening
\(t-m\asymp_\delta k\) bits impose the required grade,
within \(O_{I,\delta}(\sqrt k)\) of their mean, and strictness.
The same elementary strict word count costs only a constant
times the binomial factor \(1/\sqrt k\). Their total score
exceeds \(C_4\), so strictness of the first t bits follows,
even for longer suffixes. This proves the retained count.

For a pair of seeds \(v,w\) drawn independently and uniformly
from A use the two inputs
\(X=v+3^{-q}U\), \(X'=X+w-v\). They include the case \(v=w\).
As in (4), perturb the second by uniform \(0\le h<H\).
The bound now has factor \(1/c_3\) instead of two.
At fixed v and X the random variable \(w+h\) is supported
on an interval of length at most \(2V\) with each point
having probability at most \(B/V\), by the local population
hypothesis. Thus the second t-grade test costs
\(O_{I,B}(1/\sqrt k)\) by the interval estimate.
The first test also costs \(O_I(1/\sqrt k)\).
The exponential exception in (4) is still negligible since
\(t-m\gg_\delta k\). Summing the resulting bound
\(O_{I,B,\delta}(2^k/k)\) on the average intersection and
applying Cauchy–Schwarz proves (2).

## 5. Angular regularity across a growing range of heights

Here is a version of (2) useful on an actual high segment.
Let \(v_i\), \(1\le i\le M\), be any list of positive
integers, even with repetitions, and put \(A=\{v_i\}\).
Assume fixed constants \(C_5,B<\infty\), \(0<\delta<1\)
such that
\[
  |\log_2 v_i-\mu k|\le C_5\sqrt k,\qquad
  \sup_J \#\{i:\log_3 v_i\bmod1\in J\}\le B M\sigma,
    \qquad \sigma=V^{-\delta},                                   \tag{7}
\]
where J runs through arcs of length \(\sigma\).
Then
\[
                         N_k(A)\gg_{I,C_5,B,\delta}2^k.           \tag{8}
\]
In particular this holds on **every** segment of at least
\(V^\zeta\) consecutive shortcut states in the displayed
height range, for any fixed \(\zeta>0\) and large k, with a
constant depending on I, \(C_5\) and \(\zeta\).

To see the implication for segments, the shortcut identity gives
\[
      \log_3 v_{i+1}=\log_3 v_i-\log_3 2+O(1/v_i)\pmod1 .
\]
The errors per step are \(O(V^{-1+o(1)})\). On blocks of
length \(\lfloor V^{\min(\zeta/2,1/4)}\rfloor\) comparison
with the irrational rotation, and its power discrepancy as
in §3, give a power saving in interval discrepancy. The last
incomplete block costs a power saving too. Thus (7) holds with
some fixed small \(\delta>0\) and B.

### Retaining many translated representations of a single output

We give a pointwise multiplicity argument for (8). We may
decrease \(\delta\) as needed in (7), increasing B by at most
a fixed factor by covering the larger arc.
First count outputs at a date \(t=k-r\) with fixed r, using
one grade for each i chosen so that
\[
       1\le a_i=3^{q_i}2^{-t}v_i<3,\qquad
       |q_i-t/2|=O_{C_5}(\sqrt t)
\]
for large k. Here \(a_i\) denotes a translated real value,
unrelated to the slope of §1. All words counted at this date
will be strict, with the wrong first chronological bit.
Their outputs lie in \([1,3+C_0]\) where \(C_0\) is the
strict intercept bound of CARDINAL. Choose r as the length
of a fixed outer word mapping that interval into I, as in
CARDINAL §2. Applying that word to all outputs preserves
distinctness and gives exact denominator \(2^k\).

Put \(H_i=\lfloor v_i\sigma\rfloor\). Use (6) with
\(0\le h<H_i\). It still holds uniformly, since
\(\log_2 H_i\le(1-\delta)\mu k+O_{C_5}(\sqrt k)\)
and the argument for (6) only needs that upper bound.
We further require that for each counted perturbation the first
m bits of \(X+h\) have every suffix score at least \(-C_6\).
This is possible uniformly while retaining positive constants
in (6): for each h the shifted input is Haar, and this new
failure probability tends uniformly to zero as \(C_6\) increases,
by the reversed score estimate of §4. Apply it in the average
over h. Likewise require the suffix bound for X itself and a
grade within \(C_6\sqrt k\) of \(m/2\) there.

Complete the remaining \(t-m\) bits by a strict word giving
total grade \(q_i\). Its own grade is within
\(O_{C_5,C_6}(\sqrt k)\) of its mean, and its total score
exceeds \(C_6\) for large k. The completion argument of §4
therefore gives \(\gg2^t/\sqrt t\) distinct outputs per i.
For each such word w, at least a fixed positive fraction
of \(0\le h<H_i\) give a counted fusion. Write \(w_h\) for
the t-bit word on \(X+h\). All these words are strict,
including their suffixes longer than \(t-m\), by our choice
of the score bounds. Since both the grades and the terminal
states agree, the word formula implies the **rational identity**
\[
                  F_{w_h}(v_i+h)=F_w(v_i).                       \tag{9}
\]
Indeed at common slope the difference of the two output
formulas at X and \(X+h\) is rational and independent of X.
It vanishes in \(\mathbb Z_2\), hence as a rational number.

### A common reference measure controls all grades

Fix an output y at date t. For each index i representing y
among the retained words, the shifts in (9) give distinct
strict legal words at the ternary value of y, with marks in
\[
                          J_i=[y-a_i(1+\sigma),y-a_i].
\]
They are distinct since each prescribed word determines its
input at y. Their combined weight in \(U_y(t,q_i)\) is at least
a constant times \(H_i 3^{q_i}2^{-t}\gg\sigma\).
Write \(R(y)\) for the number of representing indices.
Use [STRICT_WINDOWS (6)](STRICT_WINDOWS.md) at length
\(3\sigma\), decreasing \(\delta\) enough that it applies
and \(e^{-ct}\le\sigma/\sqrt t\).
Then
\[
   \sigma R(y)\ll\sum_i U_y(t,q_i)(J_i)
        \ll \frac1{\sqrt t}\sum_i
            \mu_y(J_i+[-C\sigma,C\sigma])+ M e^{-ct}.
\]
All measures in the last sum are the same, independently of
the grades. At any real point the number of enlarged intervals
containing it is \(O(BM\sigma)\): the corresponding \(a_i\)
in \([1,3)\) lie in an interval of length \(O(\sigma)\), and
\(\log_3 a_i\bmod1\) is a common translate of
\(\log_3 v_i\bmod1\). Use (7) and the Lipschitz bound for
the logarithm on that interval.
Since \(\mu_y\) has uniformly bounded mass, we have
\[
                              R(y)\ll M/\sqrt t .
\]
Comparing with the total count \(\gg M2^t/\sqrt t\)
proves (8).

## 6. Scope for an escaping trajectory

For exact denominator \(2^k\), any compact output from a
launch at an actual shortcut state is reachable by the
unrestricted semigroup from the first state of the trajectory:
simply prepend the true prefix. Consequently any escaping
orbit containing segments as in §5 along an unbounded sequence
of k gives a positive compact grid fraction along that sequence.
The same conclusion applies to a growing family of cycles
whose heights all lie in such a range and whose periods are
at least a fixed power of the corresponding V.
Neither approximation by typical anchors in (1) nor the single
angular bound in (7) is supplied by escape alone. In particular
(8) does not give a universal lower bound on all escapes.
