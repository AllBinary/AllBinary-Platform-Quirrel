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
    

    function jinit_GraphicsException_3(msg, obj, method) {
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
    

    function jinit_GraphicsException_3(msg, className, method) {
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
}


