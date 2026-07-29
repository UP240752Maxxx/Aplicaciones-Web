//Cargar la libreria express
//const express = require('express')
import express, { Request, Response, Express } from "express"

//Inicializa libreria express
const app = express();

const port: number = process.env.PORT || 3000;

app.get("/", (req: Request, res: Response) => { res.send ("Hola Minecraft")});

app.get("/rev", (req: Request, res: Response) => {
  res.send(xs.map(x => !x, xs) )
});

app.listen(port, () => { console.log(`Running on: ${port}`);
});

const calif: number [] = [ 9.8, 7.2, 10, 7.5 ]

app.get("/calif", (req: Request, res: Response) => {
  res.send(calif)
});

app.get("/calif/:posicion", (req: Request, res: Response) => {
  res.send(calif[req.params["posicion"]]);
}


)
//Types primitivos
/*.number
.string
.boolean
.boolean[]
.null*/
