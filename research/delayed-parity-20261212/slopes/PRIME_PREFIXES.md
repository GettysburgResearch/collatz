# Prescribed binary histories on the primes

**PROPOSED written extension.** Use the positive shortcut map and
marks of [PRIMES](PRIMES.md), with its cited dependencies. In
particular, a mark may be the actual component of an ordinary
integer, tested against any fixed set of components. No statement
about a fixed unrandomized orbit is assumed. Write \(e(u)=\exp(2\pi i u)\).

## 1. A prefix of a growing length

Let \(h=o(\log N)\), \(h\ge1\), and let w be **any** length-h
parity word beginning with a one. For primes p uniformly sampled
in \([N,2N)\) conditional on having exactly this initial parity word,
the component has the ordinary density law in total variation,
uniformly over such w. The conditioning population has size
\[
                  (1+o(1))\,2^{1-h}N/\log N.                        \tag{1}
\]
One can require the ordinary component of \(5p\) as well, with
the same limiting law independently. More generally, on any fixed
interior parameter interval, one can use several affine images
such as \(p,\ 5p,\ N-p\) with the same restriction on ratios as
below. The prefix is always placed on p.

For example a failing component, if present, would contain prime
starts with **every** prescribed initial odd history of length
\(\lfloor (\log N)^{9/10}\rfloor\) in every sufficiently late
octave. This includes entirely atypical odd counts. The decision
whether a given history has an extension in that component at some
much smaller fixed height is left open.

We prove a more general assertion with a normalization that does
not require an asymptotic for primes in all reduced progressions.
Let \(q=N^{o(1)}\) be a positive integer, \(0\le r<q,\ (r,q)=1\),
and let I be a fixed compact interval of positive length in
\((0,\infty)\). Write \(M=N/q,\ v=(p-r)/q\) for primes
\(p\in NI,\ p\equiv r\bmod q\). Take a fixed number of integer
templates
\[
                 x_i(v)=a_i v+b_i,\qquad
            1\le |a_i|=N^{o(1)},\qquad x_i(v)\asymp |a_i|M
\]
on this full real interval of v, with integer \(a_i,b_i\) of
either sign subject to these conditions. For distinct i and j
assume \(a_i/a_j\notin2^{\mathbb Z}3^{\mathbb Z}\).
For fixed marks \(f_i\) with means \(d_i\),
\[
 \boxed{\quad
     \sup_{\alpha\in\mathbb R}
        \left|\frac{\phi(q)\log N}{N}
           \sum_{\substack{p\in NI,\ p\ {\rm prime}\\p\equiv r\bmod q}}
             e(\alpha p)\left(\prod_i f_i(x_i(v))-\prod_i d_i\right)
        \right|\ \longrightarrow\ 0 .
       \quad}                                                        \tag{2}
\]
Here \(\phi\) denotes Euler's totient. The assertion applies along
every sequence of q, r and templates obeying the displayed conditions.
It gives the corresponding relative result whenever the population
is bounded below by a positive constant times \(N/(\phi(q)\log N)\).
Section 4 checks that condition and (1) for the prescribed prefixes.

## 2. Passing to odd spacings

Put \(g_i=v_2(a_i)=o(\log M)\). All \(g_i\) initial parities are
fixed as v varies. Even the halving bound keeps these states above
any fixed mark cutoff, so we may replace the inputs by
\[
       y_i(v)=T^{g_i}x_i(v)=A_i v+B_i,\qquad
     A_i=3^{Q_{g_i}(b_i)}a_i/2^{g_i},\quad B_i=T^{g_i}b_i .
\]
For signed intercepts this identity uses the signed extension of
the finite parity formula. Each \(A_i\) is odd with
\(1\le |A_i|=M^{o(1)}\), and \(y_i(v)\asymp |A_i|M\).
Indeed the linear part has this size and the nonnegative carry
is \(M^{o(1)}\) by the time bound. Distinct ratios are outside
\(3^{\mathbb Z}\). A prime with a huge initial grade imbalance
may produce a large factor \(3^{Q_{g_i}(b_i)}\). It is retained
in the landing formula below.

