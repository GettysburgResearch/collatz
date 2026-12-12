# Localization and a limit for the full Fourier moments

**PROPOSED theorem and written proof.** Take one of the
orientations with \(m_0\log b<\log d\) in [RESONANCE](RESONANCE.md).
This means \(p<\log_3 2\) for \(d=2\), \(p>\log_3 2\)
for \(d=3\). The dyadic Haar case \(p=1/2\) can be omitted.
Use the line sums \(S(a)\), the individual clock mean
\(m_0\) and standard deviation \(\sigma\) from that proof.
Write \(\Gamma=\mathbb Z[1/d]/\mathbb Z\) and
\(\mathcal A=\{a\in\mathbb Z:\gcd(a,bd)=1\}\).
For all sufficiently large fixed real r,
\[
 \boxed{\displaystyle
 \lim_{N\to\infty}N^{(r-1)/2}
          \sum_{\ell(\xi)=N}|\widehat\mu(\xi)|^r
 =\frac{(\sigma\sqrt{2\pi})^{1-r}}{\sqrt r}
    \left(\sum_{a\in\mathcal A}|S(a)|^r\right)
    \left(\sum_{\zeta\in\Gamma}|\widehat\mu(\zeta)|^r\right).
 }                                                               \tag{1}
\]
Both series on the right are finite, and positive in the
non-Haar cases. Also
\[
        \lim_{N\to\infty}\sqrt N
            \max_{\ell(\xi)=N}|\widehat\mu(\xi)|
               =\frac1{\sigma\sqrt{2\pi}}\max_{a\in\mathcal A}|S(a)|.
                                                                    \tag{2}
\]
The large frequencies consist of a moving power of b times
a fixed integer and an additive character of bounded order.
This assertion has the precise uniform meaning given next.

## 1. Tightness of the frequencies

For \(C\ge1\), let \(E_C(N)\) consist of
\[
      \xi=a b^m/d^N+\zeta,\qquad
    a\in\mathcal A,\quad |a|\le C,\quad
    |m-m_0N|\le C\sqrt N,\quad m\in\mathbb Z_{\ge0},\quad
    \zeta\in\Gamma,\quad\ell(\zeta)\le C .
\]
We claim that for sufficiently large fixed r both quantities
\[
    N^{(r-1)/2}\sum_{\ell(\xi)=N,\ \xi\notin E_C(N)}
                       |\widehat\mu(\xi)|^r,\qquad
    \sqrt N\max_{\ell(\xi)=N,\ \xi\notin E_C(N)}
                       |\widehat\mu(\xi)|
                                                                    \tag{3}
\]
have limsup tending to zero as \(C\to\infty\), with empty
maxima taken as zero.

Use the paired clocks with \(n=\lceil N/2\rceil\) and
\(Q=d^2\). If the claim fails, pass to a sequence with C and
N tending to infinity on which one of (3) is bounded below.
Replace the transforms by the larger mask bounds of ALL (3).
By the variational formula of ALL §2 restricted to these k,
we get laws with
\[
              W+L+B=O(1)                                       \tag{4}
\]
by CLOCK (6)–(7) and BRIDGE (3). For the maximum take k
fixed. In particular the clock divergence relative to
the bridge is bounded. Hence events tending to zero in the
reference law, keeping k and T and drawing clocks from
the bridge with that total T, have actual probability tending
to zero. The quantitative bound for reference probability
\(s\in(0,1)\) is \((D_{\rm br}+\log2)/\log(1/s)\).

We show that for each fixed large A the event
\[
 \begin{gathered}
     J\le A,\quad\text{a jump occurs outside }
       [0,R)\cup[n-R,n)
 \end{gathered}                                                  \tag{5}
\]
has probability tending to zero as R increases, uniformly
in the sequence limit. Choose the typicality threshold
\(\epsilon_0\) of BRIDGE §3 so small that
\((2m_0+\epsilon_0)\log b<\log Q\). Atypical totals have
probability \(o(1)\) by (4). Under any typical reference
bridge, except with probability \(O(e^{-cM})\), every
remaining segment of length at least M has mean within
\(\epsilon_0\) of \(2m_0\), by the tail estimates in
BRIDGE §3.

Consider the first A possible starts at date zero and just
after successive jumps. At each start s the remaining bridge
has a known length v and total determined by the past.
Suppose its mean is in the stated range. Write h for a
zero gap before the next jump, if present. The probability
that \(h\ge M,\ v-h\ge M\), and the entire word has at most
A jumps, is \(o_M(1)\) uniformly at this history.

* For a forced jump this is the rare event of BRIDGE §5,
  since for large M the look-ahead length P there satisfies
  \(\eta P\ge A\).
