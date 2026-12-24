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
// package org.allbinary.thread

::ThreadFactoryUtil <- class(::JObject) {
    static jclassname = "ThreadFactoryUtil";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";
    static jclinitstate = [0, "ThreadFactoryUtil"];
    logUtil = null;

    function initFields_ThreadFactoryUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_ThreadFactoryUtil_0() {
        if (::ThreadFactoryUtil.jclinitstate[0] != 3) ::jclinit(::ThreadFactoryUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThreadFactoryUtil();
        return this;
    }
    function staticGet_instance() {
        if (::ThreadFactoryUtil.jclinitstate[0] != 3) {
            ::jclinit(::ThreadFactoryUtil);
            if (!("ThreadFactoryUtil.instance" in ::jstatic)) {
                ::jstatic["ThreadFactoryUtil.instance"] <- null;
                ::jstatic["ThreadFactoryUtil.instance"] <- ::ThreadFactoryUtil().jinit_ThreadFactoryUtil_0();
            }
        }
        return ::jstatic["ThreadFactoryUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ThreadFactoryUtil.jclinitstate[0] != 3) ::jclinit(::ThreadFactoryUtil);
        ::jstatic["ThreadFactoryUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ThreadFactoryUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ThreadFactoryUtil.staticGet_instance();
    }
    

    function getInstanceGameCanvasRunnable_1(runnable) {
        return this.getInstanceType_2(runnable, runnable.getType_0());
    }
    

    function getInstanceForRunnable_1(runnable) {
        return this.getInstanceType_2(runnable, runnable.getType_0());
    }
    

    function getInstanceType_2(runnable, type_) {
        local commonStrings = ::CommonStrings.getInstance_0();
        if (::J2MEUtil.isHTML_0()) {
            if (((type_ == ::DemoCanvas.staticGet_TYPE()) || (type_ == ::AllBinaryGameCanvas.staticGet_TYPE()))) {
                local demoGameSingleThreadStartRunnable = ::RunnableCanvasSingleThreadStartRunnable().jinit_RunnableCanvasSingleThreadStartRunnable_1(runnable);
                ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", runnable)), "toString_0"), this, commonStrings.CONSTRUCTOR);
                local primaryThreadPool = ::PrimaryThreadPool.getInstance_0();
                primaryThreadPool.runTask_1(demoGameSingleThreadStartRunnable);
            } else {
                ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Using Pseudo Thread for Runnable under PlayN/HTML5: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", runnable)), "toString_0"), this, commonStrings.CONSTRUCTOR);
                local primaryThreadPool = ::PrimaryThreadPool.getInstance_0();
                primaryThreadPool.runTask_1(runnable);
            }
        }
        local thread = ::Thread().jinit_Thread_2(runnable, ::jcall(runnable, "toString_0"));
        this.logUtil.putF_3(::jcall(thread, "toString_0"), this, commonStrings.CONSTRUCTOR);
        return thread;
    }
    

    function start_1(thread) {
        thread.start_0();
    }
}


