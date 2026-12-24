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

::JavaHelpUtil <- class(::JObject) {
    static jclassname = "JavaHelpUtil";
    static jpackage = "org.allbinary.logic.java.help";
    static jinterfaces = " ";
    static jclinitstate = [0, "JavaHelpUtil"];
    logUtil = null;
    point = null;
    dimension = null;
    contextSensitiveHelpActionEvent = null;
    commonStrings = null;

    function initFields_JavaHelpUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.point = ::Point().jinit_Point_2(0, 0);
        this.dimension = ::Dimension().jinit_Dimension_2(640, 480);
        this.contextSensitiveHelpActionEvent = ::ActionEvent().jinit_ActionEvent_3(::JLabel().jinit_JLabel_0(), ::ActionEvent.staticGet_ACTION_FIRST(), null);
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    function staticGet_instance() {
        if (::JavaHelpUtil.jclinitstate[0] != 3) {
            ::jclinit(::JavaHelpUtil);
            if (!("JavaHelpUtil.instance" in ::jstatic)) {
                ::jstatic["JavaHelpUtil.instance"] <- null;
                ::jstatic["JavaHelpUtil.instance"] <- ::JavaHelpUtil().jinit_JavaHelpUtil_0();
            }
        }
        return ::jstatic["JavaHelpUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::JavaHelpUtil.jclinitstate[0] != 3) ::jclinit(::JavaHelpUtil);
        ::jstatic["JavaHelpUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::JavaHelpUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::JavaHelpUtil.staticGet_instance();
    }
    

    function jinit_JavaHelpUtil_0() {
        if (::JavaHelpUtil.jclinitstate[0] != 3) ::jclinit(::JavaHelpUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_JavaHelpUtil();
        return this;
    }
    

    // jquirrel overload: String
    function getHelpSet_1_jo1(filePath) {
        try {
            local helpSetURI = ::File().jinit_File_1(filePath).toURI_0();
            local helpSetURL = helpSetURI.toURL_0();
            return this.getHelpSet_1(helpSetURL);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, ::JavaHelpUtil.getInstance_0(), "set", e);
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    // jquirrel overload: URL
    function getHelpSet_1_jo2(url) {
        try {
            return ::HelpSet().jinit_HelpSet_2(null, url);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, ::JavaHelpUtil.getInstance_0(), "set", e);
            return null;
            } else {
                throw jcaught1;
            }
        }
    }

    // Quirrel: Java overloads of getHelpSet_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getHelpSet_1(jarg0) {
        if (::jquirreloverload([jarg0], "String")) return this.getHelpSet_1_jo1(jarg0);
        return this.getHelpSet_1_jo2(jarg0);
    }
    

    function show_1(helpSet) {
        try {
            local helpBroker = helpSet.createHelpBroker_0();
            helpBroker.setLocation_1(this.point);
            helpBroker.setSize_1(this.dimension);
            ::CSH_DisplayHelpFromSource().jinit_CSH_DisplayHelpFromSource_1(helpBroker).actionPerformed_1(this.contextSensitiveHelpActionEvent);
            this.logUtil.putF_3("CSH Action", ::JavaHelpUtil.getInstance_0(), "show");
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, ::JavaHelpUtil.getInstance_0(), "show", e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function main_1(args) {
        if (::JavaHelpUtil.jclinitstate[0] != 3) ::jclinit(::JavaHelpUtil);
        try {
            local javaHelpUtil = ::JavaHelpUtil.getInstance_0();
            javaHelpUtil.show_1(javaHelpUtil.getHelpSet_1("G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"));
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            } else {
                throw jcaught3;
            }
        }
    }
}


