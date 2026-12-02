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
// package org.allbinary.logic.visual.transform.data

::TransformHttpRequestDocument <- class(::JObject) {
    static jclassname = "TransformHttpRequestDocument";
    static jpackage = "org.allbinary.logic.visual.transform.data";
    static jinterfaces = " TransformDocumentInterface ";
    logUtil = null;
    commonStrings = null;
    baseNode = null;
    document = null;

    function initFields_TransformHttpRequestDocument() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.baseNode = null;
        this.document = null;
    }
    function staticGet_language() {
        if (!("TransformHttpRequestDocument.language" in ::jstatic)) {
            ::jstatic["TransformHttpRequestDocument.language"] <- null;
            ::jstatic["TransformHttpRequestDocument.language"] <- "en";
        }
        return ::jstatic["TransformHttpRequestDocument.language"];
    }
    function staticSet_language(value) {
        ::jstatic["TransformHttpRequestDocument.language"] <- value;
        return value;
    };
    function staticGet_local() {
        if (!("TransformHttpRequestDocument.local" in ::jstatic)) {
            ::jstatic["TransformHttpRequestDocument.local"] <- null;
            ::jstatic["TransformHttpRequestDocument.local"] <- "US";
        }
        return ::jstatic["TransformHttpRequestDocument.local"];
    }
    function staticSet_local(value) {
        ::jstatic["TransformHttpRequestDocument.local"] <- value;
        return value;
    };
    

    function jinit_TransformHttpRequestDocument_2(pageContext, weblisketSession) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformHttpRequestDocument();
        try {
            local contentType = ::AcceptableResponseGenerator.getInstance_0().get_1(pageContext.getRequest_0());
            this.document = ::DomDocumentHelper.create_0();
            local contentTypeNode = this.document.createElement_1(contentType);
            local languageTypeNode = this.document.createElement_1(::TransformHttpRequestDocument.staticGet_language());
            local localTypeNode = this.document.createElement_1(::TransformHttpRequestDocument.staticGet_local());
            this.baseNode = localTypeNode;
            languageTypeNode.appendChild_1(localTypeNode);
            contentTypeNode.appendChild_1(languageTypeNode);
            this.document.appendChild_1(contentTypeNode);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.putF_3(this.log_0(), this, this.commonStrings.CONSTRUCTOR);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function jinit_TransformHttpRequestDocument_1(searchRequest) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformHttpRequestDocument();
        try {
            local contentType = searchRequest.getContentType_0();
            this.document = ::DomDocumentHelper.create_0();
            local contentTypeNode = this.document.createElement_1(contentType);
            local languageTypeNode = this.document.createElement_1(::TransformHttpRequestDocument.staticGet_language());
            local localTypeNode = this.document.createElement_1(::TransformHttpRequestDocument.staticGet_local());
            this.baseNode = localTypeNode;
            languageTypeNode.appendChild_1(localTypeNode);
            contentTypeNode.appendChild_1(languageTypeNode);
            this.document.appendChild_1(contentTypeNode);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
        return this;
    }
    

    function getBaseNode_0() {
        return this.baseNode;
    }
    

    function getDoc_0() {
        return this.document;
    }
    

    function log_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        if ((this.baseNode != null)) {
            stringBuffer.append_1("BaseNode: ");
            stringBuffer.append_1(this.baseNode.getNodeName_0());
        } else {
            stringBuffer.append_1("Log-Error: BaseNode is Null");
        }
        stringBuffer.append_1("\nDocument: ");
        stringBuffer.append_1(::XmlDocumentHelper.toString_1(this.document));
        return ::jcall(stringBuffer, "toString_0");
    }
}


