const AWS = require("aws-sdk");
const db = new AWS.DynamoDB.DocumentClient();

exports.handler = async (event) => {
  await db.delete({
    TableName: "courses",
    Key: { id: event.id }
  }).promise();

  return { message: "deleted" };
};