Use the nonnegative mass \(\phi(q)\log N/N\) per prime of the
class. The total mass is \(O(1)\) by the upper sieve of
[PRIME_INPUTS §1](PRIME_INPUTS.md). Take U independent uniform
on the first \(\lfloor M^\eta\rfloor\) nonnegative integers,
\(0<\eta<1/10\). Replacing the marks by those at \(y_i(v+U)\)
costs \(O(\sqrt\eta)+o(1)\) in (2). Indeed for each fixed U the
shift of arm i is \(A_i U\). For \(m=\lfloor (\log_2 M)/4\rfloor\),
the mass of v in any class modulo \(2^m\) is \(O(2^{-m})\)
by the same sieve on modulus \(q2^m\), since
\(\phi(q2^m)\ge 2^{m-1}\phi(q)\). A non-reduced class contains no
prime here. Oddness of \(A_i\) gives the same domination for the
low m bits of \(y_i(v)\). Now use the counted fusion estimate
as in PRIMES §2 for the shift \(A_i U\), whose logarithmic size
is at most \((\eta+o(1))\log M+O(1)\).

## 3. The weighted comparison on the cofactor

Here are the precise changes in the grid and orbit arguments of
[PRIME_GRIDS](PRIME_GRIDS.md) and PRIMES §§3–4. Use M in place
of N in all tests on the cofactor. The population of integer v
lies in \(MI-r/q\), with the same fixed proportions as \(MI\).
For each of the three real functions \(\psi\) in PRIME_GRIDS §3
use the density
\[
 W(z)= M\frac{\phi(q)\log N}{N}
       \sum_{\substack{p\in NI,\ p\ {\rm prime}\\p\equiv r\bmod q}}
                  \psi(\alpha p)\Pr_U\{v+U=z\}.
\]
This is \(O_\eta(1)\) since a cofactor interval of length
\(\lfloor M^\eta\rfloor\) corresponds to length
\(q\lfloor M^\eta\rfloor\) in the prime progression. Thus the
dyadic energy selection, positive correction, and estimates for
the very small frequencies in PRIME_GRIDS §§3–4 apply as written,
using M and full dyadic cells of \(MI-r/q\).

