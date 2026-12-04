# Mason-Ostrom Planes

## Reference
G. Mason and T.G. Ostrom, Some Translation Planes of Order p^2 and of Extra-Special Type. Geom. Dedicata, 17:307-322, 1985.

## Instance Data
label
=====
Type: String
Description: One of the strings "7", "11-1", "11-1,1", "11-1,2", "11-1,3", indicating which of the Mason-Ostrom planes is constructed.

### Example
```json
{"label":"11-1"}
```

## Implementation

### Function

masonOstromImplementation(label);

### Input

label: string indexing the desired plane

### Output

A Magma PlaneProj object modeling the planes discovered by Mason and Ostrom.

### Note

There is a comment in this paper that this construction works for p=5, but this plane is not constructed in this paper, and uses a different construction technique; therefore it is not included.