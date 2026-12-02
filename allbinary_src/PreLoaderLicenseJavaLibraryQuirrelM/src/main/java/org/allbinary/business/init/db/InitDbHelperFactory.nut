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
// package org.allbinary.business.init.db

::InitDbHelperFactory <- class(::JObject) {
    static jclassname = "InitDbHelperFactory";
    static jpackage = "org.allbinary.business.init.db";
    static jinterfaces = " ";

    function initFields_InitDbHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("InitDbHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["InitDbHelperFactory.CLASSNAME"] <- null;
            ::jstatic["InitDbHelperFactory.CLASSNAME"] <- "org.allbinary.business.installer.InitDbCrypted";
        }
        return ::jstatic["InitDbHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["InitDbHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    

    function jinit_InitDbHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InitDbHelperFactory();
        return this;
    }
    

    function getInstance_2(abeClientInformation, databaseConnectionInfoInterface) {
        local params = ::jnewarray(1, null);
        local classes = ::jnewarray(1, null);
        classes[0] = "DatabaseConnectionInfoInterface";
        params[0] = databaseConnectionInfoInterface;
        local anyType = ::AbeFactory.getInstance_0().getInstance_4(abeClientInformation, ::InitDbHelperFactory.staticGet_CLASSNAME(), classes, params);
        return anyType;
    }
    

    function getInstance_1(abeClientInformation) {
        local anyType = ::AbeFactory.getInstance_0().getInstance_4(abeClientInformation, ::InitDbHelperFactory.staticGet_CLASSNAME(), null, null);
        return anyType;
    }
}


