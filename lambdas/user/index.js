exports.handler = async (event) => {
  console.log("Lambda ejecutada: USER", event);
  return {
    statusCode: 200,
    body: JSON.stringify({ message: "OK - User Lambda" }),
  };
};
