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
// package org.allbinary.logic.visual.dhtml.style

::StyleData <- class(::JObject) {
    static jclassname = "StyleData";
    static jpackage = "org.allbinary.logic.visual.dhtml.style";
    static jinterfaces = " ";
    static jclinitstate = [0, "StyleData"];
    NAME = null;
    NAMEMAXLEN = 0;

    function initFields_StyleData() {
        this.NAME = "STYLE_NAME";
        this.NAMEMAXLEN = 255;
    }
    function staticGet_instance() {
        if (::StyleData.jclinitstate[0] != 3) {
            ::jclinit(::StyleData);
            if (!("StyleData.instance" in ::jstatic)) {
                ::jstatic["StyleData.instance"] <- null;
                ::jstatic["StyleData.instance"] <- ::StyleData().jinit_StyleData_0();
            }
        }
        return ::jstatic["StyleData.instance"];
    }
    function staticSet_instance(value) {
        if (::StyleData.jclinitstate[0] != 3) ::jclinit(::StyleData);
        ::jstatic["StyleData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StyleData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StyleData.staticGet_instance();
    }
    

    function jinit_StyleData_0() {
        if (::StyleData.jclinitstate[0] != 3) ::jclinit(::StyleData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StyleData();
        return this;
    }
}


