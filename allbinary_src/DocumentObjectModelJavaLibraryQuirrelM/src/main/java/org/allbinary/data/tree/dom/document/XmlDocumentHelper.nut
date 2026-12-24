/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.data.tree.dom.document

::XmlDocumentHelper <- class(::JObject) {
    static jclassname = "XmlDocumentHelper";
    static jpackage = "org.allbinary.data.tree.dom.document";
    static jinterfaces = " ";
    static jclinitstate = [0, "XmlDocumentHelper"];
    logUtil = null;
    INDENT_NUMBER = null;
    indent = 0;
    ignoreDeclaration = false;

    function initFields_XmlDocumentHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.INDENT_NUMBER = "indent-number";
        ;
        ;
    }
    function staticGet_instance() {
        if (::XmlDocumentHelper.jclinitstate[0] != 3) {
            ::jclinit(::XmlDocumentHelper);
            if (!("XmlDocumentHelper.instance" in ::jstatic)) {
                ::jstatic["XmlDocumentHelper.instance"] <- null;
                ::jstatic["XmlDocumentHelper.instance"] <- ::XmlDocumentHelper().jinit_XmlDocumentHelper_0();
            }
        }
        return ::jstatic["XmlDocumentHelper.instance"];
    }
    function staticSet_instance(value) {
        if (::XmlDocumentHelper.jclinitstate[0] != 3) ::jclinit(::XmlDocumentHelper);
        ::jstatic["XmlDocumentHelper.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::XmlDocumentHelper, ["instance"]);
    }
    

    function getInstance_0() {
        return ::XmlDocumentHelper.staticGet_instance();
    }
    

    function jinit_XmlDocumentHelper_0() {
        if (::XmlDocumentHelper.jclinitstate[0] != 3) ::jclinit(::XmlDocumentHelper);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_XmlDocumentHelper();
        this.init_2(4, true);
        return this;
    }
    

    function init_2(indent, ignoreDeclaration) {
        this.indent = indent;
        this.ignoreDeclaration = ignoreDeclaration;
    }
    

    function createTransformer_2(indent, ignoreDeclaration) {
        local booleanFactory = ::BooleanFactory.getInstance_0();
        local transformerFactory = ::XslHelper.getInstance_0().newTransformerFactory_0();
        try {
            transformerFactory.setAttribute_2(this.INDENT_NUMBER, indent);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "IllegalArgumentException")) {
                local e = jcaught0;
            } else {
                throw jcaught0;
            }
        }
        local transformer = transformerFactory.newTransformer_0();
        transformer.setOutputProperty_2(::OutputKeys.staticGet_ENCODING(), ::CharacterSetData.getInstance_0().UTF_8);
        transformer.setOutputProperty_2(::OutputKeys.staticGet_OMIT_XML_DECLARATION(), (ignoreDeclaration ? booleanFactory.YES : booleanFactory.NO));
        transformer.setOutputProperty_2(::OutputKeys.staticGet_INDENT(), booleanFactory.YES);
        return transformer;
    }
    

    function createTransformer_0() {
        local currentIndent = 0;
        local currentIgnoreDeclaration = false;
        {
            currentIndent = this.indent;
            currentIgnoreDeclaration = this.ignoreDeclaration;
        }
        return this.createTransformer_2(currentIndent, currentIgnoreDeclaration);
    }
    

    function format_1(xmlString) {
        return this.formatWithTransformer_2(xmlString, this.createTransformer_0());
    }
    

    function formatWithTransformer_2(xmlString, transformer) {
        local src = ::InputSource().jinit_InputSource_1(::StringReader().jinit_StringReader_1(xmlString));
        local document = ::DocumentBuilderFactory.newInstance_0().newDocumentBuilder_0().parse_1(src);
        local out = ::StringWriter().jinit_StringWriter_0();
        transformer.transform_2(::DOMSource().jinit_DOMSource_1(document), ::StreamResult().jinit_StreamResult_1(out));
        return ::jcall(out, "toString_0");
    }
    

    function toString_1(document) {
        if (::XmlDocumentHelper.jclinitstate[0] != 3) ::jclinit(::XmlDocumentHelper);
        try {
            local domSource = ::DOMSource().jinit_DOMSource_1(document);
            local byteArrayOutputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
            local streamResult = ::StreamResult().jinit_StreamResult_1(byteArrayOutputStream);
            local copyTransformerFactory = ::XslHelper.getInstance_0().newTransformerFactory_0();
            local copyTransformer = copyTransformerFactory.newTransformer_0();
            copyTransformer.transform_2(domSource, streamResult);
            return ::jcall(byteArrayOutputStream, "toString_0");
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
}


