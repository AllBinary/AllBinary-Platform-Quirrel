/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.graphics.displayable.screen

::DisplayPointScalar <- class(::JObject) {
    static jclassname = "DisplayPointScalar";
    static jpackage = "org.allbinary.graphics.displayable.screen";
    static jinterfaces = " ";
    static jclinitstate = [0, "DisplayPointScalar"];

    function initFields_DisplayPointScalar() {
    }
    function staticGet_instance() {
        if (::DisplayPointScalar.jclinitstate[0] != 3) {
            ::jclinit(::DisplayPointScalar);
            if (!("DisplayPointScalar.instance" in ::jstatic)) {
                ::jstatic["DisplayPointScalar.instance"] <- null;
                ::jstatic["DisplayPointScalar.instance"] <- ::DisplayPointScalar().jinit_DisplayPointScalar_0();
            }
        }
        return ::jstatic["DisplayPointScalar.instance"];
    }
    function staticSet_instance(value) {
        if (::DisplayPointScalar.jclinitstate[0] != 3) ::jclinit(::DisplayPointScalar);
        ::jstatic["DisplayPointScalar.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DisplayPointScalar, ["instance"]);
    }
    

    function getInstance_0() {
        return ::DisplayPointScalar.staticGet_instance();
    }
    

    function jinit_DisplayPointScalar_0() {
        if (::DisplayPointScalar.jclinitstate[0] != 3) ::jclinit(::DisplayPointScalar);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DisplayPointScalar();
        return this;
    }
    

    function processX_1(value) {
        return value;
    }
    

    function processY_1(value) {
        return value;
    }
    

    function process_1(point) {
        return point;
    }
}


