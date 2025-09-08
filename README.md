---

🚀 Guía de Configuración Inicial para el Proyecto
1. Clonar el repositorio
git clone https://github.com/mariamoradev/financiera-app.git________________________________________
2. Configurar variables de Terraform
📌 Importante: Nunca subas tu archivo terraform.tfvars a GitHub.
1.	Copia el archivo de ejemplo a tu configuración local:
En Windows (PowerShell)
Copy-Item terraform.tfvars.example terraform.tfvars
2.	Edita terraform.tfvars con tus valores locales (ejemplo: owner, env, etc.).
⚠️ Nota: No uses guiones bajos _ en project_name. Usa guiones medios - (ejemplo: financiera-app) porque S3 no acepta _.
________________________________________
3. Configuración de AWS CLI
Cada desarrollador debe configurar su perfil de AWS en su máquina.
Opción 1: Usar aws configure
aws configure --profile my-dev
Opción 2: Exportar variables de entorno
export AWS_PROFILE=my-dev
Verificar identidad
aws sts get-caller-identity --profile my-dev
Si esto devuelve tu cuenta de AWS, la configuración es correcta ✅.
________________________________________
4. Inicializar y desplegar con Terraform
Ejecuta los siguientes comandos en orden:
terraform init          # Inicializa el proyecto
terraform fmt           # Formatea los archivos .tf
terraform validate      # Valida la sintaxis
terraform plan -out=tf.plan   # Muestra los cambios a aplicar
terraform apply tf.plan       # Aplica los cambios
👉 También puedes hacerlo en un solo paso:
terraform apply
Y luego responde con yes cuando te lo pida.

Probar endpoints (Postman / Thunder Client / curl)
Register
POST ${api_endpoint}/register
Headers:
  Content-Type: application/json
Body:
{
  "username": "maria",
  "password": "123456"
}
curl
curl -X POST "${api_endpoint}/register" \
  -H "Content-Type: application/json" \
  -d '{"username":"maria","password":"123456"}'
________________________________________
Cómo actualizar código de Lambdas (flujo de trabajo)
1.	Edita lambdas/<function>/index.js.
2.	Ejecuta:
3.	terraform plan
4.	terraform apply
Terraform utiliza archive_file para crear el ZIP y actualizar la Lambda automáticamente.
________________________________________
Comandos útiles AWS CLI para verificar recursos
# listar buckets

aws s3 ls 

# listar funciones lambda

aws lambda list-functions --region us-east-1

# listar tablas DynamoDB

aws dynamodb list-tables --region us-east-1 

# listar colas SQS

aws sqs list-queues --region us-east-1 

# ver secrets

aws secretsmanager list-secrets --region us-east-1 

# ver APIs HTTP

aws apigatewayv2 get-apis --region us-east-1 

Despues de hacer las modificaciones del trabajo y quere subir los cambios se debe colocar lo siguiente: 


🔹 Inicializar Terraform
Comando:

terraform init
•	Descarga los providers.
•	Configura el backend S3 (devteam-terraform-backend).
•	Bloquea el state para trabajo en equipo.
________________________________________
🔹 Revisar plan antes de aplicar
Comando:

terraform plan
•	Muestra todos los recursos que Terraform creará.
•	Permite verificar que todo coincide con lo esperado.
________________________________________
🔹 Aplicar la infraestructura
Comando:

terraform apply
•	Terraform te pedirá confirmación → escribir yes.
•	Crea todos los recursos en AWS: DynamoDB, S3, SQS, Lambdas, API Gateway, Secrets Manager y CloudWatch.
🔹 Outputs
Después de aplicar, Terraform mostrará información importante para desarrollo:
•	API endpoint: api_endpoint
•	Buckets S3: bucket_avatars, bucket_email_templates, bucket_transaction_reports
•	Colas SQS: queue_create_request_card_url, queue_notification_email_url
•	Tablas DynamoDB: dynamodb_user_table, dynamodb_card_table, dynamodb_transaction_table, dynamodb_card_error_table, dynamodb_notification_table, dynamodb_notification_error_table
•	Secrets ARN: password_secret_arn
Esto permite a los integrantes B, C y D conectar sus servicios sin modificar Terraform.
________________________________________
🔹 Consideraciones importantes
•	Backend remoto S3: Todos los integrantes usan el mismo bucket para mantener el state centralizado.
•	Locking: Evita que dos personas apliquen cambios al mismo tiempo.
•	Variables: Se centralizan en terraform.tfvars → fácil de modificar sin tocar código.
•	Tags homogéneas: Todos los recursos tienen Project, Owner, Env.
•	Buckets S3 privados por defecto.
•	Lambdas Node.js 18 placeholders: Permiten que API Gateway funcione desde ya, pueden reemplazarse después.
•	IAM Roles: Aplican mínimo privilegio según recursos del proyecto.
•	DLQ en SQS: Para manejar errores de forma correcta según el enunciado.
•	CloudWatch Alarms: Detectan errores de Lambdas automáticamente.
🔹 GitHub / Control de versiones
Se ignoraron archivos que no deben subirse:
•	.terraform/ y .terraform.lock.hcl
•	*.tfstate, *.tfvars
•	Node.js: node_modules/
•	Lambdas: *.zip
•	Logs y IDEs



