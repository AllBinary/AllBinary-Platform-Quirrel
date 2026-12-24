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
// package org.allbinary.logic.io.path

::AbPathData <- class(::JObject) {
    static jclassname = "AbPathData";
    static jpackage = "org.allbinary.logic.io.path";
    static jinterfaces = " ";
    static jclinitstate = [0, "AbPathData"];
    EXTENSION_SEP = null;
    SEPARATORCHAR = 0;
    SEPARATOR = null;

    function initFields_AbPathData() {
        this.EXTENSION_SEP = ::CommonSeps.getInstance_0().PERIOD;
        this.SEPARATORCHAR = '/';
        this.SEPARATOR = ::CommonSeps.getInstance_0().FORWARD_SLASH;
    }
    function staticGet_instance() {
        if (::AbPathData.jclinitstate[0] != 3) {
            ::jclinit(::AbPathData);
            if (!("AbPathData.instance" in ::jstatic)) {
                ::jstatic["AbPathData.instance"] <- null;
                ::jstatic["AbPathData.instance"] <- ::AbPathData().jinit_AbPathData_0();
            }
        }
        return ::jstatic["AbPathData.instance"];
    }
    function staticSet_instance(value) {
        if (::AbPathData.jclinitstate[0] != 3) ::jclinit(::AbPathData);
        ::jstatic["AbPathData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbPathData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AbPathData.staticGet_instance();
    }
    

    function jinit_AbPathData_0() {
        if (::AbPathData.jclinitstate[0] != 3) ::jclinit(::AbPathData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbPathData();
        return this;
    }
}


