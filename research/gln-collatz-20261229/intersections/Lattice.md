# Parity costs on arbitrary lattice sections and progressions

**Proposed elementary lemma.** A convex body cut by a lattice may contain $P$ points which are extremely unevenly spread in every ordinary coordinate. Suppose the allowed values of each coordinate have at most $\theta$ bits of entropy per binary place, uniformly on every consecutive block of places **given the lower bits**. Then the number of surviving points is at most $P^\theta$ up to a subpower error. More generally this counts the distinct projected points for any integral linear projection of a lattice section.

The useful feature is that the exponent applies to the number of lattice points, with no separate charge for each coordinate's real range. The proof follows the spaces spanned by **short vectors** on the descending congruence lattices. This supplies an elementary way to use a parity budget on a translated generalized arithmetic progression of arbitrary shape. An application on separated orbit dates uses [Determinants §2](Determinants.md).

## 1. A finite form

Let $K\subset\mathbb R^d$ be compact convex and centrally symmetric about zero, $\Lambda\subset\mathbb Z^d$ a subgroup, and $S\subset (b+\Lambda)\cap(z+K)$ with $b$ integral, $z$ real. Take an integer matrix $L$ with $m$ rows and put $A=L(S)$, the set of **distinct** outputs. Translations of this output map are allowed. Assume $A$ is separated modulo $2^n$ (distinct output vectors have distinct residues). For each coordinate, for each $0\le a<c\le n$, and for every fixed residue modulo $2^a$, suppose the possible refinements modulo $2^c$ among its output values number at most
$$
                         2^{\theta(c-a)+E},                         \tag{1}
$$
where $0\le\theta\le1$, $E\ge0$. Put $P=\#(\Lambda\cap 2K)$. For fixed dimensions,
$$
                   \log_2 |A|\le\theta\log_2 P+O_{d,m}(E+1).       \tag{2}
$$
In particular the input projection need not be injective, and (1) need only hold on the selected outputs.

For $0\le j\le n$ define
$$
 \begin{aligned}
   \Lambda_j&=\{v\in\Lambda:Lv\in 2^j\mathbb Z^m\},\
   W_j&=\operatorname{span}_{\mathbb R}(\Lambda_j\cap 2K),\
   P_j&=\#(\Lambda_j\cap 2K).
 \end{aligned}
$$
The $W_j$ are nested rational subspaces and change on at most $d$ single steps. Record those steps directly at cost at most $md$ bits. On any interval $[a,c]$ in the remaining list the spaces are a common $W$. Write $\Gamma=\Lambda\cap W$, $\Gamma_j=\Lambda_j\cap W$ there. Then
$$
                 [\Gamma_a:\Gamma_c]\asymp_d P_a/P_c .             \tag{3}
$$

Here is the volume justification. Work inside $W$ and put $B=2K\cap W$. At either endpoint $j$, $\Gamma_j$ has $r=\dim W$ independent vectors in $B$ by definition. Thus $P_j=\#(\Gamma_j\cap B)$ is comparable to $\mathrm{vol}_r(B)/\det\Gamma_j$. For the lower bound average lattice counts in translates of $B/2$ over a fundamental cell. A translate with at least the mean number of points gives that many distinct differences in $B$ by fixing one point. For the upper bound use nearest cells in the norm of $B$. Rounding in the independent vectors shows covering radius at most $r/2$, so the cells at points in $B$ lie in $(1+r/2)B$. Ties can be broken translation-equivariantly, for instance lexicographically in lattice coordinates. Cell volume is the lattice determinant. The case $r=0$ is immediate. This proves (3).

In a fixed $W$ consider the image lattice $L\Gamma\subseteq\mathbb Z^m$. By Smith normal form, an integral unimodular output change makes it a direct sum of at most $\min(m,d)$ coordinate lattices with nonzero integer steps. Subdivide $[a,c]$ at all two-adic valuations of these steps strictly inside it. On a resulting interval $[u,v]$, the group
$$
     L\Gamma_u\bmod 2^v\mathbb Z^m
       \simeq \Gamma_u/\Gamma_v
$$
has order $2^{p(v-u)}$ where $p$ is the number of steps of valuation at most $u$. After division by $2^u$ it is the image of a coordinate $p$-plane under an invertible matrix modulo $2^{v-u}$. In the **original** output coordinates there are therefore $p$ coordinates whose projection is injective on this group, by a minor invertible modulo two.

Condition on the entire output modulo $2^u$. Two possible inputs differ by a vector in $\Lambda_u\cap2K\subseteq\Gamma_u$. The possible output refinements thus lie in one coset of the displayed group. It suffices to specify the refinements on those $p$ original coordinates. By (1) this costs at most
$$
                   \theta\log_2[\Gamma_u:\Gamma_v]+pE
