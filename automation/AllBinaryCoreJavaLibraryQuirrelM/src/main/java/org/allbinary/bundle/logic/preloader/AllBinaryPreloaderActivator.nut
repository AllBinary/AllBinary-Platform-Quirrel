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
// package org.allbinary.bundle.logic.preloader

::AllBinaryPreloaderActivator <- class(::JObject) {
    static jclassname = "AllBinaryPreloaderActivator";
    static jpackage = "org.allbinary.bundle.logic.preloader";
    static jinterfaces = " BundleActivator ";
    logUtil = null;
    commonStrings = null;

    function initFields_AllBinaryPreloaderActivator() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    function staticGet_context() {
        if (!("AllBinaryPreloaderActivator.context" in ::jstatic)) {
            ::jstatic["AllBinaryPreloaderActivator.context"] <- null;
            ::jstatic["AllBinaryPreloaderActivator.context"] <- null;
        }
        return ::jstatic["AllBinaryPreloaderActivator.context"];
    }
    function staticSet_context(value) {
        ::jstatic["AllBinaryPreloaderActivator.context"] <- value;
        return value;
    };
    function staticGet_CRYPT_REGISTRY_NAME() {
        if (!("AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME" in ::jstatic)) {
            ::jstatic["AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME"] <- null;
            ::jstatic["AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME"] <- "bundle.abcs.logic.system.loader.CryptService";
        }
        return ::jstatic["AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME"];
    }
    function staticSet_CRYPT_REGISTRY_NAME(value) {
        ::jstatic["AllBinaryPreloaderActivator.CRYPT_REGISTRY_NAME"] <- value;
        return value;
    };
    

    function jinit_AllBinaryPreloaderActivator_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AllBinaryPreloaderActivator();
        return this;
    }
    

    function getBundleContext_0() {
        return ::AllBinaryPreloaderActivator.staticGet_context();
    }
    

    function start_1(context) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "start");
            ::AllBinaryPreloaderActivator.staticSet_context(context);
            this.registerAsService_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "start", e);
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function registerAsService_0() {
        local properties = ::StdUtil.getInstance_0().createHashtable_0();
        local serviceRegistration = ::AllBinaryPreloaderActivator.staticGet_context().registerService_3(::AllBinaryPreloaderActivator.staticGet_CRYPT_REGISTRY_NAME(), ::CryptServiceFactory().jinit_CryptServiceFactory_0(), properties);
        local serviceReference = serviceRegistration.getReference_0();
        serviceReference = ::AllBinaryPreloaderActivator.staticGet_context().getServiceReference_1(::AllBinaryPreloaderActivator.staticGet_CRYPT_REGISTRY_NAME());
        if ((serviceReference == null)) {
            throw ::Exception().jinit_Exception_1("No Such Service Reference");
        }
    }
    

    function stop_1(context) {
        this.logUtil.putF_3(this.commonStrings.START, this, "stop");
    }
}


