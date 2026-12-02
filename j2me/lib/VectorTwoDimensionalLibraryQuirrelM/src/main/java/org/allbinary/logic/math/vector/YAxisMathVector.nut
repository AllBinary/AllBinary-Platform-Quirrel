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

::YAxisMathVector <- class(::MathVector) {
    static jclassname = "YAxisMathVector";
    static jpackage = "org.allbinary.logic.math.vector";
    static jinterfaces = " ";

    function initFields_YAxisMathVector() {
    }
    

    function jinit_YAxisMathVector_2(magnitudeBasicDecimal, direction) {
        ::MathVector.jinit_MathVector_2.call(this, magnitudeBasicDecimal, direction);
        this.initFields_YAxisMathVector();
        this.calculate_0();
        return this;
    }
    

    function getResult_0() {
        return this.resultBasicDecimal;
    }
    

    function calculate_0() {
        local result = ::YAxisMathVectorUtil.calculate_2(this.getMagnitude_0().getUnscaled_0(), this.getDirection_0());
        this.resultBasicDecimal = ::BasicDecimal().jinit_BasicDecimal_1(result);
    }
}


