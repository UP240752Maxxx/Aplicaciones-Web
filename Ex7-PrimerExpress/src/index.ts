//Cargar la libreria express
//const express = require('express')
import express from "express"

//Inicializa libreria express
const app = express();

const port = 3000;

app.get("/", (req, res) => { res.send ("=>.<=")});

app.listen(port, () => { console.log(`Listening on port: ${port}`);
});


