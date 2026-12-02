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
// package org.allbinary.logic.visual.transform

::AbTransformer <- class(::JObject) {
    static jclassname = "AbTransformer";
    static jpackage = "org.allbinary.logic.visual.transform";
    static jinterfaces = " BasicTransformerInterface ";
    logUtil = null;
    commonStrings = null;
    transformInfoInterface = null;
    inputStream = null;
    uriResolver = null;

    function initFields_AbTransformer() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        this.inputStream = null;
        this.uriResolver = null;
    }
    

    function jinit_AbTransformer_1(transformInfoInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbTransformer();
        this.transformInfoInterface = transformInfoInterface;
        return this;
    }
    

    function getTransformInfoInterface_0() {
        return this.transformInfoInterface;
    }
    

    function setInputStream_1(inputStream) {
        this.inputStream = inputStream;
    }
    

    function setURIResolver_1(uriResolver) {
        this.uriResolver = uriResolver;
    }
    

    function getInputStream_0() {
        return this.inputStream;
    }
    

    function getURIResolver_0() {
        return this.uriResolver;
    }
    

    function getStreamSource_0() {
        return ::StreamSource().jinit_StreamSource_1(this.getInputStream_0());
    }
    

    function translate_1(xmlDocumentStr) {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().XMLLOGGING)) {
                this.logUtil.putF_3(("xml: \n" + xmlDocumentStr), this, "translate(String xmlDocumentStr)");
            }
            if ((this.getURIResolver_0() == null)) {
                throw ::Exception().jinit_Exception_1("No URIResolver");
            }
            local result = ::XslHelper.getInstance_0().translate_3(this.getURIResolver_0(), ::StreamSource().jinit_StreamSource_1(this.getInputStream_0()), ::StreamSource().jinit_StreamSource_1(::StringBufferInputStream().jinit_StringBufferInputStream_1(xmlDocumentStr)));
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().XSLLOGGING)) {
                this.logUtil.putF_3(("translated xml: " + result), this, "translate(String xmlDocumentStr)");
            }
            local transformInfoObjectConfigGeneratorInterface = ::TransformInfoObjectConfigGeneratorFactory.getInstance_0().getInstance_1(this.getTransformInfoInterface_0());
            return transformInfoObjectConfigGeneratorInterface.process_1(result);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(this.transformInfoInterface.log_0(), this, "translate(document)", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


