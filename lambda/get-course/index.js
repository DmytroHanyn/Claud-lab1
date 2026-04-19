const AWS = require("aws-sdk");
const db = new AWS.DynamoDB();

exports.handler = async (event) => {
  const body = JSON.parse(event.body);
  const data = await db.getItem({
    TableName: "courses",
    Key: { id: { S: body.id } }
  }).promise();
  return data.Item;
};
