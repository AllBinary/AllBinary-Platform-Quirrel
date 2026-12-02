// Generated Code Do Not Modify
// package org.allbinary.thread

::ThreadObjectUtil <- class(::JObject) {
    static jclassname = "ThreadObjectUtil";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";
    NULL_PRIORITY_RUNNABLE = null;

    function initFields_ThreadObjectUtil() {
        this.NULL_PRIORITY_RUNNABLE = ::NullPriorityRunnable().jinit_NullPriorityRunnable_0();
    }

    function jinit_ThreadObjectUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThreadObjectUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("ThreadObjectUtil.instance" in ::jstatic)) {
            ::jstatic["ThreadObjectUtil.instance"] <- null;
            ::jstatic["ThreadObjectUtil.instance"] <- ::ThreadObjectUtil().jinit_ThreadObjectUtil_0();
        }
        return ::jstatic["ThreadObjectUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ThreadObjectUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ThreadObjectUtil.staticGet_instance();
    }
    

    function notifyObject_1(anyType) {
    }
    

    function waitObject_1(anyType) {
    }
    

    function waitObjectFor_2(anyType, delay) {
    }
    

    function processThread_1(runnable) {
        runnable.run_0();
    }
}


