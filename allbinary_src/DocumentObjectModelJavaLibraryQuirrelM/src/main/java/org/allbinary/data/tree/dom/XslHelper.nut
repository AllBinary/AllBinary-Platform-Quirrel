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
    static jclinitstate = [0, "XslHelper"];
    processor = null;

    function initFields_XslHelper() {
        this.processor = ::jinheritedstatic(::XslHelper_Processor, "JAXP");
    }
    function staticGet_instance() {
        if (::XslHelper.jclinitstate[0] != 3) {
            ::jclinit(::XslHelper);
            if (!("XslHelper.instance" in ::jstatic)) {
                ::jstatic["XslHelper.instance"] <- null;
                ::jstatic["XslHelper.instance"] <- ::XslHelper().jinit_XslHelper_0();
            }
        }
        return ::jstatic["XslHelper.instance"];
    }
    function staticSet_instance(value) {
        if (::XslHelper.jclinitstate[0] != 3) ::jclinit(::XslHelper);
        ::jstatic["XslHelper.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::XslHelper, ["instance"]);
    }
    

    function getProcessor_0() {
        return this.processor;
    }
    

    function setProcessor_1(processor) {
        this.processor = ::Objects.requireNonNull_1(processor);
    }
    

    function newTransformerFactory_0() {
        return this.processor.newTransformerFactory_0();
    }
    

    function getInstance_0() {
        return ::XslHelper.staticGet_instance();
    }
    

    function jinit_XslHelper_0() {
        if (::XslHelper.jclinitstate[0] != 3) ::jclinit(::XslHelper);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_XslHelper();
        return this;
    }
    

    // jquirrel overload: StreamSource StreamSource StreamResult
    function translate_3_jo1(xsltStreamSource, xmlStreamSource, streamResult) {
        try {
            local transformerFactory = this.newTransformerFactory_0();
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
            local tFactory = this.newTransformerFactory_0();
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

::XslHelper_Processor <- class(::JObject) {
    static jclassname = "XslHelper_Processor";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " ";
    static jclinitstate = [0, "XslHelper_Processor"];
    name = null;
    factory = null;

    function initFields_XslHelper_Processor() {
            ;
            ;
    }
        function staticGet_QUIXSLT_FACTORY_PROPERTY() {
        if (!("XslHelper_Processor.QUIXSLT_FACTORY_PROPERTY" in ::jstatic)) ::jstatic["XslHelper_Processor.QUIXSLT_FACTORY_PROPERTY"] <- "allbinary.xslt.quixslt.factory";
        return ::jstatic["XslHelper_Processor.QUIXSLT_FACTORY_PROPERTY"];
    }
    function staticSet_QUIXSLT_FACTORY_PROPERTY(value) {
        if (::XslHelper_Processor.jclinitstate[0] != 3) ::jclinit(::XslHelper_Processor);
        ::jstatic["XslHelper_Processor.QUIXSLT_FACTORY_PROPERTY"] <- value;
        return value;
    };
        function staticGet_GAE() {
        if (::XslHelper_Processor.jclinitstate[0] != 3) {
            ::jclinit(::XslHelper_Processor);
            if (!("XslHelper_Processor.GAE" in ::jstatic)) {
                ::jstatic["XslHelper_Processor.GAE"] <- null;
                ::jstatic["XslHelper_Processor.GAE"] <- this.named_2("GAE", "org.apache.xalan.processor.TransformerFactoryImpl");
            }
        }
        return ::jstatic["XslHelper_Processor.GAE"];
    }
    function staticSet_GAE(value) {
        if (::XslHelper_Processor.jclinitstate[0] != 3) ::jclinit(::XslHelper_Processor);
        ::jstatic["XslHelper_Processor.GAE"] <- value;
        return value;
    };
        function staticGet_JAXP() {
        if (::XslHelper_Processor.jclinitstate[0] != 3) {
            ::jclinit(::XslHelper_Processor);
            if (!("XslHelper_Processor.JAXP" in ::jstatic)) {
                ::jstatic["XslHelper_Processor.JAXP"] <- null;
                ::jstatic["XslHelper_Processor.JAXP"] <- ::XslHelper_Processor().jinit_XslHelper_Processor_2("JAXP", ::jmethodref(::TransformerFactory, "newInstance"));
            }
        }
        return ::jstatic["XslHelper_Processor.JAXP"];
    }
    function staticSet_JAXP(value) {
        if (::XslHelper_Processor.jclinitstate[0] != 3) ::jclinit(::XslHelper_Processor);
        ::jstatic["XslHelper_Processor.JAXP"] <- value;
        return value;
    };
        function staticGet_JDK_XSLTC() {
        if (::XslHelper_Processor.jclinitstate[0] != 3) {
            ::jclinit(::XslHelper_Processor);
            if (!("XslHelper_Processor.JDK_XSLTC" in ::jstatic)) {
                ::jstatic["XslHelper_Processor.JDK_XSLTC"] <- null;
                ::jstatic["XslHelper_Processor.JDK_XSLTC"] <- this.named_2("JDK_XSLTC", "com.sun.org.apache.xalan.internal.xsltc.trax.TransformerFactoryImpl");
            }
        }
        return ::jstatic["XslHelper_Processor.JDK_XSLTC"];
    }
    function staticSet_JDK_XSLTC(value) {
        if (::XslHelper_Processor.jclinitstate[0] != 3) ::jclinit(::XslHelper_Processor);
        ::jstatic["XslHelper_Processor.JDK_XSLTC"] <- value;
        return value;
    };
        function staticGet_SAXON() {
        if (::XslHelper_Processor.jclinitstate[0] != 3) {
            ::jclinit(::XslHelper_Processor);
            if (!("XslHelper_Processor.SAXON" in ::jstatic)) {
                ::jstatic["XslHelper_Processor.SAXON"] <- null;
                ::jstatic["XslHelper_Processor.SAXON"] <- this.named_2("SAXON", "net.sf.saxon.TransformerFactoryImpl");
            }
        }
        return ::jstatic["XslHelper_Processor.SAXON"];
    }
    function staticSet_SAXON(value) {
        if (::XslHelper_Processor.jclinitstate[0] != 3) ::jclinit(::XslHelper_Processor);
        ::jstatic["XslHelper_Processor.SAXON"] <- value;
        return value;
    };
        function staticGet_XALAN() {
        if (::XslHelper_Processor.jclinitstate[0] != 3) {
            ::jclinit(::XslHelper_Processor);
            if (!("XslHelper_Processor.XALAN" in ::jstatic)) {
                ::jstatic["XslHelper_Processor.XALAN"] <- null;
                ::jstatic["XslHelper_Processor.XALAN"] <- this.named_2("XALAN", "org.apache.xalan.xsltc.trax.TransformerFactoryImpl");
            }
        }
        return ::jstatic["XslHelper_Processor.XALAN"];
    }
    function staticSet_XALAN(value) {
        if (::XslHelper_Processor.jclinitstate[0] != 3) ::jclinit(::XslHelper_Processor);
        ::jstatic["XslHelper_Processor.XALAN"] <- value;
        return value;
    };
        function staticGet_QUIXSLT() {
        if (::XslHelper_Processor.jclinitstate[0] != 3) {
            ::jclinit(::XslHelper_Processor);
            if (!("XslHelper_Processor.QUIXSLT" in ::jstatic)) {
                ::jstatic["XslHelper_Processor.QUIXSLT"] <- null;
                ::jstatic["XslHelper_Processor.QUIXSLT"] <- ::XslHelper_Processor().jinit_XslHelper_Processor_2("QUIXSLT", ::jmethodref(::XslHelper_Processor, "newQuiXsltFactory"));
            }
        }
        return ::jstatic["XslHelper_Processor.QUIXSLT"];
    }
    function staticSet_QUIXSLT(value) {
        if (::XslHelper_Processor.jclinitstate[0] != 3) ::jclinit(::XslHelper_Processor);
        ::jstatic["XslHelper_Processor.QUIXSLT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::XslHelper_Processor, ["QUIXSLT_FACTORY_PROPERTY", "GAE", "JAXP", "JDK_XSLTC", "SAXON", "XALAN", "QUIXSLT"]);
    }
        

        function jinit_XslHelper_Processor_2(name, factory) {
            if (::XslHelper_Processor.jclinitstate[0] != 3) ::jclinit(::XslHelper_Processor);
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_XslHelper_Processor();
            this.name = name;
            this.factory = factory;
            return this;
        }
        

        function named_2(name, factoryClass) {
            if (::XslHelper_Processor.jclinitstate[0] != 3) ::jclinit(::XslHelper_Processor);
            return ::XslHelper_Processor().jinit_XslHelper_Processor_2(name, ::jlambda(this, function() { return this.loadFactory_1(factoryClass); }));
        }
        

        function loadFactory_1(factoryClass) {
            if (::XslHelper_Processor.jclinitstate[0] != 3) ::jclinit(::XslHelper_Processor);
            return ::TransformerFactory.newInstance_2(factoryClass, ::Thread.currentThread_0().getContextClassLoader_0());
        }
        

        function newQuiXsltFactory_0() {
            if (::XslHelper_Processor.jclinitstate[0] != 3) ::jclinit(::XslHelper_Processor);
            local factoryClass = ::jcall(::System.getProperty_2(::XslHelper_Processor.staticGet_QUIXSLT_FACTORY_PROPERTY(), ""), "trim_0");
            if (::jcall(factoryClass, "isEmpty_0")) {
                throw ::TransformerFactoryConfigurationError().jinit_TransformerFactoryConfigurationError_1((("QuiXSLT requires a JAXP adapter on the classpath. Set " + ::XslHelper_Processor.staticGet_QUIXSLT_FACTORY_PROPERTY()) + " to its TransformerFactory class name."));
            }
            return this.loadFactory_1(factoryClass);
        }
        

        function newTransformerFactory_0() {
            return this.factory.get_0();
        }
        

        function toString_0() {
            return this.name;
        }
}

// Caches a single stylesheet and recompiles it when the selected processor changes. 
::XslHelper_TemplatesCache <- class(::JObject) {
    static jclassname = "XslHelper_TemplatesCache";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " ";
    resolver = null;
    processor = null;
    templates = null;

    function initFields_XslHelper_TemplatesCache() {
            ;
            ;
            ;
    }
        

        function jinit_XslHelper_TemplatesCache_1(resolver) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_XslHelper_TemplatesCache();
            this.resolver = resolver;
            return this;
        }
        

        function get_1(stylesheet) {
            local selected = ::XslHelper.getInstance_0().getProcessor_0();
            if (((this.templates == null) || (this.processor != selected))) {
                local factory = selected.newTransformerFactory_0();
                factory.setURIResolver_1(this.resolver);
                this.templates = factory.newTemplates_1(stylesheet.call_0());
                this.processor = selected;
            }
            return this.templates;
        }
}


