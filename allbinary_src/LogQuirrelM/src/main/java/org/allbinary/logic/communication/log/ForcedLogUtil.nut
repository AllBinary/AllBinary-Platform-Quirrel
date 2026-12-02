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

::ForcedLogUtil <- class(::JObject) {
    static jclassname = "ForcedLogUtil";
    static jpackage = "org.allbinary.logic.communication.log";
    static jinterfaces = " ";

    function initFields_ForcedLogUtil() {
    }

    function jinit_ForcedLogUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ForcedLogUtil();
        return this;
    }
    

    function log_2(message, anyType) {
        try {
            throw ::Exception().jinit_Exception_1(message);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::PreLogUtil.putOE_4(::CommonStrings.getInstance_0().EXCEPTION, anyType, "log", e);
            } else {
                throw jcaught0;
            }
        }
    }
}


