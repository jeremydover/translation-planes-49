# Planes from Bruen chains and tabs of chains
## Reference
Bruen, A.A., Inversive geometry and some translation planes, I. Geom. Dedicata 7:81-98, 1978.

Korchmarós, G., A translation plane of order 49 with non-solvable collineation group. J. Geom. 24:18-30, 1985.

Baker, R.D., Ebert, G.L., Weida, R., Another Look at Bruen Chains. J. Comb. Theory Ser. A 48:77-90, 1988.

Dover, J. M. (2026). Replaceable complexes in regular spreads of PG(3,q) for small q: a dataset (Version 1.0.0) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.22928770

## Instance Data
label
=====
Type: String
Description: A label describing the nest to be replaced. Possible values are:
  "Bruen-chain-1" - chain found by Bruen
  "Korchmaros-chain-1" - chain found by Korchmaros
  "BEW-BBdouble-1" - double tab provided as an example by Baker et al.
  Note: Most of the remaining tabs were likely known to Baker et al., but were not provided in their paper. Sourcing here is from replaceable complexes dataset. Initials before a tab description indicate the types of chains in the tab: B = Bruen, K = Korchmaros
  "WD-BBsingle-1", "WD-BBdouble-1", "WD-BBdouble-2", "WD-BKsingle-1", "WD-BKsingle-2", "WD-BKdouble-1", "WD-KKsingle-1", "WD-KKsingle-2", "WD-KKdouble-1", "BEW-BKKcross-1"

### Example
```json
{"label":"Bruen-chain-1"}
```

## Implementation

### Function

bruenChainsImplementation(label);

### Input

label: string indexing the desired plane

### Output

A Magma PlaneProj object modeling the plane obtained by reversing the chains/tabs of chains listed.