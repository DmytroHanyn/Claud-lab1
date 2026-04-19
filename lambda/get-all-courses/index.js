const AWS = require("aws-sdk");
const db = new AWS.DynamoDB();

exports.handler = async () => {
  const data = await db.scan({ TableName: "courses" }).promise();
  return data.Items;
};
