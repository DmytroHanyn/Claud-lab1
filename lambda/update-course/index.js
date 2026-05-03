const AWS = require("aws-sdk");
const db = new AWS.DynamoDB.DocumentClient();

exports.handler = async (event) => {
  await db.update({
    TableName: "courses",
    Key: { id: event.id },
    UpdateExpression: "SET title = :t",
    ExpressionAttributeValues: {
      ":t": event.title
    }
  }).promise();

  return { message: "updated" };
};