For the common grid take the scalar column 1 and denominator 1.
The weights \(A_i\) appear as the integral rows of CURVES (7).
Consider a tested nonzero frequency \(\beta\) on z with
\(|\beta|\ge M^{-1+4\kappa}\). Conditional on U, a cell of
length H becomes an interval of length at most
\(qH=N^{1-\kappa+o(1)}\) in p. Expand the class indicator by
its q additive characters. Apart from constant phases, the
frequencies needed on p are
\[
       l\alpha+(\beta+j)/q,\qquad l=0,1,-1,\quad 0\le j<q .
\]
They all obey the denominator condition of PRIME_GRIDS (1)
with a common positive exponent, on keeping the same compact
date set K of PRIME_GRIDS §2. In detail, Dirichlet approximation
with upper limit \(\lfloor N^{1-3\kappa}\rfloor\), if it gives
a denominator \(<N^c\), would after subtracting \(j/q\) give
a rational of denominator at most \(qN^c=N^{c+o(1)}\) approximating
\(l\alpha\) at distance \((1+o(1))|\beta|/q\).
The error in the Dirichlet approximation is \(o(|\beta|/q)\)
by the lower frequency cutoff. The exponent of this distance is
within the same small tolerance, up to \(o(1)\), of \(\nu s'\)
as in PRIME_GRIDS (2), because \(\log M/\log N\to1\).
The contradiction there applies after reducing c, including when
\(l=0\). This reasoning is uniform over j. Summing the absolute
values of the class indicator coefficients costs 1. The change
from H to \(qH\) and the factor \(M\phi(q)\log N/N\) together
cost only \(N^{o(1)}\). The conditional grid estimate thus holds
with a power saving on the same tested Fourier modes.

For clarity about transferring the orbit comparison, each arm of
the ordinary full cofactor sample is a consecutive progression
of positive integers of spacing \(|A_i|=M^{o(1)}\), possibly in
reverse order. For this sample the one-arm statements
[PR230, JOINT (1)–(2)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/JOINT.md)
give path tightness and polynomial residuals. The same spacing
satisfies the hypotheses of
[PR230, FLOW (6)–(7)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md)
for the simultaneous order and carry estimates. Here the spacing
exponent tends to zero and the entire odd spacing is already
subpower. These high probability inputs transfer by domination
on the **cofactor**, since the corrected weights are bounded
above and below. They would not follow just by comparing the
unpeeled input with a uniform integer on the whole height interval.

With these inputs the grid comparison, short maps and the
exceptional date deletion in PRIMES §3 apply. In CURVES §3 the
projected slopes \(A_i\) have subpower size, exactly what is
needed for the phase precision. They are odd and distinct modulo
powers of three. Thus the centered grades at
\(t_0=(1-\kappa)/\nu\) again have the conditional normal limit,
using \(L=\log M\). The same argument applies to the ordinary
unweighted cofactor by omitting the prime weights, or just by
using the grid of CURVES §§1–2 at column and denominator 1
without any exceptional date.

In the landing argument of CURVES §5 put
\(n=\lfloor\kappa L/\log 2\rfloor\) and use a **different** central
grade for each arm,
\[
             q_{*,i}=(\log(|A_i| M)-n\log2)/(2\nu).
\]
Then \(q_{*,i}/L\to t_0/2\), and solving the crossing equation with
\(\log y_i=\log(|A_i| M)+O(1)\) gives the same centered limit as
there. This is the spacing correction in
[PR230, INDEPENDENCE (5)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/INDEPENDENCE.md).
The relative variation of \(y_i\) on the cell is \(O(H/M)\).
For each fixed candidate time t and bin minimum grade \(q_0\)
in that section the rescaled argument has step of magnitude
\(J/M\), \(J=3^{q_0}2^{-t}|A_i|M=2^{n-O(\sqrt L)}\) up to fixed
factors. It follows that the same domination by \(O(1/J)\) per
integer holds for the mixed-family test. The logarithmic phases
have bounded continuous densities and discrepancy \(O(1/M)\)
from discretization under the ordinary cofactor, by monotonicity
and the derivative comparison for \(y_i/(|A_i|M)\) on normalized
coordinates. The terminal profile estimate thus applies both to
the ordinary cofactor and, by bounded domination, to the corrected
law. Removing the constant background and the correction as in
PRIMES §4 and finally letting \(\eta\downarrow0\) proves (2).

## 4. Size of the population for smooth moduli

For a modulus \(q=N^{o(1)}\) supported on a **fixed finite set of
primes**, and any reduced class r, we have
\[
    \#\{p\in NI:\ p\ {\rm prime},\ p\equiv r\bmod q\}
              \sim |I|N/(\phi(q)\log N).                           \tag{3}
\]
Here we use the classical zero-free region, log-free density
bound and truncated explicit formula, in the forms recorded by
[J. Maynard, *On the Brun–Titchmarsh theorem*, Propositions 6 and 8
and equations (4.4)–(4.5)](https://arxiv.org/pdf/1201.1777).
We spell out why they suffice in this range.

For bounded q this is the prime number theorem in fixed progressions.
For \(q\to\infty\), every real character modulo q factors through
one of finitely many moduli. At an odd prime power the kernel of
reduction to the prime has odd order, and at powers of two every
unit congruent to 1 modulo 8 is a square. The latter follows by
lifting an odd square one binary digit at a time. Since the
nonprincipal real L-functions of the fixed conductors do not
vanish at 1, the exceptional real zero in Proposition 6 cannot
occur for large q. Extra Euler factors introduce no zeros with
positive real part.

Write \(I=[a,b]\), and take \(T=q\log^4 N\) in the explicit formula.
By character orthogonality the normalized error after multiplication
by \(\phi(q)/N\) from the truncations at \(aN,bN\) is
\(O(\phi(q)\log^2 N/T)=o(1)\). Each nontrivial zero
\(\rho=\beta+i\gamma\) with \(|\gamma|\le T\) contributes in
absolute value at most
\[
   N^{-1}|((bN)^\rho-(aN)^\rho)/\rho|
                          \ll_I N^{\beta-1}
\]
by integrating the power on the interval. By Proposition 6 we
have \(1-\beta\ge c/\log(q(2+T))\) with an absolute \(c>0\).
Proposition 8 bounds the number over **all** characters with
\(1-\beta\le u\) by \(C(qT)^{C'u}\), for absolute constants.
Group \(1-\beta\) in dyadic ranges \([u,2u)\) starting at that
lower bound. The contribution of each is
\(O_I(\exp(-u\log N+2C'u\log(qT)))\). Their sum tends to zero
because \(\log(qT)=o(\log N)\). This proves the weighted count
\((|I|+o(1))N/\phi(q)\) for von Mangoldt. Prime powers of higher
exponent are negligible since \(q=N^{o(1)}\), and \(\log p\)
can be replaced by \(\log N\) with vanishing relative cost.
This proves (3).

Finally a prescribed parity prefix is exactly one class modulo
\(2^h\) by the parity bijection. A first odd letter gives a
reduced class. Use (3) and (2) with \(q=2^h\), and the template
\(qv+r\) for p. For \(5p\) the second template has coefficient
\(5q\). Individual component probabilities converge uniformly
since all arguments apply to arbitrary sequences of classes.
The limiting atom masses sum to one, so finite truncation gives
the stated total variation conclusion. This result covers rare
specified prefixes of sublinear length in \(\log N\). It does
not allow \(h\) comparable with \(\log N\), or give an effective
onset for changing h.
