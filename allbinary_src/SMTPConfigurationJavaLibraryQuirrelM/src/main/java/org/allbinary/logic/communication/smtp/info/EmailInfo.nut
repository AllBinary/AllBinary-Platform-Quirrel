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

::EmailInfo <- class(::JObject) {
    static jclassname = "EmailInfo";
    static jpackage = "org.allbinary.logic.communication.smtp.info";
    static jinterfaces = " ";
    logUtil = null;
    basicEmailInfo = null;
    htmlAttachment = null;
    contentBase = null;

    function initFields_EmailInfo() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicEmailInfo = null;
        this.htmlAttachment = null;
        this.contentBase = null;
    }
    

    function jinit_EmailInfo_1(basicEmailInfo) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EmailInfo();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.init_3(basicEmailInfo, null, null);
        return this;
    }
    

    function jinit_EmailInfo_3(basicEmailInfo, htmlAttachment, contentBase) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EmailInfo();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGING)) {
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.init_3(basicEmailInfo, null, null);
        return this;
    }
    

    function init_3(basicEmailInfo, htmlAttachment, contentBase) {
        this.basicEmailInfo = basicEmailInfo;
        this.htmlAttachment = htmlAttachment;
        this.contentBase = contentBase;
    }
    

    function getBasicEmailInfo_0() {
        return this.basicEmailInfo;
    }
    

    function getHtmlAttachment_0() {
        return this.htmlAttachment;
    }
    

    function getContentBase_0() {
        return this.contentBase;
    }
    

    function toString_0() {
        return ("Email Info: \n " + ::jcall(this.getBasicEmailInfo_0(), "toString_0"));
    }
}


