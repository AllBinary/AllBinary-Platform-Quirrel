/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.control.validate

::Validation <- class(::JObject) {
    static jclassname = "Validation";
    static jpackage = "org.allbinary.logic.control.validate";
    static jinterfaces = " ValidationInterface ";
    commonStrings = null;

    function initFields_Validation() {
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_Validation_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Validation();
        return this;
    }
    

    function isValid_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function toValidationInfoNode_1(document) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function toValidationInfoDoc_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function validationInfo_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


