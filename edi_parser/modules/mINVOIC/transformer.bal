
type InternalType EDI_INVOIC_INVOIC;

# Convert EDI string to Ballerina EDI_INVOIC_INVOIC record.
#
# + ediText - EDI string to be converted
# + return - Ballerina record or error
public isolated function transformFromEdiString(string ediText) returns anydata|error {
    EDI_INVOIC_INVOIC data = check fromEdiString(ediText);
    return transformRead(data);
}

isolated function transformRead(EDI_INVOIC_INVOIC data) returns InternalType => data;

# Convert Ballerina EDI_INVOIC_INVOIC record to EDI string.
# 
# + content - Ballerina record to be converted
# + return - EDI string or error
public isolated function transformToEdiString(anydata content) returns string|error {
    EDI_INVOIC_INVOIC data = transformWrite(check content.cloneWithType());
    return toEdiString(data);
}

isolated function transformWrite(InternalType data) returns EDI_INVOIC_INVOIC => data;
    