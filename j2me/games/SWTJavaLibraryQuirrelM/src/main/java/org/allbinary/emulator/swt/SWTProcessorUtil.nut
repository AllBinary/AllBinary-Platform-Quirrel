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
// package org.allbinary.emulator.swt

::SWTProcessorUtil <- class(::JObject) {
    static jclassname = "SWTProcessorUtil";
    static jpackage = "org.allbinary.emulator.swt";
    static jinterfaces = " ";
    swtProcessor = null;

    function initFields_SWTProcessorUtil() {
        this.swtProcessor = ::SWTProcessor.getInstance_0();
    }

    function jinit_SWTProcessorUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SWTProcessorUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("SWTProcessorUtil.instance" in ::jstatic)) {
            ::jstatic["SWTProcessorUtil.instance"] <- null;
            ::jstatic["SWTProcessorUtil.instance"] <- ::SWTProcessorUtil().jinit_SWTProcessorUtil_0();
        }
        return ::jstatic["SWTProcessorUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["SWTProcessorUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::SWTProcessorUtil.staticGet_instance();
    }
}


