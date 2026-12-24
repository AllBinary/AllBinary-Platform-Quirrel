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
// package org.allbinary.logic.java.help

::JavaHelpSetNotifier <- class(::JObject) {
    static jclassname = "JavaHelpSetNotifier";
    static jpackage = "org.allbinary.logic.java.help";
    static jinterfaces = " ";
    static jclinitstate = [0, "JavaHelpSetNotifier"];

    function initFields_JavaHelpSetNotifier() {
    }
    function staticGet_vector() {
        if (::JavaHelpSetNotifier.jclinitstate[0] != 3) {
            ::jclinit(::JavaHelpSetNotifier);
            if (!("JavaHelpSetNotifier.vector" in ::jstatic)) {
                ::jstatic["JavaHelpSetNotifier.vector"] <- null;
                ::jstatic["JavaHelpSetNotifier.vector"] <- ::BasicArrayListD().jinit_BasicArrayListD_0();
            }
        }
        return ::jstatic["JavaHelpSetNotifier.vector"];
    }
    function staticSet_vector(value) {
        if (::JavaHelpSetNotifier.jclinitstate[0] != 3) ::jclinit(::JavaHelpSetNotifier);
        ::jstatic["JavaHelpSetNotifier.vector"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::JavaHelpSetNotifier, ["vector"]);
    }
    

    function jinit_JavaHelpSetNotifier_0() {
        if (::JavaHelpSetNotifier.jclinitstate[0] != 3) ::jclinit(::JavaHelpSetNotifier);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_JavaHelpSetNotifier();
        return this;
    }
    

    function get_0() {
        return ::JavaHelpSetNotifier.staticGet_vector();
    }
    

    function isNotified_1(helpSet) {
        if (::JavaHelpSetNotifier.jclinitstate[0] != 3) ::jclinit(::JavaHelpSetNotifier);
        local isNotified = false;
        local url = helpSet.getHelpSetURL_0();
        local size = ::JavaHelpSetNotifier.staticGet_vector().size_0();
        local urlArray = ::JavaHelpSetNotifier.staticGet_vector().toArray_0();
        for (local i = 0; (i < size); i++) {
            local nextURL = urlArray[i];
            if ((::jcall(::jcall(url, "toString_0"), "compareTo_1", ::jcall(nextURL, "toString_0")) == 0)) {
                isNotified = true;
            }
        }
        ::JavaHelpSetNotifier.staticGet_vector().add_1(url);
        return isNotified;
    }
}


