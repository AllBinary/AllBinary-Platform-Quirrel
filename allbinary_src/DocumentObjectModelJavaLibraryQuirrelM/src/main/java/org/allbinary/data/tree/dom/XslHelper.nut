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

//import org.allbinary.data.tree.dom.document.DomDocumentHelper;
::XslHelper <- class(::JObject) {
    static jclassname = "XslHelper";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " ";

    function initFields_XslHelper() {
    }
    function staticGet_instance() {
        if (!("XslHelper.instance" in ::jstatic)) {
            ::jstatic["XslHelper.instance"] <- null;
            ::jstatic["XslHelper.instance"] <- ::XslHelper().jinit_XslHelper_0();
        }
        return ::jstatic["XslHelper.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["XslHelper.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::XslHelper.staticGet_instance();
    }
    

    function jinit_XslHelper_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_XslHelper();
        return this;
    }
    

    // jquirrel overload: StreamSource StreamSource StreamResult
    function translate_3_jo1(xsltStreamSource, xmlStreamSource, streamResult) {
        try {
            local transformerFactory = ::TransformerFactory.newInstance_0();
            local transformer = transformerFactory.newTransformer_1(xsltStreamSource);
            transformer.transform_2(xmlStreamSource, streamResult);
            return streamResult.getOutputStream_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function translate_4(resolver, xsltStreamSource, xmlStreamSource, streamResult) {
        try {
            local tFactory = ::TransformerFactory.newInstance_0();
            tFactory.setURIResolver_1(resolver);
            local transformer = tFactory.newTransformer_1(xsltStreamSource);
            transformer.transform_2(xmlStreamSource, streamResult);
            return streamResult.getOutputStream_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function translateTemplate_2(templates, xmlStreamSource) {
        try {
            local outputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
            local streamResult = ::StreamResult().jinit_StreamResult_1(outputStream);
            templates.newTransformer_0().transform_2(xmlStreamSource, streamResult);
            return ::jcall(streamResult.getOutputStream_0(), "toString_0");
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            throw e;
            } else {
                throw jcaught2;
            }
        }
    }
    

    // jquirrel overload: StreamSource Document
    function translate_2_jo1(xsltStreamSource, xmlDocument) {
        try {
            local outputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
            return ::jcall(this.translate_3(xsltStreamSource, ::StreamSource().jinit_StreamSource_1(::StringBufferInputStream().jinit_StringBufferInputStream_1(::XmlDocumentHelper.toString_1(xmlDocument))), ::StreamResult().jinit_StreamResult_1(outputStream)), "toString_0");
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            throw e;
            } else {
                throw jcaught3;
            }
        }
    }
    

    // jquirrel overload: StreamSource StreamSource
    function translate_2_jo2(xsltStreamSource, xmlStreamSource) {
        try {
            local outputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
            return ::jcall(this.translate_3(xsltStreamSource, xmlStreamSource, ::StreamResult().jinit_StreamResult_1(outputStream)), "toString_0");
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            throw e;
            } else {
                throw jcaught4;
            }
        }
    }

    // Quirrel: Java overloads of translate_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function translate_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "StreamSource Document")) return this.translate_2_jo1(jarg0, jarg1);
        return this.translate_2_jo2(jarg0, jarg1);
    }
    

    // jquirrel overload: URIResolver StreamSource StreamSource
    function translate_3_jo2(resolver, xsltStreamSource, xmlStreamSource) {
        try {
            local outputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
            return ::jcall(this.translate_4(resolver, xsltStreamSource, xmlStreamSource, ::StreamResult().jinit_StreamResult_1(outputStream)), "toString_0");
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            throw e;
            } else {
                throw jcaught5;
            }
        }
    }

    // Quirrel: Java overloads of translate_3 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function translate_3(jarg0, jarg1, jarg2) {
        if (::jquirreloverload([jarg0, jarg1, jarg2], "StreamSource StreamSource StreamResult")) return this.translate_3_jo1(jarg0, jarg1, jarg2);
        return this.translate_3_jo2(jarg0, jarg1, jarg2);
    }
    

    function export_3(outputFile, xsltFilePath, xmlDocument) {
        try {
            outputFile.createNewFile_0();
            this.translate_3(::StreamSource().jinit_StreamSource_1(xsltFilePath), ::StreamSource().jinit_StreamSource_1(::StringBufferInputStream().jinit_StringBufferInputStream_1(::XmlDocumentHelper.toString_1(xmlDocument))), ::StreamResult().jinit_StreamResult_1(outputFile));
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            throw e;
            } else {
                throw jcaught6;
            }
        }
    }
}


