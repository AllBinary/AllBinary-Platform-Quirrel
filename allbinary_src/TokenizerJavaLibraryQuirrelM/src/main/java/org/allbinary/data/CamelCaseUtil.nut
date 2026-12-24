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
// package org.allbinary.data

::CamelCaseUtil <- class(::JObject) {
    static jclassname = "CamelCaseUtil";
    static jpackage = "org.allbinary.data";
    static jinterfaces = " ";
    static jclinitstate = [0, "CamelCaseUtil"];
    commonSeps = null;

    function initFields_CamelCaseUtil() {
        this.commonSeps = ::CommonSeps.getInstance_0();
    }

    function jinit_CamelCaseUtil_0() {
        if (::CamelCaseUtil.jclinitstate[0] != 3) ::jclinit(::CamelCaseUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CamelCaseUtil();
        return this;
    }
    function staticGet_instance() {
        if (::CamelCaseUtil.jclinitstate[0] != 3) {
            ::jclinit(::CamelCaseUtil);
            if (!("CamelCaseUtil.instance" in ::jstatic)) {
                ::jstatic["CamelCaseUtil.instance"] <- null;
                ::jstatic["CamelCaseUtil.instance"] <- ::CamelCaseUtil().jinit_CamelCaseUtil_0();
            }
        }
        return ::jstatic["CamelCaseUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::CamelCaseUtil.jclinitstate[0] != 3) ::jclinit(::CamelCaseUtil);
        ::jstatic["CamelCaseUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CamelCaseUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CamelCaseUtil.staticGet_instance();
    }
    

    function getAsCamelCase_2(string, stringBuilder) {
        local stringValidationUtil = ::StringValidationUtil.getInstance_0();
        stringBuilder.delete_2(0, ::jcall(stringBuilder, "length_0"));
        local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local tokenizer = ::Tokenizer().jinit_Tokenizer_1(this.commonSeps.UNDERSCORE);
        tokenizer.getTokensFromString_2(string, list);
        local size = list.size_0();
        local word = null;
        for (local i = 0; (i < size); i++) {
            word = list.get_1(i);
            word = (::jcall(stringValidationUtil, "isEmpty_1", word) ? word : ::jcall(::StringMaker().jinit_StringMaker_0().appendchar_1(::Character.toUpperCase_1(::jcall(word, "charAt_1", 0))).append_1(::jcall(::jcall(word, "substring_1", 1), "toLowerCase_0")), "toString_0"));
            stringBuilder.append_1(word);
        }
        return ::jcall(stringBuilder, "toString_0");
    }
}


