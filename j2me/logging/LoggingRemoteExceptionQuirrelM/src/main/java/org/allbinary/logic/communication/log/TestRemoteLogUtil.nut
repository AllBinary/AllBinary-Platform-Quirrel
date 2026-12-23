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
// package org.allbinary.logic.communication.log

::TestRemoteLogUtil <- class(::JObject) {
    static jclassname = "TestRemoteLogUtil";
    static jpackage = "org.allbinary.logic.communication.log";
    static jinterfaces = " ";

    function initFields_TestRemoteLogUtil() {
    }
    function staticGet_PATH() {
        if (!("TestRemoteLogUtil.PATH" in ::jstatic)) {
            ::jstatic["TestRemoteLogUtil.PATH"] <- null;
            ::jstatic["TestRemoteLogUtil.PATH"] <- "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\";
        }
        return ::jstatic["TestRemoteLogUtil.PATH"];
    }
    function staticSet_PATH(value) {
        ::jstatic["TestRemoteLogUtil.PATH"] <- value;
        return value;
    };
    

    function jinit_TestRemoteLogUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TestRemoteLogUtil();
        ::Globals.getInstance_0().init_2(::jcall(::jgetclass(this), "getClassLoader_0"), ::TestRemoteLogUtil.staticGet_PATH());
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        logUtil.put_4(commonStrings.EXCEPTION, "Test", "TestClass", ::Exception().jinit_Exception_1("Pretend Exception"));
        return this;
    }
    

    function main_1(args) {
        ::TestRemoteLogUtil().jinit_TestRemoteLogUtil_0();
    }
}


