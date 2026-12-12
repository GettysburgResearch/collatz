# Choosing the least source when multipliers tie

**Proposed written lemma for [MEETING](MEETING.md).** Consider
the product of the forward boundary measure \(\mu_+\) from
[BOUNDARY](../avoidance/BOUNDARY.md) and probability Haar \(m_3\)
on the starting trit \(z\in\mathbb Z_3\). Use a forward infinite
word e. In this note every finite word is written in physical
order. For such a word w,
\[
    F_w(x)=C_w(x+V_w),\qquad C_w=3^{Q(w)}2^{-|w|},\qquad
    V_w=\tfrac13\sum_{j<|w|}w_{j+1}3^{-S_j(w)}.
\]
Put \(u_i=e|i,\ z_i=F_{u_i}(z)\). A comparison at date i
is any word v such that \(z_i\in F_v\mathbb Z_3\). Empty
words are allowed. The comparison wins over the source if
\[
          C_v>C_{u_i},\qquad\text{or}\qquad
          C_v=C_{u_i}\ \text{ and }\ V_v>V_{u_i}.                \tag{1}
\]
In the second case ordinary starts differ by the exact positive
integer \(V_v-V_{u_i}\) in favor of v. Equality of multipliers
forces equal lengths and equal counts. Legality for both words
then makes their difference in V integral at 3. Its denominator
divides a power of 3.

Let \(\mathcal I_L\) denote **no** win with \(i,|v|\le L\), and
\(\mathcal I=\bigcap_L\mathcal I_L\). We prove that
\[
                   0<c_+=(\mu_+\times m_3)(\mathcal I)\le1.     \tag{2}
\]
The statement treats the whole infinite family in (1).

## 1. From finite supremum to unit supremum

The quantity \(A(e,z)=\sup C_v/C_{u_i}\) over all comparisons
has finite values on a set of positive measure, and whenever
finite is attained almost everywhere. These facts follow from
[PHASE §§4–5](../avoidance/PHASE.md), including the nonzero
mass of its phase measure, which used the fixed-floor avoidance
bound. Only the original time window there is needed. That
argument never uses (2) or a first meeting with a smaller
start depending on x.

For a fixed pair \(u=u_i,v\), replace u by v and set
\[
               (u e',z)\longmapsto
                (v e',F_v^{-1}F_u z).
\]
This substitution is used on the legality set. The pushforward
of any restriction of the product measure is absolutely continuous
with respect to that measure. In fact the two prefix probabilities
are fixed positive factors by [CORNERS (1)](../kepler/CORNERS.md).
On trits the map is affine of nonzero slope between clopen balls,
with finite nonzero Haar measure ratio. These observations also
give a measurable inverse onto the image.

By CORNERS (2), the new value of A is the old value multiplied
by \(C_u/C_v\). Equivalently every earlier comparison extends
to a later date by appending actual letters to it, with unchanged
relative gain. Thus we can compute the supremum entirely after
the two paths join. Use a pair attaining the finite supremum.
There are countably many pairs, so a fixed choice works on a
set of positive measure. The substitution gives **positive**
measure to the locus \(A=1\).

## 2. Among unit gains

When \(A=1\), every actual multiplier is at least one by the
empty comparison. Equivalently all nonempty forward sums are
positive, by irrationality. On that set \(\mu_+\) restricts to
the probability law \(P_\uparrow\) of
[BALLOT](../path/BALLOT.md), since in BOUNDARY the time of the
ultimate minimum has to be zero. This proves the upper bound in (2).

For any comparison with \(C_v=C_{u_i}\), every forward prefix
of v also has gain at least one. Otherwise deleting that prefix
would increase the legal inverse gain. Let \(X\in\mathbb Z_2\)
be the unique binary source of e, and put \(d=V_v-V_{u_i}\).
The point \(X-d\) has first i letters v and joins X on that date,
by the affine equation and the unique source cylinder. Since the
counts agree, it too has positive forward multiplier sums forever.
By [CLUSTERS (2)](../path/CLUSTERS.md) and its infinite-law
conclusion, almost surely only finitely many such integer d exist.
The assertion holds also after restricting the product to \(A=1\).

Choose a comparison realizing the largest such d, including zero
as an option. Use the same prefix substitution as in §1. The new
A remains one. Any further gain tie at a later date has displacement
relative to the new path equal to its displacement relative to
the old path **minus d**, by the identical common suffix. This
applies also to an earlier tie after extending it to the common
suffix. No displacement can now be positive. Countability and
absolute continuity give (2).

In particular this step uses the actual additive term of the
shortcut map. A test comparing just strict inequalities of
multipliers could retain several different starts leading to
one endpoint.
