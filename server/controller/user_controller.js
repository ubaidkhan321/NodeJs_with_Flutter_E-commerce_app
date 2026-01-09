import {asynhandler} from "../utils/ascynhandler.js";
import {ApiError} from "../utils/api.error.js";
import {user} from "../model/user.model.js";
import {ApiResponse} from "../utils/api.response.js";
import jsonwebtoken from "jsonwebtoken";
import {products} from "../model/products.model.js";

const generateTokens = async (userId) => {
  const existingUser = await user.findById(userId);
  if (!existingUser) throw new Error("User not found");

  
  const accessToken = existingUser.generateAccessToken();
  const refreshToken = existingUser.generateRefreshToken();

  
  existingUser.refreshToken = refreshToken;
  await existingUser.save({ validateBeforeSave: false });

  return { accessToken, refreshToken };
};

const refreshAccessToken = asynhandler(async (req, res) => {
  const incomingToken = req.cookies.refreshToken || req.body.refreshToken;

  if (!incomingToken) {
    return res.status(401).json(
      new ApiResponse(401, {}, "Unauthorized request")
    );
  }

  let decoded;
  try {
    decoded = jsonwebtoken.verify(
      incomingToken,
      process.env.REFRESH_TOKEN_SECRET
    );
  } catch (error) {
    return res.status(401).json(
      new ApiResponse(401, {}, "Invalid Refresh Token")
    );
  }

  const existingUser = await user.findById(decoded._id);
  if (!existingUser) {
    return res.status(401).json(
      new ApiResponse(401, {}, "Invalid Refresh Token request")
    );
  }

  
  if (incomingToken !== existingUser.refreshToken) {
    return res.status(401).json(
      new ApiResponse(401, {}, "Refresh Token is Expired")
    );
  }

  
  const newAccessToken = existingUser.generateAccessToken();

  return res
    .status(200)
    .cookie("accessToken", newAccessToken, {
      httpOnly: true,
      secure: false,
      sameSite: "lax",
    })
    .json(
      new ApiResponse(
        200,
        { accessToken: newAccessToken },
        "Access Token Refreshed"
      )
    );
});

const register = asynhandler(async(req,res)=> {
    //GET USER DETAIL FROM FRONTEND
    //VALIDATON - NOT EMPTY
    //CHECK USER IF ALREADY EXIT :USERNAME,EMAIL
    // CREATE USER OBJECT - CREATE ENTRY IN DB
    //REMOVE PASSWORD AND REFRESH  TOKEN  FIELD FROM user Api RESPONSE
    //CHECK FOR USE CREATION
    //RETURN RES
      const apiKey = req.headers['secretkey'];

   if (!apiKey || apiKey !== process.env.API_SECRET_KEY) {
    throw new ApiError(200, "Unauthorized: Invalid or missing API key")
  }
    const {email,password,name} = req.body;
    console.log("email", email);
    if([email,password,name].some(field =>!field?.trim() )){
       throw new ApiError(200, "All fields are required")
    }
   
  if(await user.findOne({email})){
    throw new ApiError(200, "Email already exists")
  }
    const newUser = await user.create({
    email,
    password,
    name
  });
  const createduser = await user.findById(newUser._id).select("-password -refreshToken");
    if (!createduser) {
    throw new ApiError(200, "FAILED REGISTER USER")
  }
  return res.
  status(200).
  json(
    new ApiResponse(200,[createduser],"User Registered Successfully")
  )
});
const login = asynhandler(async (req, res) => {
  const { email, password } = req.body;

  const currentuser = await user.findOne({ email });
  if (!currentuser) throw new ApiError(200, "User Doesn't Exits");

  const checkPassword = await currentuser.ispasswordCorrect(password);
  if (!checkPassword) throw new ApiError(200, "password is Wrong");

  
  const { accessToken, refreshToken } = await generateTokens(currentuser._id);

  const loggedUser = await user.findById(currentuser._id).select("-password");

  const option = {
    httpOnly: true,
    secure: false,
    sameSite: "lax",
  };

  return res
    .status(200)
    .cookie("accessToken", accessToken, option)
    .cookie("refreshToken", refreshToken, option)
    .json(
      new ApiResponse(
        200,
        {
          user: {
            ...loggedUser.toObject(),
            accessToken,
            refreshToken,
          },
        },
        "User Logged In Successfully"
      )
    );
});

 const productCategory = asynhandler(async (req, res) => {
  try {
    
    const categories = await products.distinct("category");

    let result = [];

    
    for (let cat of categories) {
      const firstProduct = await products.findOne({ category: cat }).sort({ _id: 1 });

      if (firstProduct) {
        result.push({
          category: cat,
          product: firstProduct
        });
      }
    }

    return res.status(200).json(
      new ApiResponse(200, result, "Category Fetch Successfully")
    );

  } catch (error) {
    return res.status(500).json({ success: false, message: error.message });
  }
});


// for Admin
const addproduct = asynhandler(async(req,res)=>{
  const apiKey = req.headers['secretkey'];
  if (!apiKey || apiKey !== process.env.API_SECRET_KEY) {
    return res.status(401).json({
      success: false,
      message: "Unauthorized:  API key is Missing"
    });
  }
  const  {name,email,discription,images,quantity,price,category} = req.body;
  if(!name || !email  || !discription || !images || !quantity || !price || !category){
    throw new ApiError(400, "All fields are required")
  }
  const currentuser =  await user.findOne({
        email
     })
     if(!currentuser){
       throw new ApiError(200, "User Doesn't Exits")
     }
  const product  = new products({
    name,
    email,
    discription,
    images,
    quantity,
    price,
    category
  });
  const saveProduct = await product.save();
  return res.status(200).json(
    new ApiResponse(200,  [saveProduct],"Product added successfull")
  )
});
//for admin
 const getallProduct = asynhandler(async(req,res)=>{
    const apiKey = req.headers['secretkey'];
  if (!apiKey || apiKey !== process.env.API_SECRET_KEY) {
    return res.status(401).json({
      success: false,
      message: "Unauthorized:  API key is Missing"
    });
  }
  const product = await products.find({});
  if(!product){
    throw new ApiError(200, "products Doesn't Exits")
  }
  return res.status(200).json(
    new ApiResponse(200,  product,"Get Product Successfull")
  )

 });



// for Admin
 const DeleteProduct = asynhandler(async(req,res)=>{
  try {
    const  {id} = req.body;
    let deletedProduct  = await products.findByIdAndDelete(id);
     if (!deletedProduct) {
      return res.status(404).json({
        success: false,
        message: "Product not found"
      });
    }
    res.status(200).json( new ApiResponse(200,deletedProduct, "Product Delete successfull") )
  } catch (e) {
    res.status(500).json({error: e.message});
  }
 });

export{login,refreshAccessToken,register,addproduct,getallProduct,DeleteProduct,productCategory}
