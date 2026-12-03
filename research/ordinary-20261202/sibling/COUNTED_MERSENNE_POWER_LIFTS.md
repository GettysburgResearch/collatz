# A strict counted sibling for every even base on two exponent families

Write \(x_k=2^k-1\), and let \(T\) be the positive shortcut map. For **every even integer \(b\ge2\)** the following actual starts meet at the same raw date with equal odd counts. The second start in each row is strictly smaller than the first.

| Exponent \(k\) | Range | Two starts | Date, writing \(m=v_2(k-1)\) |
|---|---|---|---|
| \(1+678b^{2^r}\) | \(r\ge8\) | \(x_k,\ 2^3 x_{k-3}=x_k-7\) | \(k+m+11\) |
| \(1+2b^{2^r}\) | \(r\ge55\) | \(x_k,\ 2^{19}x_{k-19}=x_k-(2^{19}-1)\) | \(k+m+58\) |

Thus the ordinary component has a Mersenne member below \(2^{-3}x_k\) or \(2^{-19}x_k\), respectively. For \(k\equiv1\pmod6\), \(M=2^{k+1}-1=3q\) cannot be PR205's least bad multiple. Indeed \(M\sim x_k\) by the even-exponent crest merger, and either smaller Mersenne representative is below \(q\). The first row always has \(k\equiv1\pmod6\); the second does also when \(3\mid b\). At \(b=6\) both families have simultaneously growing \(v_2(k-1)\) and \(v_3(k-1)\). The direct inverse search below provably cannot supply any smaller positive start within its stated growing budget on these sources.

## The two crest comparisons

Write \(k=1+2^m c\) with \(c\) odd, \(h=m+2\), and \(A=(3^{k-1}-1)/2^h\). For \(m\ge1\) this \(A\) is odd by \(v_2(3^{2^m}-1)=m+2\). At time \(k\), \(x_k\) is \(3^k-1\) with \(k\) odd departures; the ordinary start \(2^s x_{k-s}\) is \(3^{k-s}-1\) with \(k-s\) odd departures. Through the next \(h\) steps the respective low residues are those of \(2\) and \(B_s=3^{1-s}-1\), the latter with odd denominator. The common high parts at the start of these \(h\) steps are \(3\cdot 2^h A\) and \(3^{1-s}2^h A\). Odd-denominator rational representatives determine honest ordinary parities by reduction modulo powers of two.

The low representative \(2\) follows the standard two-cycle, with odd count \(\lfloor h/2\rfloor\) through \(h\) steps. The immediate lower exponent has representative \(B_1=0\) and makes only even departures until the end of this long prefix. The more distant arms furnish two different comparisons.

* \(B_3=-8/9\) arrives at 1 after 5 steps with 2 odd departures, exactly as the native representative 2 does at date 5. At all \(h\ge5\) the actual two states are \(C+27X,\ C+X\), where \(C=T^h(2)\), \(X=3^{\lfloor h/2\rfloor-2}A\), and the native arm still leads by three odd departures.
* \(B_{19}=3^{-18}-1\) arrives at 1 after 42 steps with 23 odd departures. At odd \(h\ge43\) it consequently stands at 2 with \(\lfloor h/2\rfloor+3\) odd departures. The actual states are \(1+3^{16}X,\ 2+X\), where \(X=3^{\lfloor h/2\rfloor-15}A\) and the native arm leads by sixteen odd departures.

For odd \(m\), hence odd \(h\), the first pair absorbs the outstanding count in nine further steps whenever \(X\equiv237\pmod{512}\). On the low representatives the upper starts at 6400 and the lower at 238. Both end at 38, the upper using one odd step and the lower four. The second pair absorbs in 56 further steps whenever \(X\equiv45868664905351141\pmod{2^{56}}\). At this representative both end at 3538651126509623, with 17 upper and 33 lower odd departures. In both checks a shift of \(X\) by a multiple of \(2^t\) preserves all \(t\) decisions. The final affine slopes agree because the grade difference has been absorbed. Thus every indicated lift yields a true equality of ordinary integers and grades.

## How the actual exponent supplies the winning residue

Put \(U_m=(3^{2^m}-1)/2^{m+2}\). Squaring gives \(U_{m+1}=U_m(1+2^{m+1}U_m)\), so \(U_m\) is constant modulo \(2^t\) once \(m+1\ge t\). Write that stable residue as \(U_*\). Also
\[
 A=U_m\sum_{i=0}^{c-1}(3^{2^m})^i\equiv cU_*\pmod{2^t}
 \quad(m+1\ge t).
\]
In the gap-three comparison at odd \(m\), \(X=3^{(m-3)/2}A\). In the gap-nineteen comparison it is \(3^{(m-29)/2}A\). Exact modular powering gives \(U_*=61\bmod512\) and \(U_*=50065956099373629\bmod2^{56}\). This proves the following two tests on entire sets of ordinary sources, with arbitrary odd cofactor \(c\).

| Odd \(m\) | Sufficient congruence | Winning exponent gap |
|---|---|---|
| \(m\ge9\) | \(3^{(m-1)/2}c\equiv339\pmod{512}\) | 3 |
| \(m\ge55\) | \(3^{(m-1)/2}c\equiv1\pmod{2^{56}}\) | 19 |