$$
bits in log cardinality. Multiply the branching bounds. The indices telescope within each interval of constant $W$ and then (3) applies. The sequence $P_j$ is nonincreasing, so skipping the steps of changed space cannot increase the product of the ratios beyond $P_0=P$. The number of subdivisions is bounded in terms of $m,d$. This proves (2).

## 2. Actual Collatz outputs

Use binary logs, $M=2^N$, $\gamma=\log 3$, $\theta=H_2(1/\gamma)<0.95$. Suppose the coordinates of a selected vector are positive integer Collatz states in $[M,M^{1+o(1)}]$, and from each coordinate all shortcut successors through $2N+o(N)$ steps remain between $M^{1-o(1)}$ and $M^{1+o(1)}$. Any cyclic segment of distinct odd states in the strip has this property for its odd states, and for a noncyclic segment only $O(N)$ end dates need be removed. One may take $n=N+o(N)$ big enough to separate the states. The shortcut is $T(x)=(3^e x+e)/2$, $e=x\bmod2$.

Every $l$ consecutive shortcut departures in this horizon contain $l/\gamma+o(N)$ odd departures uniformly. Indeed telescope the log increments $e\gamma-1+e\log(1+1/(3x))$. At a fixed lower residue modulo $2^a$, the next $l$ input bits are in bijection with the next $l$ shortcut parities. This follows by changing an input by $2^j$, preserving earlier parities and changing the state after $j$ steps by an odd integer. The binomial bound on the weight window gives (1) with $E=o(N)$ uniformly in $a,l$, using the unrestricted bound for $l=o(N)$. The same holds for outputs multiplied by fixed powers $2^{o(N)}$, with $n$ enlarged by $o(N)$ as necessary.

Consequently any selected set of distinct such output vectors in a translated lattice section satisfies
$$
                             |A|\le P^\theta M^{o(1)}.             \tag{4}
$$
In one dimension this includes launches in a translated generalized arithmetic progression
$$
           x=x_0+\sum_{j=1}^d h_j a_j,\qquad 0\le h_j<H_j .
$$
For arbitrary integer strides $a_j$ of any sign and fixed $d$, take the input lattice $\mathbb Z^d$ and use the coefficient box. There are at most $(\prod H_j)^\theta M^{o(1)}$ distinct selected launches. No properness or coprimality condition is required. For example a lack of control of the higher digits of the strides does not prevent this parity count.

## 3. An application at two distant times, at every modulus

Take $k$ distinct consecutive positive odd states in $[M,M^{1+o(1)}]$. Let $t=O(N)$ with $\gamma t\ge N/2-o(N)$. Let $a,b,c,q$ be arbitrary integers with $q>0$ and
$$
                  q_*=q/\gcd(a,b,q)\ge M^{1/2-o(1)} .
$$
Then
$$
 \#\{i:i+t<k,\ a x_i+b x_{i+t}\equiv c\pmod q\}
           \le M^{\theta/2+o(1)} < M^{0.475}                        \tag{5}
$$
for sufficiently large $N$, with the same conclusion on a cyclic segment. This also covers nontrivial exact integer affine equations. The last strict inequality uses $\theta/2\approx0.474978$. In particular a family of exponent at least $1/2$ cannot be covered by a subpower list of such relations. The external arithmetic input to (5) is the finite-place Subspace Theorem through [Determinants §2](Determinants.md). The high-order probabilistic input of that note is **not** needed for (5).

Here are details allowing large, even, or highly composite moduli. Use the normalized row $R=(X,Y)$ of [Determinants (6)](Determinants.md). First condition on its two normalization powers, with $M^{o(1)}$ choices. After clearing them the new congruence on $R$ still has effective modulus at least $M^{1/2-o(1)}$. Use the tube $K=M^{o(1)}B$ of that note to contain the actual rows. The difference lattice $\Lambda$ consists of integer vectors satisfying the homogeneous congruence. It has index equal to the effective modulus in $\mathbb Z^2$ by the kernel-image formula. The integral transformation $T$ of that note sends $2K$ into a box of side length $M^{1/2+o(1)}$ and $T\Lambda$ has index at least $M^{1/2-o(1)}$.

In general, a subgroup of index $D$ in $\mathbb Z^m$ has at most
$$
            O_m(H^{m-1}+H^m/D)
$$
points in a box of side $H\ge1$. Use triangular Hermite normal form with positive diagonal entries $d_i$ of product $D$. Successively choosing the coordinates gives at most $\prod_i(1+H/d_i)$ choices, and expansion gives the bound. Here $H=M^{1/2+o(1)}$, giving $P\le M^{1/2+o(1)}$ by injectivity. Apply (4) to the two coordinates of $R$ and sum over the normalization choices. The original states are distinct so all the normalized rows in each class are distinct. This proves (5).

