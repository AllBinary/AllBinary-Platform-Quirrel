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

::CssPropertyValueData <- class(::JObject) {
    static jclassname = "CssPropertyValueData";
    static jpackage = "org.allbinary.logic.visual.dhtml.style.css.property";
    static jinterfaces = " ";
    static jclinitstate = [0, "CssPropertyValueData"];
    NAME = null;

    function initFields_CssPropertyValueData() {
        this.NAME = "CSS_PROPERTY_VALUE";
    }
    function staticGet_instance() {
        if (::CssPropertyValueData.jclinitstate[0] != 3) {
            ::jclinit(::CssPropertyValueData);
            if (!("CssPropertyValueData.instance" in ::jstatic)) {
                ::jstatic["CssPropertyValueData.instance"] <- null;
                ::jstatic["CssPropertyValueData.instance"] <- ::CssPropertyValueData().jinit_CssPropertyValueData_0();
            }
        }
        return ::jstatic["CssPropertyValueData.instance"];
    }
    function staticSet_instance(value) {
        if (::CssPropertyValueData.jclinitstate[0] != 3) ::jclinit(::CssPropertyValueData);
        ::jstatic["CssPropertyValueData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CssPropertyValueData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CssPropertyValueData.staticGet_instance();
    }
    

    function jinit_CssPropertyValueData_0() {
        if (::CssPropertyValueData.jclinitstate[0] != 3) ::jclinit(::CssPropertyValueData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CssPropertyValueData();
        return this;
    }
}