2️⃣ Cómo corroborar que todo se subió a AWS
Después de hacer terraform apply:
1.	Terraform te mostrará los outputs que definiste (api_endpoint, bucket_avatars, etc.).
2.	Puedes corroborar en la consola de AWS directamente:
•	S3: Ve a S3 → busca tus buckets (financiera_app-dev-avatars, etc.)
•	DynamoDB: Ve a DynamoDB → verifica que las tablas existan con los nombres correctos
•	SQS: Ve a SQS → revisa las colas y sus DLQ
•	Lambda: Ve a Lambda → revisa que las funciones estén creadas con los nombres correctos
•	API Gateway: Ve a API Gateway → HTTP API → revisa /register y /login
•	Secrets Manager: Ve a Secrets Manager → revisa que tu secreto exista
•	CloudWatch: Ve a CloudWatch → verifica que existan las alarmas
Así confirmas que Terraform efectivamente aplicó todos los recursos.


Lambdas:

 


BUCKET S3:

 




Dynamo db tablas:

 

SQS:

 
Secrets Manager:

 
CloudWatch:

 

Apigatwey:

 




📌 Resumen de lo realizado en el proyecto (Parcial de Sistemas Distribuidos)
1. Terraform inicializado
•	Se configuró Terraform con un backend en S3 para guardar el estado remoto.
•	Se corrigió el nombre del bucket (Terraform no acepta _, solo -).
•	Se usaron variables (var.project_name y var.env) para mantener la infraestructura organizada y reutilizable.
________________________________________
2. Recursos creados en AWS con Terraform
Cuando corriste terraform apply, se crearon 19 recursos en AWS.
Los más importantes son:
•	S3 Buckets
o	financiera-app-dev-avatars (para guardar avatares).
o	financiera-app-dev-templates-email-notification (para plantillas de email).
o	financiera-app-dev-transactions-report-bucket (para reportes de transacciones).
•	DynamoDB Tables
o	financiera_app-user-table (usuarios).
o	financiera_app-transaction-table (transacciones).
o	financiera_app-card-table y financiera_app-card-table-error.
o	financiera_app-notification-table y financiera_app-notification-error-table.
•	Secrets Manager
o	financiera_app-dev-password-secret-s88kcJ (para guardar contraseñas/secretos).
•	SQS Queues
o	financiera_app-dev-create-request-card-sqs.
o	financiera_app-dev-notification-email-sqs.
•	API Gateway (HTTP API v2)
o	Creada con rutas /register y /login.
o	Integrada a las Lambdas register_user y login_user.
•	Lambdas
o	register_user: responde "OK - Register Lambda".
o	login_user: responde "OK - Login Lambda".
•	CloudWatch Alarms
o	Monitorean los errores en las Lambdas de register y login.
________________________________________
3. Archivos principales en Terraform
Los más importantes que editamos y corregimos:
•	lambda.tf → Definición de las funciones Lambda y sus permisos.
•	apigateway.tf → Configuración de API Gateway, rutas /register y /login, y permisos para que pueda invocar las Lambdas.
•	cloudwatch.tf → Alarmas básicas para las Lambdas (si fallan, lo verás en CloudWatch).
________________________________________
4. Estructura de carpetas para Lambdas
/lambdas
   /register
      index.js
   /login
      index.js
•	register/index.js
•	exports.handler = async (event) => {
•	  console.log("Register event:", event);
•	  return {
•	    statusCode: 200,
•	    body: JSON.stringify({ message: "OK - Register Lambda" }),
•	  };
•	};
•	login/index.js
•	exports.handler = async (event) => {
•	  console.log("Login event:", event);
•	  return {
•	    statusCode: 200,
•	    body: JSON.stringify({ message: "OK - Login Lambda" }),
•	  };
•	};
________________________________________
5. Prueba con Thunder Client / Postman
•	Método: POST
•	URL:
o	Register: https://n2p5wklk91.execute-api.us-east-1.amazonaws.com/register
o	Login: https://n2p5wklk91.execute-api.us-east-1.amazonaws.com/login
•	Header obligatorio:
•	Content-Type: application/json
•	Body de prueba:
•	{
•	  "username": "maria",
•	  "password": "123456"
•	}
•	✅ Respuesta confirmada:
•	{ "message": "OK - Register Lambda" }
________________________________________
6. Estado final
•	Todo lo definido en Terraform se aplicó sin errores.
•	El terraform apply confirmó:
•	Apply complete! Resources: 19 added, 0 changed, 0 destroyed.
•	Outputs generados muestran los endpoints, buckets, colas, tablas y secretos.
•	Los endpoints /register y /login responden correctamente cuando se prueban con Thunder Client.
________________________________________

