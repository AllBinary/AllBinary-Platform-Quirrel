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

::Email <- class(::JObject) {
    static jclassname = "Email";
    static jpackage = "org.allbinary.logic.communication.smtp";
    static jinterfaces = " EmailInterface ";
    logUtil = null;
    commonStrings = null;
    msg = null;
    properties = null;
    bs = null;
    isDebug = false;

    function initFields_Email() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.msg = null;
        this.properties = null;
        this.bs = null;
        ;
    }
    function staticGet_DEBUG() {
        if (!("Email.DEBUG" in ::jstatic)) {
            ::jstatic["Email.DEBUG"] <- null;
            ::jstatic["Email.DEBUG"] <- "mail.debug";
        }
        return ::jstatic["Email.DEBUG"];
    }
    function staticSet_DEBUG(value) {
        ::jstatic["Email.DEBUG"] <- value;
        return value;
    };
    function staticGet_SMTP_HOST() {
        if (!("Email.SMTP_HOST" in ::jstatic)) {
            ::jstatic["Email.SMTP_HOST"] <- null;
            ::jstatic["Email.SMTP_HOST"] <- "mail.smtp.host";
        }
        return ::jstatic["Email.SMTP_HOST"];
    }
    function staticSet_SMTP_HOST(value) {
        ::jstatic["Email.SMTP_HOST"] <- value;
        return value;
    };
    function staticGet_SMTP_PORT() {
        if (!("Email.SMTP_PORT" in ::jstatic)) {
            ::jstatic["Email.SMTP_PORT"] <- null;
            ::jstatic["Email.SMTP_PORT"] <- "mail.smtp.port";
        }
        return ::jstatic["Email.SMTP_PORT"];
    }
    function staticSet_SMTP_PORT(value) {
        ::jstatic["Email.SMTP_PORT"] <- value;
        return value;
    };
    function staticGet_SMTP_USER() {
        if (!("Email.SMTP_USER" in ::jstatic)) {
            ::jstatic["Email.SMTP_USER"] <- null;
            ::jstatic["Email.SMTP_USER"] <- "mail.smtp.user";
        }
        return ::jstatic["Email.SMTP_USER"];
    }
    function staticSet_SMTP_USER(value) {
        ::jstatic["Email.SMTP_USER"] <- value;
        return value;
    };
    function staticGet_SMTP_RETURN_ADDRESS() {
        if (!("Email.SMTP_RETURN_ADDRESS" in ::jstatic)) {
            ::jstatic["Email.SMTP_RETURN_ADDRESS"] <- null;
            ::jstatic["Email.SMTP_RETURN_ADDRESS"] <- "mail.from";
        }
        return ::jstatic["Email.SMTP_RETURN_ADDRESS"];
    }
    function staticSet_SMTP_RETURN_ADDRESS(value) {
        ::jstatic["Email.SMTP_RETURN_ADDRESS"] <- value;
        return value;
    };
    function staticGet_SMTP_LOCAL_HOST() {
        if (!("Email.SMTP_LOCAL_HOST" in ::jstatic)) {
            ::jstatic["Email.SMTP_LOCAL_HOST"] <- null;
            ::jstatic["Email.SMTP_LOCAL_HOST"] <- "mail.smtp.localhost";
        }
        return ::jstatic["Email.SMTP_LOCAL_HOST"];
    }
    function staticSet_SMTP_LOCAL_HOST(value) {
        ::jstatic["Email.SMTP_LOCAL_HOST"] <- value;
        return value;
    };
    

    function jinit_Email_7(from, to, subject, server, textBody, htmlAttachment, contentBase) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Email();
        this.isDebug = false;
        this.init_7(from, to, subject, server, textBody, htmlAttachment, contentBase);
        return this;
    }
    

    function jinit_Email_8(from, to, subject, server, textBody, htmlAttachment, contentBase, isDebug) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Email();
        this.isDebug = isDebug;
        this.init_7(from, to, subject, server, textBody, htmlAttachment, contentBase);
        return this;
    }
    

    function init_7(from, to, subject, server, textBody, htmlAttachment, contentBase) {
        try {
            local stringValidationUtil = ::StringValidationUtil.getInstance_0();
            local mimeBodyParts = ::jnewarray((!::jcall(stringValidationUtil, "isEmpty_1", htmlAttachment) ? 2 : 1), null);
            mimeBodyParts[0] = ::MimeBodyPart().jinit_MimeBodyPart_0();
            mimeBodyParts[0].setText_1(textBody);
            if (!::jcall(stringValidationUtil, "isEmpty_1", htmlAttachment)) {
                local internetHeaders = ::InternetHeaders().jinit_InternetHeaders_0();
                internetHeaders.addHeader_2("Content-Type", "text/html");
                if (!::jcall(stringValidationUtil, "isEmpty_1", contentBase)) {
                    internetHeaders.addHeader_2("Content-Base", contentBase);
                }
                mimeBodyParts[1] = ::MimeBodyPart().jinit_MimeBodyPart_2(internetHeaders, ::jcall(htmlAttachment, "getBytes_0"));
            }
            this.init_8(server, null, [::InternetAddress().jinit_InternetAddress_1(from)], [::InternetAddress().jinit_InternetAddress_1(to)], null, null, subject, mimeBodyParts);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, "emailConstructor", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function init_8(server, authenticator, addresses_from, addresses_to, addresses_cc, addresses_bcc, subject, mimeBodyParts) {
        this.properties = ::Properties().jinit_Properties_0();
        this.properties.put_2(::Email.staticGet_SMTP_HOST(), server);
        try {
            local hostName = ::StringUtil.getInstance_0().EMPTY_STRING;
            if (::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", hostName)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR)) {
                    this.logUtil.putF_3("Unable to get HostName so using fake", this, "init()");
                }
                this.properties.put_2(::Email.staticGet_SMTP_LOCAL_HOST(), "FakeHostName");
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR)) {
                this.logUtil.put_4("Continuing on Exception: Unable to get HostName", this, "init()", e);
            }
            this.properties.put_2(::Email.staticGet_SMTP_LOCAL_HOST(), "FakeHostName");
            } else {
                throw jcaught1;
            }
        }
        if (this.isDebug) {
            this.properties.put_2(::Email.staticGet_DEBUG(), "true");
        }
        local session = ::Session.getInstance_2(this.properties, authenticator);
        if (this.isDebug) {
            session.setDebug_1(true);
            this.bs = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
            local printStream = ::PrintStream().jinit_PrintStream_1(this.bs);
            session.setDebugOut_1(printStream);
        }
        this.msg = ::MimeMessage().jinit_MimeMessage_1(session);
        this.msg.addFrom_1(addresses_from);
        this.msg.setRecipients_2(::Message.staticGet_RecipientType().TO, addresses_to);
        this.msg.setRecipients_2(::Message.staticGet_RecipientType().CC, addresses_cc);
        this.msg.setRecipients_2(::Message.staticGet_RecipientType().BCC, addresses_bcc);
        this.msg.setSubject_1(subject);
        local mimeMultipart = ::MimeMultipart().jinit_MimeMultipart_0();
        for (local i = 0; (i < mimeBodyParts.len()); i++) {
            mimeMultipart.addBodyPart_1(mimeBodyParts[i]);
        }
        this.msg.setContent_1(mimeMultipart);
    }
    

    function getMimeMessage_0() {
        return this.msg;
    }
    

    function getDebugInfo_0() {
        if (this.isDebug) {
            return ("More Logging Before This To Standard Out: " + ::jstr(::jnewstring(::jcall(this.bs, "toString_0"))));
        } else {
            return "Debugging Is Off";
        }
    }
    

    function log_0() {
        return ("\nHashMap: " + ::jcall(this.toHashMap_0(), "toString_0"));
    }
    

    function toHashMap_0() {
        try {
            local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
            hashMap.put_2(::EmailData.staticGet_SERVER(), this.properties.get_1(::Email.staticGet_SMTP_HOST()));
            local addresses = this.msg.getFrom_0();
            if ((addresses != null)) {
                for (local index = 0; (index < addresses.len()); index++) {
                    hashMap.put_2(::EmailData.staticGet_FROM(), ::jcall(addresses[index], "toString_0"));
                }
            }
            addresses = this.msg.getRecipients_1(::Message.staticGet_RecipientType().TO);
            if ((addresses != null)) {
                for (local index = 0; (index < addresses.len()); index++) {
                    hashMap.put_2(::EmailData.staticGet_TO(), ::jcall(addresses[index], "toString_0"));
                }
            }
            addresses = this.msg.getRecipients_1(::Message.staticGet_RecipientType().CC);
            if ((addresses != null)) {
                for (local index = 0; (index < addresses.len()); index++) {
                    hashMap.put_2(::EmailData.staticGet_CC(), ::jcall(addresses[index], "toString_0"));
                }
            }
            addresses = this.msg.getRecipients_1(::Message.staticGet_RecipientType().BCC);
            if ((addresses != null)) {
                for (local index = 0; (index < addresses.len()); index++) {
                    hashMap.put_2(::EmailData.staticGet_BCC(), ::jcall(addresses[index], "toString_0"));
                }
            }
            hashMap.put_2(::EmailData.staticGet_SUBJECT(), this.msg.getSubject_0());
            local mimeMultipart = this.msg.getContent_0();
            if ((mimeMultipart != null)) {
                for (local index = 0; (index < mimeMultipart.getCount_0()); index++) {
                    local content = mimeMultipart.getBodyPart_1(index).getContent_0();
                    hashMap.put_2(::EmailData.staticGet_CONTENT(), content);
                }
            }
            return hashMap;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().EMAILLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "toHashMap()", e);
            }
            throw e;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function toXmlNode_1(document) {
        local node = ::ModDomHelper.createNameValueNodes_3(document, ::EmailData.staticGet_NAME(), this.toHashMap_0());
        return node;
    }
    

    function toXmlDoc_0() {
        throw ::Exception().jinit_Exception_1(::CommonStrings.getInstance_0().NOT_IMPLEMENTED);
    }
}


