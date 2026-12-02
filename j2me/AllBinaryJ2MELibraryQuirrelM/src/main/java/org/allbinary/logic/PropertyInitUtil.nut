/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.logic

::PropertyInitUtil <- class(::JObject) {
    static jclassname = "PropertyInitUtil";
    static jpackage = "org.allbinary.logic";
    static jinterfaces = " ";

    function initFields_PropertyInitUtil() {
    }

    function jinit_PropertyInitUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PropertyInitUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("PropertyInitUtil.instance" in ::jstatic)) {
            ::jstatic["PropertyInitUtil.instance"] <- null;
            ::jstatic["PropertyInitUtil.instance"] <- ::PropertyInitUtil().jinit_PropertyInitUtil_0();
        }
        return ::jstatic["PropertyInitUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["PropertyInitUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_1(value) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local logUtil = ::LogUtil.getInstance_0();
        logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("PropertyInitUtil: ").appendint_1(value), "toString_0"), logUtil, commonStrings.CONSTRUCTOR);
        return ::PropertyInitUtil.staticGet_instance();
    }
}


