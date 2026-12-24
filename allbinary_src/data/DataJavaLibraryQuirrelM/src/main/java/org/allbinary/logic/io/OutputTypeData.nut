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
// package org.allbinary.logic.io

::OutputTypeData <- class(::JObject) {
    static jclassname = "OutputTypeData";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    static jclinitstate = [0, "OutputTypeData"];
    NAME = null;

    function initFields_OutputTypeData() {
        this.NAME = "OUTPUT_TYPE_NAME";
    }
    function staticGet_instance() {
        if (::OutputTypeData.jclinitstate[0] != 3) {
            ::jclinit(::OutputTypeData);
            if (!("OutputTypeData.instance" in ::jstatic)) {
                ::jstatic["OutputTypeData.instance"] <- null;
                ::jstatic["OutputTypeData.instance"] <- ::OutputTypeData().jinit_OutputTypeData_0();
            }
        }
        return ::jstatic["OutputTypeData.instance"];
    }
    function staticSet_instance(value) {
        if (::OutputTypeData.jclinitstate[0] != 3) ::jclinit(::OutputTypeData);
        ::jstatic["OutputTypeData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OutputTypeData, ["instance"]);
    }
    

    function jinit_OutputTypeData_0() {
        if (::OutputTypeData.jclinitstate[0] != 3) ::jclinit(::OutputTypeData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OutputTypeData();
        return this;
    }
    

    function getInstance_0() {
        return ::OutputTypeData.staticGet_instance();
    }
}


