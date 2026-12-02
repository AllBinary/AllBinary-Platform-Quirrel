/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.logic.math.vector

::MathVector <- class(::JObject) {
    static jclassname = "MathVector";
    static jpackage = "org.allbinary.logic.math.vector";
    static jinterfaces = " MathVectorInterface ";
    magnitudeBasicDecimal = null;
    direction = 0;
    resultBasicDecimal = null;

    function initFields_MathVector() {
        ;
        ;
        this.resultBasicDecimal = null;
    }
    

    function jinit_MathVector_2(magnitudeBasicDecimal, direction) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MathVector();
        this.magnitudeBasicDecimal = magnitudeBasicDecimal;
        this.direction = direction;
        return this;
    }
    

    function getMagnitude_0() {
        return this.magnitudeBasicDecimal;
    }
    

    function getDirection_0() {
        return this.direction;
    }
    

    function getResult_0() {
        return this.resultBasicDecimal;
    }
}


