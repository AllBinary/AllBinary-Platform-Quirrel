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

::BasicUriResolver <- class(::JObject) {
    static jclassname = "BasicUriResolver";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " URIResolver ";
    logUtil = null;
    uriResolverStrings = null;
    extension = null;

    function initFields_BasicUriResolver() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.uriResolverStrings = ::URIResolverStrings.getInstance_0();
        ;
    }
    

    function jinit_BasicUriResolver_1(extension) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicUriResolver();
        this.extension = extension;
        return this;
    }
    

    function getExtension_0() {
        return this.extension;
    }
    

    function resolve_2(href, base_) {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::URLGLOBALS.getMainPath_0());
            stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH);
            stringBuffer.append_1(href);
            local abPath = ::AbFilePath().jinit_AbFilePath_1(::jcall(stringBuffer, "toString_0"));
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().XMLLOGGING)) {
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1(this.uriResolverStrings.ATTEMPT);
                stringBuffer.append_1(href);
                stringBuffer.append_1(this.uriResolverStrings.BASE);
                stringBuffer.append_1(base_);
                stringBuffer.append_1(this.uriResolverStrings.NEW_PATH);
                stringBuffer.append_1(::jcall(abPath, "toString_0"));
                stringBuffer.append_1(this.uriResolverStrings.NOTE);
                stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH);
                stringBuffer.append_1(this.uriResolverStrings.URL_GLOBAL);
                stringBuffer.append_1(this.uriResolverStrings.REQUIRED_EXTENSION);
                stringBuffer.append_1(this.extension);
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.uriResolverStrings.RESOLVE);
            }
            return ::StreamSource().jinit_StreamSource_1(::CryptFileReader().jinit_CryptFileReader_2(::TransformInfoTemplateData.getInstance_0().UNCRYPTED_EXTENSION, ::TransformInfoTemplateData.getInstance_0().ENCRYPTED_EXTENSION).getInputStream_1(abPath));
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
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::URLGLOBALS.getMainPath_0());
            stringBuffer.append_1(::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH);
            stringBuffer.append_1(this.uriResolverStrings.IMPORT_URL);
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            return "BasicUriResolver - Does not work without webapp path should be changed";
            } else {
                throw jcaught1;
            }
        }
    }
}


