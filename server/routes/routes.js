import {Router} from "express";
import { addproduct, DeleteProduct, getallProduct, login, productCategory, refreshAccessToken, register,} from "../controller/user_controller.js";
import { upload } from "../middlewares/multer.js";
import { verifyJWT } from "../middlewares/verify.jwt.js";

const route = Router()
route.route("/login").post(upload.none(),login)
route.route("/register").post(upload.none(),register)
route.route("/refresh-token").post(upload.none(),refreshAccessToken)
route.route("/product-category").post(productCategory),

//admin
route.route("/admin/addproduct").post(upload.none(),verifyJWT,addproduct)
route.route("/admin/getproducts").post(getallProduct)
route.route("/admin/deleteproduct").post(upload.none(), verifyJWT,  DeleteProduct)


export default route;