* For a side exit, the total on the first \(h+1\) dates of
  this segment must be at least
  \((h+1)\log_b Q\), by multiplying the zero updates from
  a phase of magnitude at most \(1/2\) and using the exit
  test. For any length l the probability of this positive
  deviation is \(O(e^{-c l})\). When \(l\le v/2\), compare
  with the tilted product by BRIDGE §2. For larger l use
  the same comparison for the complement, whose downward
  deviation is at least a fixed multiple of l. Sum over
  \(l\ge M\).

These are conditional tests at stopping times. Summing the
bounds over at most A starts and charging irregular remaining
means separately proves that, on \(J\le A\) apart from an
event of probability \(o_M(1)\), every jump within the first
\(n-M\) dates occurs less than M zero steps after its start.
All such jumps then lie in the first \(A(M+1)\) dates.
This proves (5) under the reference bridge and hence under
the actual law.

By (4) choose A fixed to ensure \(J\le A\) with probability
at least \(9/10\). Now choose R large so that absence of all
jumps in \([R,n-R)\) has probability at least \(4/5\) for
late members of the sequence. By the same divergence bound
and the initial R clock comparison in BRIDGE §2, \(T_R\)
is tight. The quantity \((T-2n m_0)/\sqrt n\) is also tight
by (4). Thus there are paths with no middle jumps and with
\(T_R,\ |T-2n m_0|/\sqrt n\) bounded independently of n.

For any such path, the lift equation in ALL (2) gives
\[
       Y_{n-R}=b^{T_{n-R}-T_R}Y_R,\qquad
       k\equiv b^{T-T_R}Y_R\pmod{Q^{n-R}} .
\]
The integer \(Y_R\) is nonzero, of magnitude at most \(Q^R/2\),
and has d-order \(2n-N\) since \(k/Q^n\) has order \(d^N\).
Writing \(Y_R=d^{2n-N}a b^v\) with \(a\in\mathcal A\),
we get
\[
          k/Q^n = a b^{T-T_R+v}/d^N+\zeta\pmod1,\qquad
                                     \ell(\zeta)\le2R .
\]
This belongs to \(E_C(N)\) for all sufficiently large C,
contrary to the allowed support. This proves (3).

## 2. The profile including the additive character

For a fixed \(a\in\mathcal A\), fixed \(\zeta\in\Gamma\),
and \(\lambda=(m-m_0N)/\sqrt N\) on a compact interval,
\[
  \sqrt N\,\widehat\mu(a b^m/d^N+\zeta)
       =\frac{\exp(-\lambda^2/(2\sigma^2))}{\sigma\sqrt{2\pi}}
                              S(a)\widehat\mu(\zeta)+o(1).       \tag{6}
\]
Indeed condition on the first \(h=\ell(\zeta)\) individual
letters in the original order. Write V for their rational
translation and U for their total clock. The conditional
law has the form \(V+d^h b^{-U}X\) for an independent copy X.
The tail character is at \(a b^{m-U}/d^{N-h}\). Apply
RESONANCE (8) for each fixed prefix, since \(m-U\) is
eventually nonnegative and the normalized location changes
by \(o(1)\). The prefix phase at \(a b^m/d^N\) tends to
one, since \(b^m V\) is eventually integral and
\(b^m/d^N\to0\) uniformly on these compact intervals.
The remaining prefix phase averages to \(\widehat\mu(\zeta)\).
The terms after scaling by \(\sqrt N\) are bounded uniformly
in the prefix by CLOCK (2), since every tail character has
order \(d^{N-h}\), even for negative \(m-U\) when modular
inverses are used. This justifies averaging and uniformity.

## 3. Summing the profile

For fixed C and large N the character triples in \(E_C(N)\)
have order \(d^N\) and are distinct. In fact equality of two
would require \(a b^m-a' b^{m'}\) divisible by
\(d^{N-\lfloor C\rfloor}\), while both terms have magnitude
\(o(d^{N-\lfloor C\rfloor})\) by the strict log drift.
They must be equal, which determines both m and a since
\(b\nmid a\), and then also \(\zeta\).

Use (6) on this finite set of a and \(\zeta\) and sum over
m by Riemann sums with lattice spacing \(N^{-1/2}\). The
limit of the normalized moment restricted to \(E_C(N)\)
is the product on the right of (1) with the indicated
cutoffs on a and \(\zeta\), and with the Gaussian integral
restricted to \([-C,C]\). Its full value is
\((\sigma\sqrt{2\pi})^{1-r}/\sqrt r\).
The limits are bounded by CLOCK (2) and the \(\zeta\)-sum
contains the trivial character. Hence the line sums are
r-summable in a. By (3) and monotone convergence, (1)
follows. RESONANCE §3 gives positivity.

For the maximum the Gaussian is largest at zero, approached
by the lattice. The \(\zeta\)-factor is maximized at the
trivial character, and the r-summability of the line sums
gives an attained maximum of their moduli. Equations (6)
and (3) now give (2).
