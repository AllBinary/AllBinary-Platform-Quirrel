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
// package org.allbinary.bundle.logic.system.loader

::CryptServiceFactory <- class(::JObject) {
    static jclassname = "CryptServiceFactory";
    static jpackage = "org.allbinary.bundle.logic.system.loader";
    static jinterfaces = " ServiceFactory ";
    logUtil = null;
    commonStrings = null;
    cryptService = null;

    function initFields_CryptServiceFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.cryptService = ::CryptService().jinit_CryptService_0();
    }
    

    function jinit_CryptServiceFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CryptServiceFactory();
        return this;
    }
    

    function getService_2(bundle, registration) {
        this.logUtil.putF_3(this.commonStrings.START, this, "getService");
        return this.cryptService;
    }
    

    function ungetService_3(bundle, registration, service) {
    }
}


