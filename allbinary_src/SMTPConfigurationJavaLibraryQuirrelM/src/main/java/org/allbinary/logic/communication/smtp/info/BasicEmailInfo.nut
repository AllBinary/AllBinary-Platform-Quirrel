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

::BasicEmailInfo <- class(::JObject) {
    static jclassname = "BasicEmailInfo";
    static jpackage = "org.allbinary.logic.communication.smtp.info";
    static jinterfaces = " ";
    logUtil = null;
    subject = null;
    textBody = null;
    emailServerConfigurationInterface = null;

    function initFields_BasicEmailInfo() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        this.emailServerConfigurationInterface = null;
    }
    

    function jinit_BasicEmailInfo_2(subject, textBody) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicEmailInfo();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.subject = subject;
        this.textBody = textBody;
        return this;
    }
    

    function getSubject_0() {
        return this.subject;
    }
    

    function getTextBody_0() {
        return this.textBody;
    }
    

    function getEmailServerConfigurationInterface_0() {
        return this.emailServerConfigurationInterface;
    }
    

    function setEmailServerConfigurationInterface_1(emailServerConfigurationInterface) {
        this.emailServerConfigurationInterface = emailServerConfigurationInterface;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(this.getEmailServerConfigurationInterface_0(), "toString_0"));
        stringBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
        stringBuffer.append_1("Subject: \n");
        stringBuffer.append_1(this.getSubject_0());
        stringBuffer.append_1("\nText Body: \n");
        stringBuffer.append_1(this.getTextBody_0());
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function init_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


