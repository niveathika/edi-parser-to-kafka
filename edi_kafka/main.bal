import ballerina/file;
import ballerina/io;


listener file:Listener fileListener = new (path = string `${MONITER_PATH}`, recursive = false);

service file:Service on fileListener {
    remote function onCreate(file:FileEvent event) returns error? {
        do {
            if event.name.endsWith(".edi") {
                string filePath = MONITER_PATH + "/" + event.name;
                string content = check io:fileReadString(string `${filePath}`);
//                 edi_parser:ORDERSInterchange ordersinterchange = check edi_parser:interchangeFromEdiString(string `${content}`);
//                 log:printInfo("Edi file parsed", file = filePath, partner = ordersinterchange.interchangeHeader.interchange_header.sender.id, trx = ordersinterchange.transactions.length());
//                 foreach edi_parser:ORDERSTransaction trx in ordersinterchange.transactions {
//                     edi_parser:ORDERS|error body = trx.body;
//                     if body is error {
//                         log:printError("Quarantining malformed transaction", body);
//                         check kafkaProducer->send({
//                             topic: "edi.orders.quarantine",
//                             value: body.message().toBytes()
// });
//                     } else {
//                         string orderId = body.Beginning_of_message?.DOCUMENT_MESSAGE_IDENTIFICATION?.Document_identifier ?: "UNKNOWN";
//                         check kafkaProducer->send({
//                             topic: "edi.orders",
//                             key: orderId,
//                             value: body.toJsonString().toBytes()
// });
//                     }
//                 }

             }
        } on fail error err {
            // handle error
            return error("unhandled error", err);
        }
    }

}
