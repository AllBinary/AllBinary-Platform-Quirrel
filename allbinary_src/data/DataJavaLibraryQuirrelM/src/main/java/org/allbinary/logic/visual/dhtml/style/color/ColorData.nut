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
// package org.allbinary.logic.visual.dhtml.style.color

::ColorData <- class(::JObject) {
    static jclassname = "ColorData";
    static jpackage = "org.allbinary.logic.visual.dhtml.style.color";
    static jinterfaces = " ";
    static jclinitstate = [0, "ColorData"];
    NAME = null;

    function initFields_ColorData() {
        this.NAME = "COLOR_NAME";
    }
    function staticGet_instance() {
        if (::ColorData.jclinitstate[0] != 3) {
            ::jclinit(::ColorData);
            if (!("ColorData.instance" in ::jstatic)) {
                ::jstatic["ColorData.instance"] <- null;
                ::jstatic["ColorData.instance"] <- ::ColorData().jinit_ColorData_0();
            }
        }
        return ::jstatic["ColorData.instance"];
    }
    function staticSet_instance(value) {
        if (::ColorData.jclinitstate[0] != 3) ::jclinit(::ColorData);
        ::jstatic["ColorData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ColorData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ColorData.staticGet_instance();
    }
    

    function jinit_ColorData_0() {
        if (::ColorData.jclinitstate[0] != 3) ::jclinit(::ColorData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ColorData();
        return this;
    }
}


