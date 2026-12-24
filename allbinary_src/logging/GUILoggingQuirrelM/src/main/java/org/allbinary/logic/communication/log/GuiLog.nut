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
// package org.allbinary.logic.communication.log

::GuiLog <- class(::JObject) {
    static jclassname = "GuiLog";
    static jpackage = "org.allbinary.logic.communication.log";
    static jinterfaces = " ";
    static jclinitstate = [0, "GuiLog"];
    logFormatUtil = null;
    commonStrings = null;

    function initFields_GuiLog() {
        this.logFormatUtil = ::LogFormatUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    function staticGet_instance() {
        if (::GuiLog.jclinitstate[0] != 3) {
            ::jclinit(::GuiLog);
            if (!("GuiLog.instance" in ::jstatic)) {
                ::jstatic["GuiLog.instance"] <- null;
                ::jstatic["GuiLog.instance"] <- ::GuiLog().jinit_GuiLog_0();
            }
        }
        return ::jstatic["GuiLog.instance"];
    }
    function staticSet_instance(value) {
        if (::GuiLog.jclinitstate[0] != 3) ::jclinit(::GuiLog);
        ::jstatic["GuiLog.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GuiLog, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GuiLog.staticGet_instance();
    }
    

    function jinit_GuiLog_0() {
        if (::GuiLog.jclinitstate[0] != 3) ::jclinit(::GuiLog);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GuiLog();
        return this;
    }
    

    function showDialog_1(msg) {
        local error_ = ::JDialog().jinit_JDialog_0();
        local size = ::jint(::jcall(msg, "length_0") * 9);
        local x = size;
        if ((x > 550)) {
            x = 550;
        }
        error_.getContentPane_0().setLayout_1(::GridLayout().jinit_GridLayout_2(1, 1));
        if ((size > 255)) {
            local y = 550;
            error_.setSize_2(x, y);
            error_.getContentPane_0().add_1(::JScrollPane().jinit_JScrollPane_1(::JTextArea().jinit_JTextArea_1(msg)));
        } else if ((size > 0)) {
            local y = 50;
            error_.setSize_2(x, y);
            error_.getContentPane_0().add_1(::JScrollPane().jinit_JScrollPane_1(::JLabel().jinit_JLabel_1(msg)));
        }
        error_.show_0();
    }
    

    // jquirrel overload: String Any String
    function put_3(specialMessage, anyType, functionName) {
        return this.put_4(specialMessage, anyType, functionName, null);
    }
    

    // jquirrel overload: String Any String Exception
    function put_4_jo1(specialMessage, anyType, functionName, exception) {
        try {
            local data = this.logFormatUtil.get_4(specialMessage, ::jcall(::jgetclass(anyType), "getName_0"), functionName, exception);
            this.showDialog_1(data);
            ::System.staticGet_out().println_1(data);
            return data;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this, "put", e);
            return "Logging Error";
            } else {
                throw jcaught0;
            }
        }
    }
    

    // jquirrel overload: String String String
    // Quirrel: put_3 (specialMessage, className, functionName) left out: Java overloads with the same arity and the same body as the put_3 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: String String String Exception
    function put_4_jo2(specialMessage, className, functionName, exception) {
        try {
            local data = this.logFormatUtil.get_4(specialMessage, className, functionName, exception);
            this.showDialog_1(data);
            ::System.staticGet_out().println_1(data);
            return data;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            ::PreLogUtil.putOE_4(this.commonStrings.EXCEPTION, this, "put", e);
            return "Logging Error";
            } else {
                throw jcaught1;
            }
        }
    }

    // Quirrel: Java overloads of put_4 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function put_4(jarg0, jarg1, jarg2, jarg3) {
        if (::jquirreloverload([jarg0, jarg1, jarg2, jarg3], "String Any String Exception")) return this.put_4_jo1(jarg0, jarg1, jarg2, jarg3);
        return this.put_4_jo2(jarg0, jarg1, jarg2, jarg3);
    }
}


