exports.handler = async (event) => {
  console.log("Lambda ejecutada: LOGIN", event);
  return {
    statusCode: 200,
    body: JSON.stringify({ message: "OK - Login Lambda" }),
  };
};
