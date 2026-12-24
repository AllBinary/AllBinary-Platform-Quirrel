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
// package org.allbinary.data.tree.dom

::AbXslHelper <- class(::JObject) {
    static jclassname = "AbXslHelper";
    static jpackage = "org.allbinary.data.tree.dom";
    static jinterfaces = " ";
    static jclinitstate = [0, "AbXslHelper"];

    function initFields_AbXslHelper() {
    }

    function jinit_AbXslHelper_0() {
        if (::AbXslHelper.jclinitstate[0] != 3) ::jclinit(::AbXslHelper);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbXslHelper();
        return this;
    }
    function staticGet_instance() {
        if (::AbXslHelper.jclinitstate[0] != 3) {
            ::jclinit(::AbXslHelper);
            if (!("AbXslHelper.instance" in ::jstatic)) {
                ::jstatic["AbXslHelper.instance"] <- null;
                ::jstatic["AbXslHelper.instance"] <- ::AbXslHelper().jinit_AbXslHelper_0();
            }
        }
        return ::jstatic["AbXslHelper.instance"];
    }
    function staticSet_instance(value) {
        if (::AbXslHelper.jclinitstate[0] != 3) ::jclinit(::AbXslHelper);
        ::jstatic["AbXslHelper.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbXslHelper, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AbXslHelper.staticGet_instance();
    }
    

    // jquirrel overload: AbFile AbFile
    function translate_2_jo1(xslFile, xmlFile) {
        return this.translate_2(xslFile.getAbsolutePath_0(), xmlFile.getAbsolutePath_0());
    }
    

    // jquirrel overload: AbPath AbPath
    function translate_2_jo2(xslPath, xmlPath) {
        return this.translate_2(xslPath.getPath_0(), xmlPath.getPath_0());
    }
    

    // jquirrel overload: String String
    function translate_2_jo3(xsltFilePath, xmlFilePath) {
        try {
            local outputStream = ::ByteArrayOutputStream().jinit_ByteArrayOutputStream_0();
            return ::jcall(::XslHelper.getInstance_0().translate_3(::StreamSource().jinit_StreamSource_1(xsltFilePath), ::StreamSource().jinit_StreamSource_1(xmlFilePath), ::StreamResult().jinit_StreamResult_1(outputStream)), "toString_0");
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

    // Quirrel: Java overloads of translate_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function translate_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "AbFile AbFile")) return this.translate_2_jo1(jarg0, jarg1);
        if (::jquirreloverload([jarg0, jarg1], "AbPath AbPath")) return this.translate_2_jo2(jarg0, jarg1);
        return this.translate_2_jo3(jarg0, jarg1);
    }
}


