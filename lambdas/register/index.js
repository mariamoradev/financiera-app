exports.handler = async (event) => {
  console.log("Lambda ejecutada: REGISTER", event);
  return {
    statusCode: 200,
    body: JSON.stringify({ message: "OK - Register Lambda" }),
  };
};
