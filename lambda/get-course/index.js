const AWS = require("aws-sdk");
const db = new AWS.DynamoDB.DocumentClient();

exports.handler = async (event) => {
  const result = await db.get({
    TableName: "courses",
    Key: { id: event.id }
  }).promise();

  return result.Item || { message: "Course not found" };
};
