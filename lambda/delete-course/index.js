const AWS = require("aws-sdk");
const db = new AWS.DynamoDB();

exports.handler = async (event) => {
  const body = JSON.parse(event.body);
  await db.deleteItem({
    TableName: "courses",
    Key: { id: { S: body.id } }
  }).promise();
  return { message: "deleted" };
};
