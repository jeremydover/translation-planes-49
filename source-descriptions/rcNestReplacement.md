# Planes from Hemi-Replacement of Nests in Replaceable Complexes dataset

## Reference
Dover, J. M. (2026). Replaceable complexes in regular spreads of PG(3,q) for small q: a dataset (Version 1.0.0) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.22928770

## Instance Data
id
==
Type: String
Description: The identifier from the replaceable complexes dataset indicating the nest to be reversed via hemi-replacement. Format must be "web-7-2-####"; values that correspond to replaceable nests that will give an actual plane are: 0001-0016, 0018, 0020-0021, 0024-0026, 0028-0034, 0037-0038, 0040-0041, 0043, 0046-0051, 0053-0055, 0057-0059, 0062-0063, 0068-0071, 0073, 0075, 0078

### Example
```json
{"id":"web-7-2-0001"}
```

## Implementation

### Function

rcNestReplacementImplementation(id);

### Input

id: string as described in the instance data

### Output

A Magma PlaneProj object modeling the plane obtained by replacing the nest found in the Replaceable Complexes dataset.

## Notes
This function attempts Bruck replacement first. If that fails, it falls back to more general hemi-replacement.