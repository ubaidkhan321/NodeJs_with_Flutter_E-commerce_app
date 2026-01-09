import express from "express";
import cors from "cors";
import cookieParser from "cookie-parser";
import { errorMiddleware } from "./middlewares/error.middleware.js";

 const app = express();
//  app.use(cors({
//     origin : process.env.CORS_ORIGIN,
//  }));

app.use(cors({
  origin: "*",
  methods: ["GET", "POST", "PUT", "DELETE"],
  allowedHeaders: ["Content-Type", "Authorization", "secretkey"],
  credentials: true
}));


app.use(express.json({limit : "16kb"}));
app.use(express.urlencoded({extended : true , limit : "40kb"}));
app.use(express.static("public"));
app.use(cookieParser())





//import routes
import route  from "./routes/routes.js";
app.use("/api/v1/devinflux",route);
app.use(errorMiddleware);
export {app}