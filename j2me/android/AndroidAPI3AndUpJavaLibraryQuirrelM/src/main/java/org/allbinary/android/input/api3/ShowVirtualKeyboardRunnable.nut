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
// package org.allbinary.android.input.api3

::ShowVirtualKeyboardRunnable <- class(::JObject) {
    static jclassname = "ShowVirtualKeyboardRunnable";
    static jpackage = "org.allbinary.android.input.api3";
    static jinterfaces = " Runnable ";
    logUtil = null;
    activity = null;

    function initFields_ShowVirtualKeyboardRunnable() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_ShowVirtualKeyboardRunnable_1(activity) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ShowVirtualKeyboardRunnable();
        this.activity = activity;
        return this;
    }
    

    function run_0() {
        try {
            local inputMethodManager = this.activity.getSystemService_1(::Context.staticGet_INPUT_METHOD_SERVICE());
            local viewCompositeInterface = this.activity;
            if ((viewCompositeInterface == null)) {
                ::ForcedLogUtil.log_2("Activity Null", this);
            }
            local view = viewCompositeInterface.getView_0();
            inputMethodManager.toggleSoftInputFromWindow_3(view.getWindowToken_0(), ::InputMethodManager.staticGet_SHOW_FORCED(), 0);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


