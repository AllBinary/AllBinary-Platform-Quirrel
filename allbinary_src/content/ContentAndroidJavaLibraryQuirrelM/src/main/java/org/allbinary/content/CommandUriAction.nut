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
// package org.allbinary.content

::CommandUriAction <- class(::JObject) {
    static jclassname = "CommandUriAction";
    static jpackage = "org.allbinary.content";
    static jinterfaces = " ";
    static jclinitstate = [0, "CommandUriAction"];
    logUtil = null;
    hashtable = null;

    function initFields_CommandUriAction() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
    }

    function jinit_CommandUriAction_0() {
        if (::CommandUriAction.jclinitstate[0] != 3) ::jclinit(::CommandUriAction);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CommandUriAction();
        return this;
    }
    function staticGet_instance() {
        if (::CommandUriAction.jclinitstate[0] != 3) {
            ::jclinit(::CommandUriAction);
            if (!("CommandUriAction.instance" in ::jstatic)) {
                ::jstatic["CommandUriAction.instance"] <- null;
                ::jstatic["CommandUriAction.instance"] <- ::CommandUriAction().jinit_CommandUriAction_0();
            }
        }
        return ::jstatic["CommandUriAction.instance"];
    }
    function staticSet_instance(value) {
        if (::CommandUriAction.jclinitstate[0] != 3) ::jclinit(::CommandUriAction);
        ::jstatic["CommandUriAction.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CommandUriAction, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CommandUriAction.staticGet_instance();
    }
    

    function add_2(command, url) {
        this.hashtable.put_2(command, url);
    }
    

    function process_1(command) {
        try {
            local intent = this.getIntent_1(command);
            ::ResourceUtil.getInstance_0().getContext_0().startActivity_1(intent);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getIntent_1(command) {
        local url = this.hashtable.get_1(command);
        local uri = ::Uri.parse_1(url);
        local intent = ::Intent().jinit_Intent_2(::Intent.staticGet_ACTION_VIEW(), uri);
        return intent;
    }
}


