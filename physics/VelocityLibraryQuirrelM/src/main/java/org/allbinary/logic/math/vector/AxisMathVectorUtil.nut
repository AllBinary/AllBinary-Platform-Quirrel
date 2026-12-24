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

::AxisMathVectorUtil <- class(::JObject) {
    static jclassname = "AxisMathVectorUtil";
    static jpackage = "org.allbinary.logic.math.vector";
    static jinterfaces = " ";
    static jclinitstate = [0, "AxisMathVectorUtil"];
    noDecimalTrigTable = null;

    function initFields_AxisMathVectorUtil() {
        this.noDecimalTrigTable = ::NoDecimalTrigTable.getInstance_0();
    }

    function jinit_AxisMathVectorUtil_0() {
        if (::AxisMathVectorUtil.jclinitstate[0] != 3) ::jclinit(::AxisMathVectorUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AxisMathVectorUtil();
        return this;
    }
    function staticGet_instance() {
        if (::AxisMathVectorUtil.jclinitstate[0] != 3) {
            ::jclinit(::AxisMathVectorUtil);
            if (!("AxisMathVectorUtil.instance" in ::jstatic)) {
                ::jstatic["AxisMathVectorUtil.instance"] <- null;
                ::jstatic["AxisMathVectorUtil.instance"] <- ::AxisMathVectorUtil().jinit_AxisMathVectorUtil_0();
            }
        }
        return ::jstatic["AxisMathVectorUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::AxisMathVectorUtil.jclinitstate[0] != 3) ::jclinit(::AxisMathVectorUtil);
        ::jstatic["AxisMathVectorUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AxisMathVectorUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AxisMathVectorUtil.staticGet_instance();
    }
    

    function calculateX_2(magnitude, angle) {
        return ((magnitude * this.noDecimalTrigTable.cos_1(angle)) / 10);
    }
    

    function calculateY_2(magnitude, angle) {
        return ((magnitude * this.noDecimalTrigTable.sin_1(angle)) / 10);
    }
    

    function calculateZ_2(magnitude, otherAngle) {
        return ((magnitude * this.noDecimalTrigTable.sin_1(otherAngle)) / 10);
    }
}


