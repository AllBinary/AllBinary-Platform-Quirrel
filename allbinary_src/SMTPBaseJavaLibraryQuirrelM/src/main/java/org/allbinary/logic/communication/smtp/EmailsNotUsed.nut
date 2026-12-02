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

::EmailsNotUsed <- class(::JObject) {
    static jclassname = "EmailsNotUsed";
    static jpackage = "org.allbinary.logic.communication.smtp";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    commonStrings = null;
    emailInfoVector = null;

    function initFields_EmailsNotUsed() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
    }
    

    function jinit_EmailsNotUsed_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EmailsNotUsed();
        this.emailInfoVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function toXmlNode_1(document) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PAYMENT)) {
                this.logUtil.putF_3(this.commonStrings.START, this, "toXmlNode");
            }
            local node = document.createElement_1(::EmailData.staticGet_NAME());
            local size = this.emailInfoVector.size_0();
            for (local index = 0; (index < size); index++) {
                local email = this.emailInfoVector.get_1(index);
                local emailNode = email.toXmlNode_1(document);
                if ((emailNode != null)) {
                    node.appendChild_1(emailNode);
                }
            }
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().PAYMENT)) {
                this.logUtil.putF_3(this.commonStrings.END, this, "toXmlNode()");
            }
            return node;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "toXmlNode()", e);
            }
            local error_ = "Error Processing Order.  Please contact us if error persists.<p/>";
            return ::BasicErrorNodeUtil.get_2(document, error_);
            } else {
                throw jcaught0;
            }
        }
    }
}


