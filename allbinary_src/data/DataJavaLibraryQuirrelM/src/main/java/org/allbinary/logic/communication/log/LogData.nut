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

::LogData <- class(::JObject) {
    static jclassname = "LogData";
    static jpackage = "org.allbinary.logic.communication.log";
    static jinterfaces = " ";
    MAX = 0;
    extension = null;
    backupFileExt = null;
    ALLBINARY = null;
    NAME = null;
    DESCRIPTION = null;

    function initFields_LogData() {
        this.MAX = 5000000;
        this.extension = "log";
        this.backupFileExt = (((::AbPathData.getInstance_0().EXTENSION_SEP + "bak") + ::AbPathData.getInstance_0().EXTENSION_SEP) + "txt");
        this.ALLBINARY = "allbinary";
        this.NAME = "LOG_NAME";
        this.DESCRIPTION = "LOG_DESCRIPTION";
    }

    function jinit_LogData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogData();
        return this;
    }
}


