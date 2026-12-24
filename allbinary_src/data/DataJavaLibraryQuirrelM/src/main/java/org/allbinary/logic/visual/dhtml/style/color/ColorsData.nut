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

::ColorsData <- class(::JObject) {
    static jclassname = "ColorsData";
    static jpackage = "org.allbinary.logic.visual.dhtml.style.color";
    static jinterfaces = " ";
    static jclinitstate = [0, "ColorsData"];
    NAME = null;

    function initFields_ColorsData() {
        this.NAME = "COLORS_NAME";
    }
    function staticGet_instance() {
        if (::ColorsData.jclinitstate[0] != 3) {
            ::jclinit(::ColorsData);
            if (!("ColorsData.instance" in ::jstatic)) {
                ::jstatic["ColorsData.instance"] <- null;
                ::jstatic["ColorsData.instance"] <- ::ColorsData().jinit_ColorsData_0();
            }
        }
        return ::jstatic["ColorsData.instance"];
    }
    function staticSet_instance(value) {
        if (::ColorsData.jclinitstate[0] != 3) ::jclinit(::ColorsData);
        ::jstatic["ColorsData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ColorsData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ColorsData.staticGet_instance();
    }
    

    function jinit_ColorsData_0() {
        if (::ColorsData.jclinitstate[0] != 3) ::jclinit(::ColorsData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ColorsData();
        return this;
    }
}


