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
// package org.allbinary.business.context.configuration

::ContextConfiguration <- class(::JObject) {
    static jclassname = "ContextConfiguration";
    static jpackage = "org.allbinary.business.context.configuration";
    static jinterfaces = " ContextConfigurationInterface ";
    logUtil = null;
    commonStrings = null;
    emailServerConfigurationInterface = null;

    function initFields_ContextConfiguration() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.emailServerConfigurationInterface = null;
    }
    

    function jinit_ContextConfiguration_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ContextConfiguration();
        this.logUtil.putF_3(this.commonStrings.START, this, "ContextConfiguration");
        this.setEmailServerConfigurationInterface_1(::EmailServerConfiguration().jinit_EmailServerConfiguration_0());
        return this;
    }
    

    function jinit_ContextConfiguration_1(hashMap) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ContextConfiguration();
        this.logUtil.putF_3(this.commonStrings.START, this, "ContextConfiguration(HashMap)");
        this.setEmailServerConfigurationInterface_1(::EmailServerConfiguration().jinit_EmailServerConfiguration_1(hashMap));
        return this;
    }
    

    function getEmailServerConfigurationInterface_0() {
        return this.emailServerConfigurationInterface;
    }
    

    function setEmailServerConfigurationInterface_1(emailServerConfigurationInterface) {
        this.emailServerConfigurationInterface = emailServerConfigurationInterface;
    }
}


