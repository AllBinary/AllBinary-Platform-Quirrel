/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.logic.system.security.licensing

::ClientInformationFactory <- class(::JObject) {
    static jclassname = "ClientInformationFactory";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";

    function initFields_ClientInformationFactory() {
    }

    function jinit_ClientInformationFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ClientInformationFactory();
        return this;
    }
    

    function getInstance_0() {
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        logUtil.putF_3(commonStrings.NOT_IMPLEMENTED, this, commonStrings.GET_INSTANCE);
        local stringUtil = ::StringUtil.getInstance_0();
        return ::ClientInformation().jinit_ClientInformation_4(stringUtil.NULL_STRING, stringUtil.NULL_STRING, stringUtil.NULL_STRING, stringUtil.NULL_STRING);
    }
}


