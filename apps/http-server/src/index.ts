import express from 'express'
import prismaClient from '@selfaura/db/db'
import { str } from '@middlewares/he'
const app = express()

prismaClient.$connect().then(() => console.log(`DB Connected`)).catch((err) => console.log(`Db Err ${err}`))

app.get("/", (req, res) => {
    console.log(str);
    
    res.status(200).send("OK")
})

app.listen(3001, () => {
    console.log("App is running")
})