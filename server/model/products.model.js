import mongoose, { Schema } from "mongoose";


const productScheme = new Schema({
    name : {
        type : String,
        required : true,
        lowercase : true,
        trim: true,
        index : true

    },
   email : {
    type : String,
    required : true,
    lowercase : true,
    trim : true,
    validator : {
        validator : (value)=>{
            const re =  /^(([^<>()[\]\.,;:\s@\"]+(\.[^<>()[\]\.,;:\s@\"]+)*)|(\".+\"))@(([^<>()[\]\.,;:\s@\"]+\.)+[^<>()[\]\.,;:\s@\"]{2,})$/i;
                return value.match(re)
        },
        message : 'Enter a valid Email'
    }

    },
    discription : {
        type : String,
        required : true,
        trim : true
    },
    images : [
        {
            type : String,
            required : true,
        }
    ],
    quantity : {
        type : Number,
        required : true

    },
    price : {
        type : Number,
        required : true

    },
    category : {
        type : String,
        required : true,
        
    },

    user : {
     type : Schema.Types.ObjectId,
     ref : "user",
    
    }

    
});
export const products = mongoose.model('addproducts',productScheme)