import { asynhandler } from "../utils/ascynhandler.js";
import {user} from "../model/user.model.js"
import JsonWebToken from "jsonwebtoken";
import { ApiError } from "../utils/api.error.js";


export const verifyJWT = asynhandler(async(req, res, next)=>{
  try {
    /*get token form user in header from cookies or header 
      then verify token
      Find user from database then verfiy user JWT _id
      Add Object in User
      then use Next method for another  function 

    */
      const token =
    req.cookies?.accessToken ||
    req.header("Authorization")?.replace("Bearer ", "");
    
        if (!token) {
        throw new ApiError(401, "Unauthorized request");
      }
       const decodedToken = JsonWebToken.verify(
        token,
        process.env.ACCESS_TOKEN_SECRET
      );
          const foundUser = await user
        .findById(decodedToken?._id)
        .select("-password -refreshToken");
        
        if (!foundUser) {
        throw new ApiError(401, "Invalid Access Token");
      }
      req.user = foundUser;
      next();
  }  catch (error) {
    throw new ApiError(401, error?.message || "Invalid Access Token");
  }
})