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
// package org.allbinary.graphics.j2me

::GraphicsException <- class(::Exception) {
    static jclassname = "GraphicsException";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ";
    logUtil = null;
    guiLog = null;

    function initFields_GraphicsException() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.guiLog = ::GuiLog.getInstance_0();
    }
    

    // jquirrel overload: String Any String
    function jinit_GraphicsException_3_jo1(msg, obj, method) {
        ::Exception.jinit_Exception_1.call(this, msg);
        this.initFields_GraphicsException();
        try {
            this.guiLog.showDialog_1(msg);
            this.logUtil.put_4(msg, obj, method, this);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    // jquirrel overload: String String String
    function jinit_GraphicsException_3_jo2(msg, className, method) {
        ::Exception.jinit_Exception_1.call(this, msg);
        this.initFields_GraphicsException();
        try {
            this.guiLog.showDialog_1(msg);
            this.logUtil.put_4(msg, className, method, this);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            } else {
                throw jcaught1;
            }
        }
        return this;
    }

    // Quirrel: Java overloads of jinit_GraphicsException_3 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_GraphicsException_3(jarg0, jarg1, jarg2) {
        if (::jquirreloverload([jarg0, jarg1, jarg2], "String Any String")) return this.jinit_GraphicsException_3_jo1(jarg0, jarg1, jarg2);
        return this.jinit_GraphicsException_3_jo2(jarg0, jarg1, jarg2);
    }
}


