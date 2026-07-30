
type InternalType EDI_ORDERS_ORDERS;

# Convert EDI string to Ballerina EDI_ORDERS_ORDERS record.
#
# + ediText - EDI string to be converted
# + return - Ballerina record or error
public isolated function transformFromEdiString(string ediText) returns anydata|error {
    EDI_ORDERS_ORDERS data = check fromEdiString(ediText);
    return transformRead(data);
}

isolated function transformRead(EDI_ORDERS_ORDERS data) returns InternalType => data;

# Convert Ballerina EDI_ORDERS_ORDERS record to EDI string.
# 
# + content - Ballerina record to be converted
# + return - EDI string or error
public isolated function transformToEdiString(anydata content) returns string|error {
    EDI_ORDERS_ORDERS data = transformWrite(check content.cloneWithType());
    return toEdiString(data);
}

isolated function transformWrite(InternalType data) returns EDI_ORDERS_ORDERS => data;
    