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
// package org.allbinary.logic.visual.dhtml.style.css.property.color.background

::BackgroundColorData <- class(::JObject) {
    static jclassname = "BackgroundColorData";
    static jpackage = "org.allbinary.logic.visual.dhtml.style.css.property.color.background";
    static jinterfaces = " ";
    static jclinitstate = [0, "BackgroundColorData"];
    VALUE = null;

    function initFields_BackgroundColorData() {
        this.VALUE = "background-color";
    }
    function staticGet_instance() {
        if (::BackgroundColorData.jclinitstate[0] != 3) {
            ::jclinit(::BackgroundColorData);
            if (!("BackgroundColorData.instance" in ::jstatic)) {
                ::jstatic["BackgroundColorData.instance"] <- null;
                ::jstatic["BackgroundColorData.instance"] <- ::BackgroundColorData().jinit_BackgroundColorData_0();
            }
        }
        return ::jstatic["BackgroundColorData.instance"];
    }
    function staticSet_instance(value) {
        if (::BackgroundColorData.jclinitstate[0] != 3) ::jclinit(::BackgroundColorData);
        ::jstatic["BackgroundColorData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BackgroundColorData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BackgroundColorData.staticGet_instance();
    }
    

    function jinit_BackgroundColorData_0() {
        if (::BackgroundColorData.jclinitstate[0] != 3) ::jclinit(::BackgroundColorData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BackgroundColorData();
        return this;
    }
}


