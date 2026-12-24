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
// package org.allbinary.graphics.j2me

::StatusFactory <- class(::JObject) {
    static jclassname = "StatusFactory";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ";
    static jclinitstate = [0, "StatusFactory"];
    logUtil = null;
    SETSTATUS = null;
    STATUS_LABEL = null;

    function initFields_StatusFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.SETSTATUS = "setStatus";
        this.STATUS_LABEL = "Status: ";
    }

    function jinit_StatusFactory_0() {
        if (::StatusFactory.jclinitstate[0] != 3) ::jclinit(::StatusFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StatusFactory();
        return this;
    }
    function staticGet_instance() {
        if (::StatusFactory.jclinitstate[0] != 3) {
            ::jclinit(::StatusFactory);
            if (!("StatusFactory.instance" in ::jstatic)) {
                ::jstatic["StatusFactory.instance"] <- null;
                ::jstatic["StatusFactory.instance"] <- ::StatusFactory().jinit_StatusFactory_0();
            }
        }
        return ::jstatic["StatusFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::StatusFactory.jclinitstate[0] != 3) ::jclinit(::StatusFactory);
        ::jstatic["StatusFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StatusFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StatusFactory.staticGet_instance();
    }
    

    function setStatusNoLog_1(status) {
        ::MyFrame.staticGet_statusJLabel().setText_1(status);
    }
    

    function setStatus_1(status) {
        this.setStatusNoLog_1(status);
        this.logUtil.putF_3((this.STATUS_LABEL + status), this, this.SETSTATUS);
    }
}