**Further application.** The same reasoning for $m$ separated dates as in [Determinants (1)](Determinants.md) gives $P\le M^{1-1/m+o(1)}$ for one congruence of effective modulus $\ge M^{1/m-o(1)}$. For simultaneous congruences use the **individual diagonal sizes** in the Hermite estimate if available. In particular if **all** physical coordinates are prescribed modulo one common $q\ge1$, all normalized differences are in $q\mathbb Z^m$ and so are their integral transforms. Every such fibre has at most
$$
                 M^{o(1)}\max(1,M/q^m)^\theta                       \tag{6}
$$
starts. The exponent $1/m$ for nearly injective common-modulus observations improves the $1/(m-1)$ threshold obtained from $m$ endpoint readings in [AnyModulus](AnyModulus.md). With $k=M^{\delta+o(1)}$, this gives $H(x_I\bmod q)\ge(\delta/m-o(1))N$ at $q\ge M^{1/m-o(1)}$ by summing marginal entropies over the $m$ dates. Use cyclic padding for sampling or remove the $O(N)$ end dates, of negligible entropy cost.

For sums of sufficiently large fixed numbers of independent **normalized** rows, the scalar concentration input to [Determinants](Determinants.md) instead gives maximum atom at most
$$
                   M^\epsilon/\min(M,q^m)
$$
on the whole row modulo $q$, for every fixed $\epsilon>0$. Indeed a given residue allows at most $M^{o(1)}\max(1,M/q^m)$ transformed integer vectors in the box, and each exact vector has the stated scalar bound. Here one does not apply the parity cost to sums.

This method allows arbitrary common modulus at these spacings. It does not prove the corresponding bound with independently chosen moduli of comparable size. In that variant their common factors may be too small to pass through the integral transformation. Neither (5) nor (6) produces the required congruences on a hypothetical orbit.

## 4. Exact algebraic relations, with a separate nonlinear exponent

At the same two dates as in (5), for **any nonzero real polynomial** $F$ of total degree at most a fixed $D$, the count of
$$
                              F(x_i,x_{i+t})=0
$$
is at most $M^{\theta/2+o(1)}$. If $F$ has no real linear factor, the count is at most $M^{1/3+o(1)}$. The coefficients can vary with the segment. A subpower list of such curves is allowed by summation. No version for arbitrary nonlinear congruences is claimed.

To see this, separate the $M^{o(1)}$ normalization classes and transform as in §3 to integer points in a box of side $H=M^{1/2+o(1)}$. Invertible linear changes preserve degrees and linear factors. A real line with at least two integer points is a rational line, so its inverse image is covered by (5) since both changes have rational coefficients. For the other factors we include the elementary convex-arc argument.

A real plane curve of bounded degree without a line component contains $O_D(H^{2/3}+1)$ integer points in a square of side $H$. It suffices to consider a real irreducible factor $f$ of degree at least two. If it involves only one variable there are no real zeros. Otherwise discard the boundedly many intersections of $f=0$ with $f_x f_y=0$. For second derivatives use
$$
            G=f_{xx} f_y^2-2 f_{xy}f_x f_y+f_{yy}f_x^2 .
$$
If $f$ divides $G$, every remaining implicit graph has second derivative identically zero, forcing a line factor if even one such graph exists. Otherwise discard the boundedly many intersections with $G=0$ too. Here the elementary plane Bézout bound suffices. Equivalently each pair of relatively prime polynomials has a nonzero resultant in one coordinate of degree $O_D(1)$ and each resulting fibre has at most $D$ roots of $f$ because no vertical factor occurs.

Cut the square by vertical lines at all discarded first coordinates and all intersections with its boundary. Each cut contributes $O_D(1)$ points. In each open slab the roots can be followed in order as at most $D$ monotone graph arcs of strict curvature. Indeed $f_y$ never vanishes there on the curve, and no branch can disappear within the slab without reaching the boundary. Each arc has length at most $2H$ by monotonicity. Between successive integer points ordered by first coordinate the edge vectors are distinct integer vectors, since the chord slopes are strictly ordered. Among $r$ distinct nonzero integer vectors the total length is $\gg r^{3/2}$ by counting those in a disk of radius a small constant times $\sqrt r$. Thus an arc contains $O(H^{2/3}+1)$ integer points, proving the claim.

For instance, conditional on the irrationality exponent input discussed in [Calendar](Calendar.md), a large primitive cycle wholly in a subpower strip cannot satisfy a bounded-degree algebraic prediction on more than a vanishing fraction of its dates at a lag as in (5). The argument does not supply such a prediction.
