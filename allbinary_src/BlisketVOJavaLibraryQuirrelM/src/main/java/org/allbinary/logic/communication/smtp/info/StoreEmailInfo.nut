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
// package org.allbinary.logic.communication.smtp.info

::StoreEmailInfo <- class(::BasicEmailInfo) {
    static jclassname = "StoreEmailInfo";
    static jpackage = "org.allbinary.logic.communication.smtp.info";
    static jinterfaces = " ";
    logUtil = null;
    storeFrontInterface = null;

    function initFields_StoreEmailInfo() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_StoreEmailInfo_3(storeFrontInterface, subject, textBody) {
        ::BasicEmailInfo.jinit_BasicEmailInfo_2.call(this, subject, textBody);
        this.initFields_StoreEmailInfo();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.storeFrontInterface = storeFrontInterface;
        this.init_0();
        return this;
    }
    

    function init_0() {
        local contextConfigurationInterface = this.storeFrontInterface.getContextConfigurationInterface_0();
        local emailServerConfigurationInterface = contextConfigurationInterface.getEmailServerConfigurationInterface_0();
        this.setEmailServerConfigurationInterface_1(emailServerConfigurationInterface);
    }
}


