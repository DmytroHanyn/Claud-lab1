const AWS = require("aws-sdk");
const db = new AWS.DynamoDB.DocumentClient();

exports.handler = async () => {
  const data = await db.scan({ TableName: "courses" }).promise();
  return data.Items;
};
