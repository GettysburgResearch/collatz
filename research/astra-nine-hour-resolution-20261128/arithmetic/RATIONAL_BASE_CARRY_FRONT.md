# Rational-base halving and the disappearance of an earlier prefix

**Proposed written results.** In the canonical base \(3/2\) of Akiyama, Frougny and Sakarovitch write
\[
 {\rm val}(d_{k-1}\cdots d_0)=\tfrac12\sum_{i=0}^{k-1}d_i(3/2)^i,\qquad d_i\in\{0,1,2\}.
\]
A positive integer has a unique admissible word with nonzero leading digit. Its prefixes have nonnegative integer value, and its low digit is \(d_0=[2n]_3\). Eliahou and Verger-Gaugry prove that an odd shortcut step appends a low digit 1. Their Question 4.4 asks for a rule for an even step and its possible bearing on convergence. The elementary carry rule below answers the computational part and gives an all-future constraint on a prefix. The conjecture remains open. No priority claim is made for rational-base transducers in general. [Eliahou and Verger-Gaugry, §§2.1, 3.1, 4](https://arxiv.org/html/2504.13716v1)

An independent concurrent packet gives the same three-state halving table and finite charged-cut reconstruction. Its companion treats finite-word acceptance and the loss of integrality of a formal schedule. These are shared mechanisms. The extinction date and the leading rotation law below are stated with their own proofs. [PR222 finite carries](https://github.com/GettysburgResearch/collatz/blob/00e8330700e200e0b77ca9bd456d70944dba802d/research/astra-global-pursuit-20261128/dynamics/RATIONAL_BASE_CARRIES.md) · [PR222 charged bridges](https://github.com/GettysburgResearch/collatz/blob/00e8330700e200e0b77ca9bd456d70944dba802d/research/astra-global-pursuit-20261128/dynamics/FINITE_CHARGED_BRIDGES.md)

## One even step

Read the digits from least to most significant. Start a carry \(c=0\). At input digit \(d\), choose \(f=[2(d-2c)]_3\) in \(\{0,1,2\}\), output \(f\) and replace \(c\) by \(c'=(2c+2f-d)/3\). The entry in the table is \((f,c')\).

| Incoming \(c\) | \(d=0\) | \(d=1\) | \(d=2\) |
|---|---|---|---|
| 0 | (0,0) | (2,1) | (1,0) |
| 1 | (2,2) | (1,1) | (0,0) |
| 2 | (1,2) | (0,1) | (2,2) |

For an even input integer \(n\) the resulting word, with leading zeroes removed, is exactly the canonical word of \(n/2\). To verify this, take the canonical words of \(n\) and \(m=n/2\), padding them at the high end. Let \(n_i,m_i\) be the integer prefixes after deleting \(i\) low digits. Define \(c_i=n_i-2m_i\). The identities \(2n_i=3n_{i+1}+d_i\), \(2m_i=3m_{i+1}+f_i\) give \(3c_{i+1}=2c_i+2f_i-d_i\), with \(c_0=0\). Reduction modulo three determines \(f_i\) uniquely. Induction and the table give the asserted transduction on all digits. This argument also works when just a low suffix is read. Digit 1 resets the outgoing carry to 1 from every state. Between successive 1s, a carry in \(\{0,2\}\) remains unchanged.

For a run formulation put \(s=d-1\) and \(u=c-1\). A zero signed digit sends out carry zero and writes \(-u\). A nonzero signed digit \(s\) reached with empty carry writes \(-s\) and carries \(-s\). On a nonzero run with nonzero carry, the carry stays fixed and the output is \(s\) if \(s=u\), zero otherwise. Odd steps append a zero signed digit. Positive integers have high padding \(-1\) in these coordinates.

## A two-date extinction theorem for every earlier cut

Fix any time in any actual positive shortcut orbit and call its integer \(a\). Following the orbit from there, count odd steps \(r\) and even steps \(h\). In the canonical word of the present state discard the \(r\) lowest digits, padding by high zeroes if the word is shorter. Let \(m\) be the nonnegative integer represented by the surviving prefix.

For the \(j\)-th subsequent even step, indexed starting at \(j=0\), run the table on just the low suffix formed by the odd appends since the cut. Call its outgoing carry \(c_j\in\{0,1,2\}\). At every later time,
\[
        a=2^h m+\sum_{j=0}^{h-1}2^j c_j,\qquad
        m\in\{\lfloor a/2^h\rfloor,\,\lfloor a/2^h\rfloor-1\}.
        \tag{1}
\]
Initially \(m=a\). Each odd step appends a trit and increases the discarded length by one, so preserves \(m\). At each even step the preceding prefix calculation gives \(2m_{\rm new}=m_{\rm old}-c_j\). Iterating proves the first identity. The carry sum is between zero and \(2(2^h-1)\); reducing it modulo \(2^h\) proves the two-value assertion, including \(h=0\).

Put \(b=\lfloor\log_2 a\rfloor\). The first even count at which the prefix vanishes belongs to \(\{b,b+1\}\). For \(h<b\), (1) gives \(m\ge1\), whereas \(m=0\) at \(h=b+1\). Once zero it remains zero and every later outgoing carry at this cut is zero. Every positive orbit has infinitely many even steps: an infinite run of odd steps from \(x\) would make \(x+1\) divisible by unbounded powers of two. In particular **the entire future carry stream at each earlier cut is a finite, redundant binary expansion of the ordinary integer at that cut**, with the exact value in (1). Both alternatives for the extinction date occur.

## The leading length along a hypothetical escape

Let \(L(n)\) be the length of the canonical word of \(n\), and \(M_k\) the largest positive value of a word of length at most \(k\), with \(M_0=0\). The children of each prefix value \(p\) fill the consecutive integers from \(\lceil3p/2\rceil\) through \(\lfloor(3p+2)/2\rfloor\). Including the empty and zero-padded prefix, induction proves that all integers between 0 and \(M_k\) occur and
\[
     M_{k+1}=\lfloor(3M_k+2)/2\rfloor,\qquad
     A=\lim_k M_k(2/3)^k>0,\qquad 0<A(3/2)^k-M_k\le2.
     \tag{2}
\]
The last two assertions follow by writing the one-step positive rounding increment as \(1/2\) or 1 and summing the geometric series. The maximal-word recurrence is the saturation construction in the cited paper. In particular \(L(n)=\log_{3/2}n+O(1)\). Except when \(n\) is within an absolute distance of a length threshold, its length equals \(\lceil\log_{3/2}(n/A)\rceil\).

For an escaping positive orbit \(n_t\), the usual corrected height \(H\) is finite by uniform orbit-set packing. It changes by \(3/2\) on odd steps and \(1/2\) on even ones, while \(n_t/H(n_t)\to1\). Indeed the log of its defining positive product is bounded by one third the summable tail of odd reciprocals. Hence
\[
      \log_{3/2}(n_t/A)=\theta+r_t-\lambda h_t+o(1),\qquad
      \theta=\log_{3/2}(H(n_0)/A),\quad \lambda=\log_{3/2}2.
      \tag{3}
\]
Here \(r_t,h_t\) are counts of odd and even shortcut departures since the initial state; \(h_t\) excludes the halving already folded into each odd shortcut. Equation (3) uses ordinary positivity in the corrected-height input. [Corrected-height and packing references](ORDINARY_CONFORMAL_PRESSURE.md)

Index the even departures by \(j=0,1,\ldots\), and let \(\Delta_j\) be the length lost on that even step. The indicator sequence of exceptional \(j\) where the following fails has natural density zero:
\[
     \Delta_j=
       \lceil\theta-j\lambda\rceil-\lceil\theta-(j+1)\lambda\rceil.
       \tag{4}
\]
In fact (2) and (3) give (4) whenever neither argument is within \(\epsilon\) of an integer, for all sufficiently large \(j\) depending on \(\epsilon>0\). The perturbation from the preceding odd steps is integral in (3). The irrational rotation by \(\lambda\) implies the upper density of the two excluded neighborhoods is at most \(4\epsilon\); then send \(\epsilon\) to zero. In particular every fixed block of one- and two-digit losses at even dates has the rotation-word frequency given by (4). The frequency of two-digit losses is \(\lambda-1\).

## The global inference still needed

Writing \(J_t=r_t-h_t-L(n_t)\), convergence of every positive integer to 1 is equivalent to \(\sup_t J_t<\infty\) for each individual start. In the basin of 1 the terminal two-cycle has one odd and one even step. On an escape (3) gives \(J_t=(\lambda-1)h_t+O_{n_0}(1)\to\infty\). On any other positive cycle every odd factor \((3n+1)/(2n)\) is strictly smaller than two, while each even factor is \(1/2\). Equality of the full product to one forces strictly more odd than even steps per lap, and the cyclic lengths stay bounded.

Thus an upper bound of \(h_t+O_{n_0}(1)\) for the number \(r_t-L(n_t)\) of high zeroes among the generated positions, when this number is positive, would suffice. The exact finite carry expansion (1) controls each individual earlier cut and its extinction date. It gives no uniform upper bound for their moving interface as additional odd positions are inserted. Equation (4) in fact dictates a larger speed on a putative escape. No such escape or additional cycle is excluded here.

The [exact checker](check_rational_base_front.py) tests 10,000 even and 10,000 odd updates. For each of 2,048 starts it checks the literal suffix, surviving high prefix, every weighted-carry identity through two extra even dates, and the date of first disappearance. The two dates occurred respectively at 1,059 and 989 starts. The all-time statements above use the proof, not the finite counts.
