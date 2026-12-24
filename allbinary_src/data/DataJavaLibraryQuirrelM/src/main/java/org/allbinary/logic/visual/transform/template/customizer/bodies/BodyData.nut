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
// package org.allbinary.logic.visual.transform.template.customizer.bodies

::BodyData <- class(::JObject) {
    static jclassname = "BodyData";
    static jpackage = "org.allbinary.logic.visual.transform.template.customizer.bodies";
    static jinterfaces = " ";
    static jclinitstate = [0, "BodyData"];
    NAME = null;
    VIEWNAMEKEY = null;
    MIN = 0;

    function initFields_BodyData() {
        this.NAME = "BODY_NAME";
        this.VIEWNAMEKEY = "Body";
        this.MIN = 0;
    }
    function staticGet_instance() {
        if (::BodyData.jclinitstate[0] != 3) {
            ::jclinit(::BodyData);
            if (!("BodyData.instance" in ::jstatic)) {
                ::jstatic["BodyData.instance"] <- null;
                ::jstatic["BodyData.instance"] <- ::BodyData().jinit_BodyData_0();
            }
        }
        return ::jstatic["BodyData.instance"];
    }
    function staticSet_instance(value) {
        if (::BodyData.jclinitstate[0] != 3) ::jclinit(::BodyData);
        ::jstatic["BodyData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BodyData, ["instance"]);
    }
    

    function jinit_BodyData_0() {
        if (::BodyData.jclinitstate[0] != 3) ::jclinit(::BodyData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BodyData();
        return this;
    }
    

    function getInstance_0() {
        return ::BodyData.staticGet_instance();
    }
}


