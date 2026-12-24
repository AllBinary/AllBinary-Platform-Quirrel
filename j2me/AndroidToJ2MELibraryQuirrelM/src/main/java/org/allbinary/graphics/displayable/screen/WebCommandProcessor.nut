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
// package org.allbinary.graphics.displayable.screen

::WebCommandProcessor <- class(::JObject) {
    static jclassname = "WebCommandProcessor";
    static jpackage = "org.allbinary.graphics.displayable.screen";
    static jinterfaces = " ";
    static jclinitstate = [0, "WebCommandProcessor"];
    logUtil = null;
    aboutCommandProcessor = null;
    WEB_VIEW_ACTIVITY = null;
    list = null;

    function initFields_WebCommandProcessor() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.aboutCommandProcessor = ::AboutCommandProcessor.getInstance_0();
        this.WEB_VIEW_ACTIVITY = "org.allbinary.android.activity.WebViewActivity";
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_WebCommandProcessor_0() {
        if (::WebCommandProcessor.jclinitstate[0] != 3) ::jclinit(::WebCommandProcessor);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WebCommandProcessor();
        return this;
    }
    function staticGet_instance() {
        if (::WebCommandProcessor.jclinitstate[0] != 3) {
            ::jclinit(::WebCommandProcessor);
            if (!("WebCommandProcessor.instance" in ::jstatic)) {
                ::jstatic["WebCommandProcessor.instance"] <- null;
                ::jstatic["WebCommandProcessor.instance"] <- ::WebCommandProcessor().jinit_WebCommandProcessor_0();
            }
        }
        return ::jstatic["WebCommandProcessor.instance"];
    }
    function staticSet_instance(value) {
        if (::WebCommandProcessor.jclinitstate[0] != 3) ::jclinit(::WebCommandProcessor);
        ::jstatic["WebCommandProcessor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WebCommandProcessor, ["instance"]);
    }
    

    function getInstance_0() {
        return ::WebCommandProcessor.staticGet_instance();
    }
    

    function process_3(midletCommandListener, command, canvas) {
        try {
            local context = this.aboutCommandProcessor.getContext_0();
            local intent = ::Intent().jinit_Intent_2(context, ::TsUtil.getInstance_0().getClassClassLoader_1(this).loadClass_1(this.WEB_VIEW_ACTIVITY));
            intent.putExtra_2(this.aboutCommandProcessor.URL, this.list.removeAt_1(0));
            intent.setFlags_1(::Intent.staticGet_FLAG_ACTIVITY_NEW_TASK());
            context.startActivity_1(intent);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "ClassNotFoundException")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "process", e);
            } else {
                throw jcaught0;
            }
        }
    }
}


