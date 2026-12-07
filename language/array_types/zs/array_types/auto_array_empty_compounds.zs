package array_types.auto_array_empty_compounds;

struct EmptyStruct
{};

struct DisabledFieldsStruct(bool hasFields)
{
    uint32 value if hasFields;
    string text if hasFields;
};

choice EmptyCaseChoice(uint8 selector) on selector
{
    case 0:
        ; // no field in the selected case
    case 1:
        uint32 value;
};

struct AutoArray
{
    EmptyStruct emptyStructArray[];
    DisabledFieldsStruct(false) disabledFieldsStructArray[];
    EmptyCaseChoice(0) emptyCaseChoiceArray[];
};
