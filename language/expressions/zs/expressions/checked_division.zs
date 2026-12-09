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

// expressions which read no data keep the plain operator, so they stay constant expressions in constants and
// case labels, also when the compiler does not fold them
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

// a divisor of minus one in constants and case labels
const int32 MINUS_ONE = -1;
const int32 NEGATED_UNITS = NUM_UNITS / MINUS_ONE;
const int32 NEGATED_UNITS_LEFT = NUM_UNITS % MINUS_ONE;
const int32 NEGATED_HALF_UNITS = NUM_UNITS / (USE_HALF ? -2 : -4);

choice SelectedBySignedConstant(int32 selector) on selector
{
    case NEGATED_UNITS:
        uint8 negated;
    case (NUM_UNITS + 1) / MINUS_ONE:
        uint16 negatedNext;
    case NUM_UNITS / (USE_HALF ? -2 : -4):
        uint32 negatedHalf;
    default:
        uint64 other;
};

// divisions of wide operands read from the data
struct WideOperands
{
    varint dividendVarint;
    varint divisorVarint;
    varuint dividendVaruint;
    varuint divisorVaruint;
    int:32 dividendInt32Bits;
    int:32 divisorInt32Bits;
    bit:32 dividendUInt32Bits;
    bit:32 divisorUInt32Bits;
    int:64 dividendInt64Bits;
    int:64 divisorInt64Bits;
    bit:64 dividendUInt64Bits;
    bit:64 divisorUInt64Bits;

    function varint divideVarint()
    {
        return dividendVarint / divisorVarint;
    }

    function varint moduloVarint()
    {
        return dividendVarint % divisorVarint;
    }

    function varuint divideVaruint()
    {
        return dividendVaruint / divisorVaruint;
    }

    function varuint moduloVaruint()
    {
        return dividendVaruint % divisorVaruint;
    }

    function int32 divideInt32Bits()
    {
        return dividendInt32Bits / divisorInt32Bits;
    }

    function int32 moduloInt32Bits()
    {
        return dividendInt32Bits % divisorInt32Bits;
    }

    function uint32 divideUInt32Bits()
    {
        return dividendUInt32Bits / divisorUInt32Bits;
    }

    function uint32 moduloUInt32Bits()
    {
        return dividendUInt32Bits % divisorUInt32Bits;
    }

    function int64 divideInt64Bits()
    {
        return dividendInt64Bits / divisorInt64Bits;
    }

    function int64 moduloInt64Bits()
    {
        return dividendInt64Bits % divisorInt64Bits;
    }

    function uint64 divideUInt64Bits()
    {
        return dividendUInt64Bits / divisorUInt64Bits;
    }

    function uint64 moduloUInt64Bits()
    {
        return dividendUInt64Bits % divisorUInt64Bits;
    }
};
