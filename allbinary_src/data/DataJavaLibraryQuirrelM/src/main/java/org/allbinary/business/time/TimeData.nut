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
// package org.allbinary.business.time

::TimeData <- class(::JObject) {
    static jclassname = "TimeData";
    static jpackage = "org.allbinary.business.time";
    static jinterfaces = " ";
    static jclinitstate = [0, "TimeData"];
    NAME = null;
    START = null;
    END = null;

    function initFields_TimeData() {
        this.NAME = "TIME_NAME";
        this.START = "TIME_START";
        this.END = "TIME_END";
    }
    function staticGet_instance() {
        if (::TimeData.jclinitstate[0] != 3) {
            ::jclinit(::TimeData);
            if (!("TimeData.instance" in ::jstatic)) {
                ::jstatic["TimeData.instance"] <- null;
                ::jstatic["TimeData.instance"] <- ::TimeData().jinit_TimeData_0();
            }
        }
        return ::jstatic["TimeData.instance"];
    }
    function staticSet_instance(value) {
        if (::TimeData.jclinitstate[0] != 3) ::jclinit(::TimeData);
        ::jstatic["TimeData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TimeData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TimeData.staticGet_instance();
    }
    

    function jinit_TimeData_0() {
        if (::TimeData.jclinitstate[0] != 3) ::jclinit(::TimeData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TimeData();
        return this;
    }
}


