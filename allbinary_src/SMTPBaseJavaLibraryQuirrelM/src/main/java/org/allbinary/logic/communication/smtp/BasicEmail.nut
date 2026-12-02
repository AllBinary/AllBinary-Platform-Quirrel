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
// package org.allbinary.logic.communication.smtp

::BasicEmail <- class(::JObject) {
    static jclassname = "BasicEmail";
    static jpackage = "org.allbinary.logic.communication.smtp";
    static jinterfaces = " EmailInterface ";
    email = null;

    function initFields_BasicEmail() {
        ;
    }
    

    function jinit_BasicEmail_2(emailInfo, to) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicEmail();
        local basicEmailInfo = emailInfo.getBasicEmailInfo_0();
        this.email = ::AbEmail().jinit_AbEmail_7(basicEmailInfo.getEmailServerConfigurationInterface_0().getSmtpServer_0(), basicEmailInfo.getEmailServerConfigurationInterface_0().getAccountName_0(), to, basicEmailInfo.getSubject_0(), basicEmailInfo.getTextBody_0(), emailInfo.getHtmlAttachment_0(), emailInfo.getContentBase_0());
        return this;
    }
    

    function getEmail_0() {
        return this.email.getEmail_0();
    }
    

    function getMimeMessage_0() {
        return this.email.getMimeMessage_0();
    }
    

    function getDebugInfo_0() {
        return this.email.getDebugInfo_0();
    }
    

    function log_0() {
        return this.email.log_0();
    }
    

    function toHashMap_0() {
        return this.email.toHashMap_0();
    }
    

    function toXmlNode_1(document) {
        return this.email.toXmlNode_1(document);
    }
    

    function toXmlDoc_0() {
        return this.email.toXmlDoc_0();
    }
}


