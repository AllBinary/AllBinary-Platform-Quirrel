// Generated Code Do Not Modify
// package org.allbinary.thread

::ThreadObjectUtil <- class(::JObject) {
    static jclassname = "ThreadObjectUtil";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";
    static jclinitstate = [0, "ThreadObjectUtil"];
    NULL_PRIORITY_RUNNABLE = null;

    function initFields_ThreadObjectUtil() {
        this.NULL_PRIORITY_RUNNABLE = ::NullPriorityRunnable().jinit_NullPriorityRunnable_0();
    }

    function jinit_ThreadObjectUtil_0() {
        if (::ThreadObjectUtil.jclinitstate[0] != 3) ::jclinit(::ThreadObjectUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThreadObjectUtil();
        return this;
    }
    function staticGet_instance() {
        if (::ThreadObjectUtil.jclinitstate[0] != 3) {
            ::jclinit(::ThreadObjectUtil);
            if (!("ThreadObjectUtil.instance" in ::jstatic)) {
                ::jstatic["ThreadObjectUtil.instance"] <- null;
                ::jstatic["ThreadObjectUtil.instance"] <- ::ThreadObjectUtil().jinit_ThreadObjectUtil_0();
            }
        }
        return ::jstatic["ThreadObjectUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ThreadObjectUtil.jclinitstate[0] != 3) ::jclinit(::ThreadObjectUtil);
        ::jstatic["ThreadObjectUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ThreadObjectUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ThreadObjectUtil.staticGet_instance();
    }
    

    function notifyObject_1(anyType) {
        anyType.notify_0();
    }
    

    function waitObject_1(anyType) {
        anyType.wait_0();
    }
    

    function waitObjectFor_2(anyType, delay) {
        ::TsUtil.getInstance_0().waitFor_2(anyType, delay);
    }
    

    function processThread_1(runnable) {
        local thread = ::Thread().jinit_Thread_1(runnable);
        thread.start_0();
    }
}


