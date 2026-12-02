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

::AbEmail <- class(::JObject) {
    static jclassname = "AbEmail";
    static jpackage = "org.allbinary.logic.communication.smtp";
    static jinterfaces = " EmailInterface ";
    email = null;

    function initFields_AbEmail() {
        this.email = null;
    }
    

    function jinit_AbEmail_7(server, from, to, subject, textBody, htmlAttachment, contentBase) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbEmail();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR)) {
            this.email = ::Email().jinit_Email_8(from, to, subject, server, textBody, htmlAttachment, contentBase, true);
        } else {
            this.email = ::Email().jinit_Email_7(from, to, subject, server, textBody, htmlAttachment, contentBase);
        }
        return this;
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
    

    function getEmail_0() {
        return this.email;
    }
    

    function toXmlDoc_0() {
        return this.email.toXmlDoc_0();
    }
}


