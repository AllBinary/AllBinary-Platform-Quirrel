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

::InputTypeData <- class(::JObject) {
    static jclassname = "InputTypeData";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";
    NAME = null;

    function initFields_InputTypeData() {
        this.NAME = "INPUT_TYPE_NAME";
    }
    function staticGet_instance() {
        if (!("InputTypeData.instance" in ::jstatic)) {
            ::jstatic["InputTypeData.instance"] <- null;
            ::jstatic["InputTypeData.instance"] <- ::InputTypeData().jinit_InputTypeData_0();
        }
        return ::jstatic["InputTypeData.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["InputTypeData.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::InputTypeData.staticGet_instance();
    }
    

    function jinit_InputTypeData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputTypeData();
        return this;
    }
}


