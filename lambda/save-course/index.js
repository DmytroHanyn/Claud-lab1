const AWS = require("aws-sdk");
const db = new AWS.DynamoDB();

exports.handler = async (event) => {
  const body = JSON.parse(event.body);
  await db.putItem({
    TableName: "courses",
    Item: {
      id: { S: body.id },
      title: { S: body.title }
    }
  }).promise();
  return { message: "saved" };
};
