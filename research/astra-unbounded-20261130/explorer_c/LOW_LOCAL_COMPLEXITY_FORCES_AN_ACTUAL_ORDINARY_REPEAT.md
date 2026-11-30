# Low complexity in one ordinary prefix forces an actual repeat

**Priority and extension.** The November 28 cycle packet previously proved
the whole positive rational statement below, including growing denominators
and the same local order of testing. It also derived bounds for primitive
cycles and finite descriptions. Here the interval charge on signed
numerators extends its finite theorem to negative as well as positive
rational sources.
[Earlier finite theorem and cycle applications, commit a743bd04](https://github.com/GettysburgResearch/collatz/blob/a743bd04d33945b15a1ec91deaca4a82c0261a07/research/astra-global-rigidity-20261128/cycles/MESOSCOPIC_COMPLEXITY.md)

**Theorem.** Fix \(A>0\) and \(0<\delta\le1\). There are \(K,n_0\) such
that the following holds for every \(n\ge n_0\). Start the shortcut Collatz
map at a signed rational \(x_0=a_0/d\), where \(d>0\) is odd,
\[
                |a_0|\le2^n,\qquad d\le2^{(1-\delta)n}.
\]
If the first \(Kn\) parity bits contain at most \(An\) different factors
of length \(n\), an actual state repeats by time \(Kn\). In particular the
orbit is eventually periodic. For positive ordinary integers take \(d=1\).
The constants are uniform over the displayed range of sources.

The arithmetic input is the **finite descent** theorem of Weaver 173,
which gives a smaller magnitude when tested at the bit size of a large
start. The argument charges each recovery across a whole range of magnitudes
to distinct ordinary numerators in a single interval of length \(2^{n+1}\).
This reaches a repeat in the original window using the factor count at
the *single supplied order* \(n\). Weaver 173, Section 9, also proves global
superlinear complexity and gives iterated descent to a fixed threshold
under factor counts at all smaller orders. [Weaver 173, Theorem and Section 9](https://rstation.ai/problems/collatz/papers/173/v1)

## Proof

Write all states over the same \(d\), so
\[
      a_{t+1}=a_t/2\ \text{if \(a_t\) is even},\qquad
      a_{t+1}=(3a_t+d)/2\ \text{otherwise}.
\]
They satisfy \(|a_{t+1}|+d\le(3/2)(|a_t|+d)\).
Let \(H=2^n\), let \(W\) be the first \(T=Kn\) bits, and assume there is
no repeat through time \(T\). For \(0\le t\le T-n\), the factor at \(t\)
determines \(a_t\bmod H\): its affine inverse cylinder fixes \(x_t\bmod
2^n\) and \(d\) is a binary unit. Each of the at most \(An\) residues
therefore occurs at most twice with \(-H<a_t<H\), since those numerators
are distinct. Thus
\[
        \#\{0\le t\le T-n: |a_t|<H\}\le 2An.                           \tag{1}
\]

Put \(L=d(2H/d)^{1/3}\). For sufficiently large \(n\), uniformly in
the allowed \(d\),
\[
  d<L<H,\qquad
  \log_{3/2}\frac{H+d}{L+d}\ge c_\delta n                              \tag{2}
\]
for some \(c_\delta>0\). Indeed \(L/H=2^{1/3}(d/H)^{2/3}
\le 2^{1/3-2\delta n/3}\). After any date with \(|a_t|<L\), reaching
\(|a_s|\ge H\) for the first time costs at least \(c_\delta n\) dates
of magnitude below \(H\), by the step bound.

In the interval of dates \(0,\ldots,T-n\), start an episode upon first
hitting \(|a_s|\ge H\). End it just before the first subsequent date with
\(|a_t|<L\), or at the end of the date interval. Repeat after this low
return. These disjoint episodes cover all dates of magnitude at least
\(H\). Between the end of one and the start of another lie at least
\(c_\delta n\) dates counted in (1), by (2). Hence there are at most
\[
                              1+2A/c_\delta                             \tag{3}
\]
episodes. Every episode starts at \(H\le |a_s|<2H\), since the first
one either starts at \(|a_0|=H\) or crosses from below \(H\), and a
crossing satisfies \(|a_s|\le(3H+d)/2<2H\) for large \(n\).

Let \(y=a_s/d\), \(j=\lfloor\log_2|y|\rfloor\). Then
\(\delta n-1\le j\le n\) (when \(d=1\) we have exactly \(j=n\)).
The reduced denominator of \(y\) is at most
\(d\le |y|^{(1-\delta)/\delta}\), and \(|y|\ge2^{\delta n}\).
Every state in the episode satisfies
\[
                  |x_t|\ge L/d=(2H/d)^{1/3}>|y|^{1/3}.                \tag{4}
\]
The factor count in the entire supplied word obeys
\[
        p_W(j)\le p_W(n)+(n-j)\le(A+1)n
                    \le 2(A+1)j/\delta
\]
once \(n\) is large: every \(j\)-factor can be extended to the right to
order \(n\) except at the final \(n-j\) starting positions.

Use the finite theorem from Paper 173 with parameter \(2(A+1)/\delta\),
descent exponent \(1/3\), and denominator exponent
\((1-\delta)/\delta\). Take \(n_0\) large enough for its height threshold.
Let \(K_0\) be its window constant. An episode having \(K_0j+1\) dates
would keep its states above \(|y|^{1/3}\) for all \(K_0j\) steps. The
required parity segment is wholly in \(W\) and has at most \(p_W(j)\)
distinct \(j\)-factors, so the finite theorem contradicts (4).
Every episode consequently has at most \(K_0n\) dates.

The at most \(2An\) small dates from (1), together with the episodes,
cover \(0,\ldots,T-n\). Equations (1) and (3) therefore imply
\[
             T-n+1\le 2An + (1+2A/c_\delta)K_0 n .
\]
An integer \(K>1+2A+(1+2A/c_\delta)K_0\) contradicts this inequality.
All choices precede the selection of the source and the window. This
proves the theorem.

## Consequences and scope

For each fixed nonperiodic signed rational \(x\in\mathbb Z_2\) and every
\(A>0\), all sufficiently large \(n\) have more than \(An\) distinct
length-\(n\) factors **within the first \(K(A,1/2)n\) bits**. In fact
this is uniform for all positive integer sources \(x\le2^n\) whose
actual paths remain simple over those dates. The qualifier about a
simple window matters for cycles, whose later copies of the same low
numerator would invalidate the charge in (1).

Together with the [fixed algebraic-irrational local theorem](ALGEBRAIC_IRRATIONAL_SOURCES_HAVE_SUPERLINEAR_PARITY_COMPLEXITY.md),
every algebraic 2-adic integer with a non-eventually-periodic itinerary
has this local superlinear-complexity property, with constants allowed
to depend on the fixed algebraic source in the irrational case.
The converse alternative of rapid global convergence does not follow:
there is no uniform linear upper complexity bound here for the parity
prefixes of arbitrary positive integer starts, and a repeat by itself
does not identify the eventual cycle.
