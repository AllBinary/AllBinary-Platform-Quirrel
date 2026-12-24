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
// package org.allbinary.logic.math

::MathData <- class(::JObject) {
    static jclassname = "MathData";
    static jpackage = "org.allbinary.logic.math";
    static jinterfaces = " ";
    static jclinitstate = [0, "MathData"];
    EQUALS = null;
    PLUS = null;
    GREATER_THAN = null;
    MINUS = null;
    DIVIDE = null;
    MULTIPLY = null;

    function initFields_MathData() {
        ;
        this.PLUS = "+";
        this.GREATER_THAN = ">";
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (::MathData.jclinitstate[0] != 3) {
            ::jclinit(::MathData);
            if (!("MathData.instance" in ::jstatic)) {
                ::jstatic["MathData.instance"] <- null;
                ::jstatic["MathData.instance"] <- ::MathData().jinit_MathData_0();
            }
        }
        return ::jstatic["MathData.instance"];
    }
    function staticSet_instance(value) {
        if (::MathData.jclinitstate[0] != 3) ::jclinit(::MathData);
        ::jstatic["MathData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MathData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::MathData.staticGet_instance();
    }
    

    function jinit_MathData_0() {
        if (::MathData.jclinitstate[0] != 3) ::jclinit(::MathData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MathData();
        local commonSeps = ::CommonSeps.getInstance_0();
        this.EQUALS = commonSeps.EQUALS;
        this.MINUS = commonSeps.DASH;
        this.DIVIDE = commonSeps.FORWARD_SLASH;
        this.MULTIPLY = ::CommonPhoneStrings.getInstance_0().STAR;
        return this;
    }
}


