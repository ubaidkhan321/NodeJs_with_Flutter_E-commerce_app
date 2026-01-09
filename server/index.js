import mongoose from "mongoose";
import { DB_Name } from "./constant.js";
import dotenv from "dotenv";
import {app} from "./app.js";

dotenv.config({ path: '../.env' }); 
const PORT = process.env.PORT || 8000;
(async()=>{
    try {
          mongoose.connect(`${process.env.MONGOOSE_URL}/${DB_Name}`),
          console.log(" MongoDB Connected");
        app.on('error', function(error){
            console.log("Error", error);
            throw error;
        }),
       app.listen(PORT, "0.0.0.0", ()=> {
            console.log(`Server is Runnung on port ${process.env.PORT}`)

        })

        
        
    } catch (error) {
          console.error("Error",error)
        throw error
    }
})()