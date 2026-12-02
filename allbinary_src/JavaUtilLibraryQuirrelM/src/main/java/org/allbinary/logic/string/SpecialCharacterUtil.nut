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
// package org.allbinary.logic.string

::SpecialCharacterUtil <- class(::JObject) {
    static jclassname = "SpecialCharacterUtil";
    static jpackage = "org.allbinary.logic.string";
    static jinterfaces = " ";

    function initFields_SpecialCharacterUtil() {
    }

    function jinit_SpecialCharacterUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SpecialCharacterUtil();
        return this;
    }
    

    function getHashMap_0() {
        local commonSeps = ::CommonSeps.getInstance_0();
        local commonPhoneStrings = ::CommonPhoneStrings.getInstance_0();
        local stringUtil = ::StringUtil.getInstance_0();
        local hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        hashMap.put_2("!", stringUtil.EMPTY_STRING);
        hashMap.put_2("@", stringUtil.EMPTY_STRING);
        hashMap.put_2(commonPhoneStrings.POUND, stringUtil.EMPTY_STRING);
        hashMap.put_2("$", stringUtil.EMPTY_STRING);
        hashMap.put_2("%", stringUtil.EMPTY_STRING);
        hashMap.put_2("^", stringUtil.EMPTY_STRING);
        hashMap.put_2(commonSeps.AMPERSAND, stringUtil.EMPTY_STRING);
        hashMap.put_2(commonPhoneStrings.STAR, stringUtil.EMPTY_STRING);
        hashMap.put_2(commonSeps.PARENTHESIS_OPEN, stringUtil.EMPTY_STRING);
        hashMap.put_2(commonSeps.PARENTHESIS_CLOSE, stringUtil.EMPTY_STRING);
        hashMap.put_2(commonSeps.DASH, stringUtil.EMPTY_STRING);
        hashMap.put_2(commonSeps.UNDERSCORE, stringUtil.EMPTY_STRING);
        hashMap.put_2(::MathData.getInstance_0().PLUS, stringUtil.EMPTY_STRING);
        hashMap.put_2(commonSeps.EQUALS, stringUtil.EMPTY_STRING);
        hashMap.put_2("\\", stringUtil.EMPTY_STRING);
        hashMap.put_2("|", stringUtil.EMPTY_STRING);
        hashMap.put_2(::AbPathData.getInstance_0().EXTENSION_SEP, stringUtil.EMPTY_STRING);
        hashMap.put_2(",", stringUtil.EMPTY_STRING);
        hashMap.put_2("<", stringUtil.EMPTY_STRING);
        hashMap.put_2(">", stringUtil.EMPTY_STRING);
        hashMap.put_2("?", stringUtil.EMPTY_STRING);
        hashMap.put_2(::AbPathData.getInstance_0().SEPARATOR, stringUtil.EMPTY_STRING);
        hashMap.put_2("~", stringUtil.EMPTY_STRING);
        hashMap.put_2("`", stringUtil.EMPTY_STRING);
        return hashMap;
    }
}


