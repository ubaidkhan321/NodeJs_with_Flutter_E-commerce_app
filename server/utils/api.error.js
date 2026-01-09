class ApiError extends Error {
    constructor(
        statusCode,
        message = "something went wrong",
        errors = [],
        stack = ""
    ){
        //we can also add field here if not exits in constructor
        super(message)
        this.message = message,
        this.statusCode = statusCode,
        this.success = false,
        this.errors = errors,
        this.data = null

        if(stack){
            this.stack = this.stack 
        }else{
            Error.captureStackTrace(this ,this.constructor)
        }
    }
}
export {ApiError};