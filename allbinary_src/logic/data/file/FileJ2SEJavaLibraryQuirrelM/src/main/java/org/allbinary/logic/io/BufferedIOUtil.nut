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
// package org.allbinary.logic.io

::BufferedIOUtil <- class(::JObject) {
    static jclassname = "BufferedIOUtil";
    static jpackage = "org.allbinary.logic.io";
    static jinterfaces = " ";

    function initFields_BufferedIOUtil() {
    }

    function jinit_BufferedIOUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BufferedIOUtil();
        return this;
    }
    

    function copy_2(backupFile, backupFileBak) {
        local line = ::StringUtil.getInstance_0().EMPTY_STRING;
        local tmpOut = ::BufferedWriter().jinit_BufferedWriter_1(::FileWriter().jinit_FileWriter_1(::AbFileNativeUtil.get_1(backupFileBak)));
        local tmpIn = ::BufferedReader().jinit_BufferedReader_1(::FileReader().jinit_FileReader_1(::AbFileNativeUtil.get_1(backupFile)));
        while (tmpIn.ready_0()) {
            line = tmpIn.readLine_0();
            tmpOut.write_3(line, 0, ::jcall(line, "length_0"));
            tmpOut.newLine_0();
        }
        tmpOut.flush_0();
    }
}


