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

::StylesData <- class(::JObject) {
    static jclassname = "StylesData";
    static jpackage = "org.allbinary.logic.visual.dhtml.style";
    static jinterfaces = " ";
    static jclinitstate = [0, "StylesData"];
    NAME = null;

    function initFields_StylesData() {
        this.NAME = "STYLES_NAME";
    }
    function staticGet_instance() {
        if (::StylesData.jclinitstate[0] != 3) {
            ::jclinit(::StylesData);
            if (!("StylesData.instance" in ::jstatic)) {
                ::jstatic["StylesData.instance"] <- null;
                ::jstatic["StylesData.instance"] <- ::StylesData().jinit_StylesData_0();
            }
        }
        return ::jstatic["StylesData.instance"];
    }
    function staticSet_instance(value) {
        if (::StylesData.jclinitstate[0] != 3) ::jclinit(::StylesData);
        ::jstatic["StylesData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StylesData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StylesData.staticGet_instance();
    }
    

    function jinit_StylesData_0() {
        if (::StylesData.jclinitstate[0] != 3) ::jclinit(::StylesData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StylesData();
        return this;
    }
}


