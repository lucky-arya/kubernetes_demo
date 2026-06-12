import express from 'express';
import { rmSync } from 'node:fs';

const app = express();

const PORT = process.env.PORT || 3000;

app.get('/',(req,res)=>{
    res.json({
        message : "Hello From a container",
        service: 'hello-node',
        pod: process.env.POD_NAME || 'unknown',
        time : new Date().toISOString(),
        

    });
});

app.get('/readyz',(req,res)=>{
    res.status(200).send('ready');
});
app.get('/healthz',(req,res)=>{
    res.status(200).send('ok');
});

app.listen(PORT ,()=>{
    console.log(`Example App is running on port ${PORT}`);
});


