# bound_and_clamp.c

![CI Status](https://github.com/mofosyne/bound_and_clamp.c/actions/workflows/ci.yml/badge.svg)

Various macros for validating and guarding signals in C — bounds checking and value clamping with no heap allocation.

## Install

```sh
clib install mofosyne/bound_and_clamp.c
```

## Usage

### bound.h

Checks whether a value is within an **inclusive** range (`>=`, `<=`).

```c
#include "bound.h"

if (is_out_of_bound(sensor_reading, MIN_VAL, MAX_VAL)) {
    // handle error
}

is_above_bound(value, max)          // value > max
is_below_bound(value, min)          // value < min
is_within_bound(value, min, max)    // min <= value <= max
is_out_of_bound(value, min, max)    // value < min || value > max
```

### clamp.h

Constrains a value to a range.

```c
#include "clamp.h"

int safe = clamp_range(raw_input, 0, 100);

clamp_upper(value, max)             // min(value, max)
clamp_lower(value, min)             // max(value, min)
clamp_range(value, min, max)        // min <= result <= max
```

> **Note:** These are macros — arguments with side effects (e.g. `i++`) may be
> evaluated more than once. Use plain variables or simple expressions as arguments.

## Expected Test Output

Given `min = -2`, `max = 2`:

### Clamped Value Macros Outputs
| i | clamp_upper | clamp_lower | clamp_range |
|:---:|:---:|:---:|:---:|
| -5 | -5 | -2 | -2 |
| -4 | -4 | -2 | -2 |
| -3 | -3 | -2 | -2 |
| -2 | -2 | -2 | -2 |
| -1 | -1 | -1 | -1 |
|  0 |  0 |  0 |  0 |
|  1 |  1 |  1 |  1 |
|  2 |  2 |  2 |  2 |
|  3 |  2 |  3 |  2 |
|  4 |  2 |  4 |  2 |
|  5 |  2 |  5 |  2 |

### Bounded Value Macros Outputs
| i | is_below_bound | is_above_bound | is_within_bound | is_out_of_bound |
|:---:|:---:|:---:|:---:|:---:|
| -5 | **true** | false | false | **true** |
| -4 | **true** | false | false | **true** |
| -3 | **true** | false | false | **true** |
| -2 | false | false | **true** | false |
| -1 | false | false | **true** | false |
|  0 | false | false | **true** | false |
|  1 | false | false | **true** | false |
|  2 | false | false | **true** | false |
|  3 | false | **true** | false | **true** |
|  4 | false | **true** | false | **true** |
|  5 | false | **true** | false | **true** |

## License

GNUv3
