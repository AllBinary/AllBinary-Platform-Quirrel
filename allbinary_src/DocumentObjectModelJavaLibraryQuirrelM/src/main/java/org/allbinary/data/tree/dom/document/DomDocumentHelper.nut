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
// package org.allbinary.data.tree.dom.document

::DomDocumentHelper <- class(::JObject) {
    static jclassname = "DomDocumentHelper";
    static jpackage = "org.allbinary.data.tree.dom.document";
    static jinterfaces = " ";

    function initFields_DomDocumentHelper() {
    }
    

    function jinit_DomDocumentHelper_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DomDocumentHelper();
        return this;
    }
    

    function init_0() {
        local commonPhoneStrings = ::CommonPhoneStrings.getInstance_0();
        ::System.setProperty_2("jdk.xml.maxElementDepth", commonPhoneStrings.ZERO);
        ::System.setProperty_2("jdk.xml.xpathExprOpLimit", commonPhoneStrings.ZERO);
        ::System.setProperty_2("jdk.xml.xpathTotalOpLimit", commonPhoneStrings.ZERO);
        local LIMIT = "500000";
        ::System.setProperty_2("jdk.xml.maxGeneralEntitySizeLimit", LIMIT);
        ::System.setProperty_2("jdk.xml.totalEntitySizeLimit", LIMIT);
    }
    

    function create_0() {
        try {
            local factory = ::DocumentBuilderFactory.newInstance_0();
            local builder = factory.newDocumentBuilder_0();
            local document = builder.newDocument_0();
            return document;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    // jquirrel overload: InputStream
    function create_1_jo1(inputStream) {
        try {
            local factory = ::DocumentBuilderFactory.newInstance_0();
            local builder = factory.newDocumentBuilder_0();
            local document = builder.parse_1(inputStream);
            return document;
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
    

    // jquirrel overload: String
    function create_1_jo2(xmlString) {
        try {
            local factory = ::DocumentBuilderFactory.newInstance_0();
            local builder = factory.newDocumentBuilder_0();
            local document = builder.parse_1(::StringBufferInputStream().jinit_StringBufferInputStream_1(xmlString));
            return document;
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

    // Quirrel: Java overloads of create_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function create_1(jarg0) {
        if (::jquirreloverload([jarg0], "InputStream")) return this.create_1_jo1(jarg0);
        return this.create_1_jo2(jarg0);
    }
}


