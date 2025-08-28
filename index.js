const fs = require('fs');
const mysql = require('mysql2');

// Conexión a la base de datos
const connection = mysql.createConnection({
  host: 'localhost',
  user: 'root',
  password: 'tu_contraseña',
  multipleStatements: true // Necesario para ejecutar varios comandos SQL
});

// Leer el archivo SQL exportado
const sql = fs.readFileSync('./database/database.sql', 'utf8');

// Ejecutar el script SQL
connection.query(sql, (err, results) => {
  if (err) throw err;
  console.log('Base de datos importada correctamente');
  connection.end();
});
