import express, { Request, Response, Express } from "express"
import mysql, { PoolOptions, Connection, RowDataPacket, FieldPacket } from "mysql2/promise"

const access : PoolOptions = {
  host: process.env["DB_HOST"] || "",
  port: Number(process.env["DB_PORT"]) || 0,
  user: process.env["DB_USER"] || "",
  password: process.env["DB_PASSWORD"] || "",
  database: process.env["DB_DATABASE"] || ""
}; 

interface Calificacion  extends RowDataPacket {
  id: number,
  name: string,
  grade: number
}

const conn : Connection = mysql.createPool(access);

const app : Express = express ();

const port : number = Number(process.env["MYPORT"]) || 3000;

app.get("/", async (req: Request, res: Response) => {
  try {
    const resultDB = await conn.query("SELECT 1 + 1 AS 'test'");
    res.send(resultDB);
  }
  catch(error){
    console.log(error);
    res.send("error DB");
  }
}); 

app.get("/info", async(req: Request, res : Response) => {
  try {
    const resultDB : [ Calificacion[], FieldPacket[] ] = await conn.query("SELECT * from 'califs'"); 
    res.send(resultDB[0])
  }catch(error){
    console.log(error)
    res.send("Error interno :( ")
  }                            
});

app.get("/info/:id", async(req: Request, res : Response) => {
  try {
    const resultDB : [ Calificacion[], FieldPacket[] ] 
      = await conn.query('SELECT * from califs WHERE id = ?',
        [req.params["id"]]); 
    res.send(resultDB[0])
  }catch(error){
    console.log(error)
    res.send("ERROOOR ")
  }                            
});

app.listen(port, () => {
  console.log("Servidor escuchando en puerto: ${'port'}");
})

