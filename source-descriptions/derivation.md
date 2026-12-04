# Derivation

## Reference
Ostrom, T.G., Translation planes and configurations in Desarguesian planes. Arch. Math. 11:457-464, 1960.

## Instance Data
sourcePlane
===========
Type: String
Description: The identifier of the plane which is being derived. This is the id field for the corresponding plane in the planes.jsonl data file.

derivationSet
=============
Type: Sequence of integers
Description: A sequence of point labels in the reference model which comprises a derivation set.

### Example
```json
{"sourcePlane":"pp49-1250","derivationSet":[2402,2410,2412,2416,2429,2435,2448,2451]}
```

## Implementation

### Function
derivationImplementation(sourcePlane,derivationSet);

### Input
sourcePlane: string identifying the plane in the database
derivationSet: Sequence of integers representing points in the reference model (1-based)

### Output
A Magma PlaneProj object modeling the derived plane.
