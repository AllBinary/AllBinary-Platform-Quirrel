// Generated Code Do Not Modify
// package org.allbinary.android

::ToastUtil <- class(::JObject) {
    static jclassname = "ToastUtil";
    static jpackage = "org.allbinary.android";
    static jinterfaces = " ";
    static jclinitstate = [0, "ToastUtil"];
    logUtil = null;

    function initFields_ToastUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_ToastUtil_0() {
        if (::ToastUtil.jclinitstate[0] != 3) ::jclinit(::ToastUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ToastUtil();
        return this;
    }
    function staticGet_instance() {
        if (::ToastUtil.jclinitstate[0] != 3) {
            ::jclinit(::ToastUtil);
            if (!("ToastUtil.instance" in ::jstatic)) {
                ::jstatic["ToastUtil.instance"] <- null;
                ::jstatic["ToastUtil.instance"] <- ::ToastUtil().jinit_ToastUtil_0();
            }
        }
        return ::jstatic["ToastUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ToastUtil.jclinitstate[0] != 3) ::jclinit(::ToastUtil);
        ::jstatic["ToastUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ToastUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ToastUtil.staticGet_instance();
    }
    

    function makeToast_4(view, context, message, time) {
        view.post_1(::ToastUtil_MakeToast().jinit_ToastUtil_MakeToast_3(context, message, time));
    }
}

//A member class instead of a local class using the method parameters since most of the converted languages do not have local classes.
::ToastUtil_MakeToast <- class(::JObject) {
    static jclassname = "ToastUtil_MakeToast";
    static jpackage = "org.allbinary.android";
    static jinterfaces = " Runnable ";
    context = null;
    string = null;
    time = 0;

    function initFields_ToastUtil_MakeToast() {
            ;
            ;
            ;
    }
        

        function jinit_ToastUtil_MakeToast_3(context, string, time) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ToastUtil_MakeToast();
            this.context = context;
            this.string = string;
            this.time = time;
            return this;
        }
        

        function run_0() {
            local logUtil = ::LogUtil.getInstance_0();
            try {
                ::Toast.makeText_3(this.context, this.string, this.time).show_0();
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                local commonStrings = ::CommonStrings.getInstance_0();
                logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                } else {
                    throw jcaught0;
                }
            }
        }
}


