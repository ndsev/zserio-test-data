package expressions.checked_division;

// divisors which are read from the data, used in all places where a schema evaluates an expression
struct Quotient(uint16 expected)
{
    uint16 value : value == expected;
};

struct CheckedDivision
{
    uint8 divisor;
    uint16 total;
    uint8 items[total / divisor];
    uint8 remainder if total % divisor != 0;
    uint16 bounded : bounded <= total / divisor;
    Quotient(total / divisor) quotient;
    bit<total % divisor + 1> remainderBits;

    int32 dividend32;
    int32 divisor32;
    int64 dividend64;
    int64 divisor64;
    uint64 dividendU64;

    function int32 divide32()
    {
        return dividend32 / divisor32;
    }

    function int32 modulo32()
    {
        return dividend32 % divisor32;
    }

    function int64 divide64()
    {
        return dividend64 / divisor64;
    }

    function int64 modulo64()
    {
        return dividend64 % divisor64;
    }

    function uint64 divideU64()
    {
        return dividendU64 / divisor;
    }

    function uint64 moduloU64()
    {
        return dividendU64 % divisor;
    }

    function float64 divideFloat()
    {
        return total / (divisor + 0.0);
    }
};

// divisors which consist only of constants keep the plain operator, also when the compiler does not fold them
const bool USE_HALF = true;
const uint16 NUM_UNITS = 100;
const uint16 UNITS_PER_ITEM = NUM_UNITS / (USE_HALF ? 2 : 4);
const uint16 UNITS_LEFT = NUM_UNITS % (USE_HALF ? 3 : 5);

choice SelectedByConstant(uint16 selector) on selector
{
    case UNITS_PER_ITEM:
        uint8 small;
    case NUM_UNITS / (USE_HALF ? 3 : 5):
        uint16 large;
    default:
        uint32 other;
};
