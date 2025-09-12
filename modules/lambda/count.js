const { DynamoDBClient, ScanCommand } = require("@aws-sdk/client-dynamodb");

const client = new DynamoDBClient({});

exports.handler = async (event, context) => {
    console.log("---jepreel710---start-handler");
    console.log("---jepreel710---event", event);
    let TableName = process.env.DYNAMODB_TABLE;
    try {
        const command = new ScanCommand({
            TableName: TableName,
            Select: "COUNT"
        });
        
        const response = await client.send(command);

        console.log("---jepreel710---count", response);
        return response.Count;
    } catch (e) {
        console.log("---jepreel710---e", e);
        return e.message;
    }
};


