const AWS = require("aws-sdk");
const db = new AWS.DynamoDB.DocumentClient();

exports.handler = async (event) => {
  // Генеруємо id з назви курсу (як у документі)
  const id = event.title.replace(/ /g, "-").toLowerCase();

  await db.put({
    TableName: "courses",
    Item: {
      id:        id,
      title:     event.title,
      authorId:  event.authorId,
      length:    event.length,
      category:  event.category,
      watchHref: `http://www.pluralsight.com/courses/${id}`
    }
  }).promise();

  return {
    id:        id,
    title:     event.title,
    authorId:  event.authorId,
    length:    event.length,
    category:  event.category,
    watchHref: `http://www.pluralsight.com/courses/${id}`
  };
};