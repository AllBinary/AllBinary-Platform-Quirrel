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
// package org.allbinary.input.automation.log

::FrameLog <- class(::JObject) {
    static jclassname = "FrameLog";
    static jpackage = "org.allbinary.input.automation.log";
    static jinterfaces = " ";
    static jclinitstate = [0, "FrameLog"];
    frame = null;
    infoStringBuffer = null;
    actionsStringBuffer = null;

    function initFields_FrameLog() {
        ;
        this.infoStringBuffer = ::StringMaker().jinit_StringMaker_0();
        this.actionsStringBuffer = ::StringMaker().jinit_StringMaker_0();
    }
    function staticGet_frameBytes() {
        if (::FrameLog.jclinitstate[0] != 3) {
            ::jclinit(::FrameLog);
            if (!("FrameLog.frameBytes" in ::jstatic)) {
                ::jstatic["FrameLog.frameBytes"] <- null;
                ::jstatic["FrameLog.frameBytes"] <- ::jcall(::jnewstring("Frame: "), "getBytes_0");
            }
        }
        return ::jstatic["FrameLog.frameBytes"];
    }
    function staticSet_frameBytes(value) {
        if (::FrameLog.jclinitstate[0] != 3) ::jclinit(::FrameLog);
        ::jstatic["FrameLog.frameBytes"] <- value;
        return value;
    };
    function staticGet_info() {
        if (::FrameLog.jclinitstate[0] != 3) {
            ::jclinit(::FrameLog);
            if (!("FrameLog.info" in ::jstatic)) {
                ::jstatic["FrameLog.info"] <- null;
                ::jstatic["FrameLog.info"] <- ::jcall(::jnewstring("Info: \n"), "getBytes_0");
            }
        }
        return ::jstatic["FrameLog.info"];
    }
    function staticSet_info(value) {
        if (::FrameLog.jclinitstate[0] != 3) ::jclinit(::FrameLog);
        ::jstatic["FrameLog.info"] <- value;
        return value;
    };
    function staticGet_actions() {
        if (::FrameLog.jclinitstate[0] != 3) {
            ::jclinit(::FrameLog);
            if (!("FrameLog.actions" in ::jstatic)) {
                ::jstatic["FrameLog.actions"] <- null;
                ::jstatic["FrameLog.actions"] <- ::jcall(::jnewstring("Actions: \n"), "getBytes_0");
            }
        }
        return ::jstatic["FrameLog.actions"];
    }
    function staticSet_actions(value) {
        if (::FrameLog.jclinitstate[0] != 3) ::jclinit(::FrameLog);
        ::jstatic["FrameLog.actions"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FrameLog, ["frameBytes", "info", "actions"]);
    }
    

    function jinit_FrameLog_1(frame) {
        if (::FrameLog.jclinitstate[0] != 3) ::jclinit(::FrameLog);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FrameLog();
        this.frame = frame;
        return this;
    }
    

    function addInfo_1(infoString) {
        this.infoStringBuffer.append_1(infoString);
    }
    

    function addActions_1(vectorOfStrings) {
        local size = vectorOfStrings.size_0();
        for (local index = 0; (index < size); index++) {
            this.addAction_1(vectorOfStrings.get_1(index));
        }
    }
    

    function addAction_1(action) {
        this.actionsStringBuffer.append_1(action);
        this.actionsStringBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
    }
    

    function write_0() {
        local filePathStringBuffer = ::StringMaker().jinit_StringMaker_0();
        filePathStringBuffer.append_1(::ImageOutputData.staticGet_SAVE_PATH());
        filePathStringBuffer.append_1(::LongUtil.fillIn_1(::jcall(this.frame, "toString_0")));
        filePathStringBuffer.append_1(".txt");
        local filePath = ::jcall(filePathStringBuffer, "toString_0");
        local fileOutputStream = ::FileOutputStream().jinit_FileOutputStream_1(::File().jinit_File_1(filePath));
        fileOutputStream.write_1(::FrameLog.staticGet_frameBytes());
        fileOutputStream.write_1(::jcall(::jcall(this.getFrame_0(), "toString_0"), "getBytes_0"));
        fileOutputStream.write_1('\n');
        fileOutputStream.write_1(::FrameLog.staticGet_info());
        fileOutputStream.write_1(::jcall(::jcall(this.infoStringBuffer, "toString_0"), "getBytes_0"));
        fileOutputStream.write_1('\n');
        fileOutputStream.write_1(::FrameLog.staticGet_actions());
        fileOutputStream.write_1(::jcall(::jcall(this.actionsStringBuffer, "toString_0"), "getBytes_0"));
        fileOutputStream.close_0();
    }
    

    function getFrame_0() {
        return this.frame;
    }
}


