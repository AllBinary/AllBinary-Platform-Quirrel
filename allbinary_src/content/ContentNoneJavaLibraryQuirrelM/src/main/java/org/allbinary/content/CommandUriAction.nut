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

    function initFields_CommandUriAction() {
        this.logUtil = ::LogUtil.getInstance_0();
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
    }
    

    function process_1(command) {
    }
}


