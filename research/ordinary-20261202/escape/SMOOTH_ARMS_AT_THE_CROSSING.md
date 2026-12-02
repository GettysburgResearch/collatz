# Two known smooth arms close the entire negative-five crossing cylinder

Take the [least \(2,3\)-free core \(u\)](../coordinator/LEAST_CORE_CROSSING.md) of a positive integer missing 1. Suppose a bad odd source \(z=2^m a-1\), \(a\) odd and \(m\ge2\), has a singleton exit and \(a<u\). Write \(R=3^m a\). The native path reaches \(R-1\) at clock \(m\), and the first new odd-run entry is \((R-1)/2\). Since \(a<u\), **every bare smooth multiple** \(3^j a,\ j\ge0\), reaches 1. The native crest \(R-1\) is bad.

**Pointwise exclusions.** The crest parameter \(R\) cannot be \(7\bmod8\) and cannot be \(-5\bmod128\). At every member of the second cylinder, including every possible high binary continuation, one of the two positive starts \(R/3,3R\) shares a future with \(R-1\) within \(v_2(R+5)+2\) shortcuts of each start. The known standard start is supplied by the actual core minimum. This works for arbitrary ternary valuation \(h\) at its selected bad multiple \(3^h u\). In particular it applies at that multiple whenever its singleton launch satisfies \(a<u\), including \(2^m>3^h\). It applies at all the valuation-one crossings in the linked coordinator note.

At \(R\equiv7\pmod8\), direct iteration gives \(T^3(R-1)=T^3(3R)\). For \(R=8v+7\), the respective paths are
\[
 8v+6,\ 4v+3,\ 6v+5,\ 9v+8
 \quad\hbox{and}\quad
 24v+21,\ 36v+32,\ 18v+16,\ 9v+8 .
\]
Thus only \(R\equiv3\pmod8\) needs further consideration. Also \(R\equiv3\pmod{16}\) would make the new entry \(1\bmod8\), hence singleton as well, contrary to the known goodness of \(2y+1=R\). Every survivor is \(11\bmod16\).

Now set \(H=v_2(R+5)\ge7,\ B=(R+5)/2^H\). The following table gives the exact positive state after \(H\) clocks. The middle column lists the signed low representative through its first arrival at \(-1\).

| Ordinary start | Signed path | Actual state after \(H\) |
|---|---|---|
| \(R/3\) | \(-5/3,-2,-1\) | \(3^{H-2}B-1\) |
| \(R-1\) | \(-6,-3,-4,-2,-1\) | \(3^{H-3}B-1\) |
| \(3R\) | \(-15,-22,-11,-16,-8,-4,-2,-1\) | \(3^{H-4}B-1\) |

Each signed word continues at the odd fixed point \(-1\). Congruence modulo \(2^H\) preserves its first \(H\) parity decisions, including for the odd-denominator rational \(-5/3\). The difference from the signed value starts at \(2^H B\) times \(1/3,1,3\), respectively. It is multiplied by \(3^{p}/2^H\), with \(p=H-1,H-3,H-5\), giving the table.

For any positive odd \(K\equiv3\pmod4\), the integers \(K-1\) and \(3K-1\) meet after two steps, both at \((3K-1)/4\). With \(K=3^{H-3}B\), either \(K\) or \(K/3\) is \(3\bmod4\). The middle state therefore meets the upper or lower state in the table in two more steps. Both outer states belong to known standard components. This proves the entire cylinder exclusion.

At exact depths \(H=4,5,6\), the upper comparison from \(R/3\) still applies. Thus \(3^{H-3}B\equiv3\pmod4\) is excluded there as well. In the complementary half the native state shares its future with \(3^{H-4}B-1\). Also \(R/9\) is standard and \(T^H(R/9)=B\), as the signed representative \(-5/9\) reaches zero through \(-1/3\). These last observations describe the actual surviving branch without deciding its component.

Earlier shifted-power comparisons exhibit a genuine arbitrarily long delay at the same \(-5\) center. The bounded grade difference from the bare \(R/3\) pilot was proposed in this run's sibling investigation. The least-core condition supplies *both* smooth arms here, and the \(-15\) pilot puts them on the two immediately adjacent powers on opposite sides of the native crest. This eliminates the exact shell without any condition on its odd remainder. Other crest parameters and bad sources with \(a\ge u\) remain open. [Earlier signed obstruction](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/MERSENNE_EXPONENT_DESCENT.md) · [Exact replay](check_smooth_crossing_arms.py)