For instance \(339\cdot61/3=237\bmod512\); at 56 bits multiply the stable residue by \(3^{-14}\). In the theorem write \(b=2^\nu u\) with \(u\) odd. The row with coefficient \(678=2\cdot339\) has \(m=1+\nu2^r\), \(c=339u^{2^r}\); the other has the same \(m\) and \(c=u^{2^r}\). Every odd unit modulo \(2^t\) has exponent dividing \(2^{t-2}\) for \(t\ge3\), and \(2^{t-2}\mid\nu 2^{r-1}\) when \(r\ge t-1\). This proves the table uniformly in the base. [Exact replay](check_second_crest.py)

## Most indices for each fixed even base

For each fixed even base \(b=2^\nu u\), \(\nu\ge1\), the exponent \(k_a=1+2b^a\) has the gap-three counted merger on all but \(O_b(K/\sqrt{\log(2+K)})\) members of every interval of \(K\) consecutive positive indices \(a\), by native date \(k_a+v_2(k_a-1)+2+\lfloor\log_2 K\rfloor+O(1)\). This assertion uses PR222's Haar estimate for fixed affine families. On each parity of \(a\) the two states above have fixed \(C\in\{1,2\}\) and fixed grade gap three. The bad \(X\) classes through \(t\) steps modulo \(2^t\) number \(O(2^t/\sqrt{t})\). For \(v_2(k_a-1)+1\ge t\), the actual \(A\) equals \(u^a U_*\pmod{2^t}\). Moving \(a\) to \(a+2\) therefore multiplies \(X\) by \(3^\nu u^2\pmod{2^t}\). This fixed odd integer exceeds one and has order \(\gg_b2^t\), by the valuation of its iterated squares. Each residue is visited \(O_b(1)\) times in the interval upon choosing \(t=\max(3,\lfloor\log_2K\rfloor)\). The at most \(O(t)\) initial indices before stabilization are absorbed. When \(3\mid b\), this supplies actual selected-source exclusions on the same index set. [PR222 mixed affine families](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md)

## What a competing direct inverse search costs on the same sources

The all-ascent budget is the earlier [Lean-checked inverse odd-budget theorem](https://github.com/GettysburgResearch/collatz/blob/486b0421f34f332645c46a723033eda480718d69/research/lean-global-resolvent-20261121/overview/INVERSE_ODD_BUDGET.md). Its specialization to the two counted-witness towers above follows here. For any ordinary \(x=x_k>1\), put \(J=v_3(x-1)\). At every \(0\le i\le k\), any positive \(w<x\) which reaches \(T^i x\) along an arbitrary number of ordinary steps must make **more than \(i+J\) odd departures**. For odd \(k>1\), \(J=1+v_3(k-1)\) by \(x-1=2(2^{k-1}-1)\). In particular the excess odd budget grows at least as \(2^r\) on either displayed tower when \(3\mid b\).

To prove this, reverse the given word starting at \((3/2)^i(x+1)-1\), the actual \(i\)-th state. Do the same affine substitutions starting from \(P=2(3/2)^i-1\), which sets the original variable \(x\) to 1. After \(L\) reverse letters including \(d\) odd inverses the difference of the two sites equals \(\alpha(x-1)\), where \(\alpha=2^{L-i}3^{i-d}\). If total odd depth is at most \(i+J\), the difference stays ternary-integral at every prefix. No denominators outside 2 and 3 occur. Through each of the first \(L\le i\) reverse clocks the virtual site is at least \(2(3/2)^{i-L}-1\ge1\): at a site \(y\ge1\) the smaller of its two real inverse substitutions is \((2y-1)/3\). If the word ends in this range then \(d\le L\), hence \(\alpha\ge(3/2)^{i-L}\ge1\), and the physical endpoint is at least \(x\).

At \(L=i\) the dyadic denominator has also cleared. Indeed the difference is then dyadic-integral and its partner is an integer. The virtual site is a positive integer there and at all later inverse prefixes: the same two integrality checks apply and a positive integral inverse of a positive integer is again positive. Finally write the endpoint affine form as \(\alpha(x+1)-D\). At the signed start \(x=-1\) the initial state is \(-1\), and both real inverse substitutions preserve \(( -\infty,-1]\), giving \(D\ge1\). At the virtual start \(x=1\) the final value \(2\alpha-D\) is at least one, forcing \(\alpha\ge1\). The physical endpoint is again at least \(x\), contradiction.

The normalization of the odd part of \(3^{2^m}-1\), shadowing of the positive two-cycle, and the rotation after that shadow are methods already present in [PR226's fixed-base power theorem](https://github.com/GettysburgResearch/collatz/blob/beed887c472e693b61921034cf47f1406b1f575c/research/astra-unbounded-20261130/explorer_a/FIXED_BASE_DYADIC_POWERS_AND_FERMAT_COFACTORS.md). Here the two smaller Mersenne starts have fractional low representatives, and the immediate smaller exponent has a zero representative. The specific gap-three and gap-nineteen comparisons, exact winning residues, integer families for every even base, and the inverse budget on their growing positive ternary shadow supply the selected ordinary conclusions. The proof gives descent and a counted sibling on the stated sources. It leaves the other exponents and the universal sibling claim open.
