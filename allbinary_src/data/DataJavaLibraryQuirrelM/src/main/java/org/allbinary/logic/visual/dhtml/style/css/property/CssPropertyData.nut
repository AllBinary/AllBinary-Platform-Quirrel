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
// package org.allbinary.logic.visual.dhtml.style.css.property

::CssPropertyData <- class(::JObject) {
    static jclassname = "CssPropertyData";
    static jpackage = "org.allbinary.logic.visual.dhtml.style.css.property";
    static jinterfaces = " ";
    NAME = null;
    VALUES = null;

    function initFields_CssPropertyData() {
        this.NAME = "CSS_PROPERTY_NAME";
        this.VALUES = "CSS_PROPERTY_VALUES";
    }
    function staticGet_instance() {
        if (!("CssPropertyData.instance" in ::jstatic)) {
            ::jstatic["CssPropertyData.instance"] <- null;
            ::jstatic["CssPropertyData.instance"] <- ::CssPropertyData().jinit_CssPropertyData_0();
        }
        return ::jstatic["CssPropertyData.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["CssPropertyData.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::CssPropertyData.staticGet_instance();
    }
    

    function jinit_CssPropertyData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CssPropertyData();
        return this;
    }
}


