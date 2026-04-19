const AWS = require("aws-sdk");
const db = new AWS.DynamoDB();

exports.handler = async (event) => {
  const body = JSON.parse(event.body);
  await db.updateItem({
    TableName: "courses",
    Key: { id: { S: body.id } },
    UpdateExpression: "SET title = :t",
    ExpressionAttributeValues: {
      ":t": { S: body.title }
    }
  }).promise();
  return { message: "updated" };
};
