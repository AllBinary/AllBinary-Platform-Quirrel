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
// package org.allbinary.data.tree.dom

::CustomUriResolver <- class(::JObject) {
    static jclassname = "CustomUriResolver";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " URIResolver ";
    logUtil = null;
    uriResolverStrings = null;
    path = null;
    basicURIResolver = null;

    function initFields_CustomUriResolver() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.uriResolverStrings = ::URIResolverStrings.getInstance_0();
        ;
        ;
    }
    

    function jinit_CustomUriResolver_2(path, basicURIResolver) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CustomUriResolver();
        this.path = path;
        this.basicURIResolver = basicURIResolver;
        return this;
    }
    

    function resolve_2(href, base_) {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(this.path);
            stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
            stringBuffer.append_1(href);
            local fileAbPath = ::AbFilePath().jinit_AbFilePath_1(::jcall(stringBuffer, "toString_0"));
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().XMLLOGGING)) {
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1(this.uriResolverStrings.ATTEMPT);
                stringBuffer.append_1(href);
                stringBuffer.append_1(this.uriResolverStrings.BASE);
                stringBuffer.append_1(base_);
                stringBuffer.append_1(this.uriResolverStrings.NEW_PATH);
                stringBuffer.append_1(::jcall(fileAbPath, "toString_0"));
                stringBuffer.append_1(this.uriResolverStrings.NOTE);
                stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH);
                stringBuffer.append_1(this.uriResolverStrings.URL_GLOBAL);
                stringBuffer.append_1(this.uriResolverStrings.REQUIRED_EXTENSION);
                stringBuffer.append_1(this.basicURIResolver.getExtension_0());
            }
            return ::StreamSource().jinit_StreamSource_1(::CryptFileReader().jinit_CryptFileReader_2(::TransformInfoTemplateData.getInstance_0().UNCRYPTED_EXTENSION, ::TransformInfoTemplateData.getInstance_0().ENCRYPTED_EXTENSION).getInputStream_1(fileAbPath));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "TransformerException")) {
                local e = jcaught0;
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw ::TransformerException().jinit_TransformerException_1(e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function toString_0() {
        return this.path;
    }
}


