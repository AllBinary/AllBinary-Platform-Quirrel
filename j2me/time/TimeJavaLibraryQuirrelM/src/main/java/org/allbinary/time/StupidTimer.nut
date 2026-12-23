// Generated Code Do Not Modify
// package org.allbinary.time

::StupidTimer <- class(::JObject) {
    static jclassname = "StupidTimer";
    static jpackage = "org.allbinary.time";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    nullUtil = null;
    threadObjectUtil = null;

    function initFields_StupidTimer() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.nullUtil = ::NullUtil.getInstance_0();
        this.threadObjectUtil = ::ThreadObjectUtil.getInstance_0();
    }

    function jinit_StupidTimer_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StupidTimer();
        return this;
    }
    

    function visitBool_1(visitorInterface) {
        local result = visitorInterface.visit_1(this.nullUtil.NULL_OBJECT);
        local result2 = ::jcall(result, "booleanValue_0");
        return result2;
    }
    

    function visit_2(visitorInterface, timeDelayHelper) {
        local tookTooLong = false;
        local WAITING_FOR = "Waiting for: ";
        ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(WAITING_FOR).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", visitorInterface)), "toString_0"), this, this.commonStrings.VISIT);
        local index = 0;
        while (this.visitBool_1(visitorInterface)) {
            if (((index % 10) == 0)) {
                ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(WAITING_FOR).appendint_1(index), "toString_0"), this, this.commonStrings.VISIT);
            }
            index += (index != 2147483647 ? 1 : -4294967295);
            {
                this.threadObjectUtil.waitObjectFor_2(this, 1800);
            }
            if (timeDelayHelper.isTimeTNT_0()) {
                tookTooLong = true;
                break;
            }
        }
        if (tookTooLong) {
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.VISIT, ::Exception().jinit_Exception_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Took Too Long: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", visitorInterface)), "toString_0")));
        } else {
            ::PreLogUtil.put_3(::jcall(timeDelayHelper, "toString_0"), this, this.commonStrings.VISIT);
        }
    }
    

    function stopWaiting_0() {
        {
            this.threadObjectUtil.notifyObject_1(this);
        }
    }
}


