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
// package org.allbinary.log

::FileLog <- class(::JObject) {
    static jclassname = "FileLog";
    static jpackage = "org.allbinary.log";
    static jinterfaces = " ";
    static jclinitstate = [0, "FileLog"];

    function initFields_FileLog() {
    }
    function staticGet_stringUtil() {
        if (::FileLog.jclinitstate[0] != 3) {
            ::jclinit(::FileLog);
            if (!("FileLog.stringUtil" in ::jstatic)) {
                ::jstatic["FileLog.stringUtil"] <- null;
                ::jstatic["FileLog.stringUtil"] <- ::StringUtil.getInstance_0();
            }
        }
        return ::jstatic["FileLog.stringUtil"];
    }
    function staticSet_stringUtil(value) {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        ::jstatic["FileLog.stringUtil"] <- value;
        return value;
    };
    function staticGet_logLength() {
        if (!("FileLog.logLength" in ::jstatic)) ::jstatic["FileLog.logLength"] <- 33000000;
        return ::jstatic["FileLog.logLength"];
    }
    function staticSet_logLength(value) {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        ::jstatic["FileLog.logLength"] <- value;
        return value;
    };
    function staticGet_logPath() {
        if (!("FileLog.logPath" in ::jstatic)) ::jstatic["FileLog.logPath"] <- "g:\\log\\";
        return ::jstatic["FileLog.logPath"];
    }
    function staticSet_logPath(value) {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        ::jstatic["FileLog.logPath"] <- value;
        return value;
    };
    function staticGet_extension() {
        if (::FileLog.jclinitstate[0] != 3) {
            ::jclinit(::FileLog);
            if (!("FileLog.extension" in ::jstatic)) {
                ::jstatic["FileLog.extension"] <- null;
                ::jstatic["FileLog.extension"] <- ::jnewstring("dat");
            }
        }
        return ::jstatic["FileLog.extension"];
    }
    function staticSet_extension(value) {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        ::jstatic["FileLog.extension"] <- value;
        return value;
    };
    function staticGet_fileName() {
        if (::FileLog.jclinitstate[0] != 3) {
            ::jclinit(::FileLog);
            if (!("FileLog.fileName" in ::jstatic)) {
                ::jstatic["FileLog.fileName"] <- null;
                ::jstatic["FileLog.fileName"] <- ::jnewstring(("log." + ::FileLog.staticGet_extension()));
            }
        }
        return ::jstatic["FileLog.fileName"];
    }
    function staticSet_fileName(value) {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        ::jstatic["FileLog.fileName"] <- value;
        return value;
    };
    function staticGet_backupFileName() {
        if (::FileLog.jclinitstate[0] != 3) {
            ::jclinit(::FileLog);
            if (!("FileLog.backupFileName" in ::jstatic)) {
                ::jstatic["FileLog.backupFileName"] <- null;
                ::jstatic["FileLog.backupFileName"] <- ::jcall(::FileLog.staticGet_fileName(), "concat_1", ".bak");
            }
        }
        return ::jstatic["FileLog.backupFileName"];
    }
    function staticSet_backupFileName(value) {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        ::jstatic["FileLog.backupFileName"] <- value;
        return value;
    };
    function staticGet_ORG_ALLBINARY() {
        if (!("FileLog.ORG_ALLBINARY" in ::jstatic)) ::jstatic["FileLog.ORG_ALLBINARY"] <- "org.allbinary: ";
        return ::jstatic["FileLog.ORG_ALLBINARY"];
    }
    function staticSet_ORG_ALLBINARY(value) {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        ::jstatic["FileLog.ORG_ALLBINARY"] <- value;
        return value;
    };
    function staticGet_firstTime() {
        if (::FileLog.jclinitstate[0] != 3) {
            ::jclinit(::FileLog);
            if (!("FileLog.firstTime" in ::jstatic)) {
                ::jstatic["FileLog.firstTime"] <- false;
                ::jstatic["FileLog.firstTime"] <- true;
            }
        }
        return ::jstatic["FileLog.firstTime"];
    }
    function staticSet_firstTime(value) {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        ::jstatic["FileLog.firstTime"] <- value;
        return value;
    };
    function staticGet_logFile() {
        if (::FileLog.jclinitstate[0] != 3) {
            ::jclinit(::FileLog);
            if (!("FileLog.logFile" in ::jstatic)) {
                ::jstatic["FileLog.logFile"] <- null;
                ::jstatic["FileLog.logFile"] <- ::File().jinit_File_2(::FileLog.staticGet_logPath(), ::FileLog.staticGet_fileName());
            }
        }
        return ::jstatic["FileLog.logFile"];
    }
    function staticSet_logFile(value) {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        ::jstatic["FileLog.logFile"] <- value;
        return value;
    };
    function staticGet_logFileBak() {
        if (::FileLog.jclinitstate[0] != 3) {
            ::jclinit(::FileLog);
            if (!("FileLog.logFileBak" in ::jstatic)) {
                ::jstatic["FileLog.logFileBak"] <- null;
                ::jstatic["FileLog.logFileBak"] <- null;
            }
        }
        return ::jstatic["FileLog.logFileBak"];
    }
    function staticSet_logFileBak(value) {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        ::jstatic["FileLog.logFileBak"] <- value;
        return value;
    };
    function staticGet_fileOut() {
        if (::FileLog.jclinitstate[0] != 3) {
            ::jclinit(::FileLog);
            if (!("FileLog.fileOut" in ::jstatic)) {
                ::jstatic["FileLog.fileOut"] <- null;
                ::jstatic["FileLog.fileOut"] <- null;
            }
        }
        return ::jstatic["FileLog.fileOut"];
    }
    function staticSet_fileOut(value) {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        ::jstatic["FileLog.fileOut"] <- value;
        return value;
    };
    function staticGet_backupIndex() {
        if (::FileLog.jclinitstate[0] != 3) {
            ::jclinit(::FileLog);
            if (!("FileLog.backupIndex" in ::jstatic)) {
                ::jstatic["FileLog.backupIndex"] <- 0;
                ::jstatic["FileLog.backupIndex"] <- 0;
            }
        }
        return ::jstatic["FileLog.backupIndex"];
    }
    function staticSet_backupIndex(value) {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        ::jstatic["FileLog.backupIndex"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::FileLog, ["stringUtil", "logLength", "logPath", "extension", "fileName", "backupFileName", "ORG_ALLBINARY", "firstTime", "logFile", "logFileBak", "fileOut", "backupIndex"]);
    }
    

    function jinit_FileLog_0() {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FileLog();
        return this;
    }
    

    function createLogFile_0() {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        try {
            ::FileLog.staticSet_logFile(::File().jinit_File_2(::FileLog.staticGet_logPath(), ::FileLog.staticGet_fileName()));
            if (!::FileLog.staticGet_firstTime()) {
                ::FileLog.staticSet_fileOut(::BufferedWriter().jinit_BufferedWriter_1(::FileWriter().jinit_FileWriter_1(::FileLog.staticGet_logFile())));
            } else {
                ::FileLog.staticSet_firstTime(false);
                local raFile = ::RandomAccessFile().jinit_RandomAccessFile_2(::FileLog.staticGet_logFile(), "rw");
                raFile.seek_1(::jcall(raFile, "length_0"));
                ::FileLog.staticSet_fileOut(::BufferedWriter().jinit_BufferedWriter_1(::FileWriter().jinit_FileWriter_1(raFile.getFD_0())));
            }
            local canWrite = ::FileLog.staticGet_logFile().canWrite_0();
            return canWrite;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            ::System.staticGet_out().println_1(("Error Creating Log: " + ::jstr(e)));
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function createLogFileBackup_0() {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        try {
            local stringMaker = ::StringMaker().jinit_StringMaker_0();
            ::FileLog.staticSet_logFileBak(::File().jinit_File_2(::FileLog.staticGet_logPath(), ::jcall(stringMaker.append_1(::FileLog.staticGet_backupFileName()).append_1(::CommonSeps.getInstance_0().PERIOD).appendint_1(::FileLog.staticGet_backupIndex()), "toString_0")));
            while (::FileLog.staticGet_logFileBak().isFile_0()) {
                ::FileLog.staticSet_backupIndex(::jint(::FileLog.staticGet_backupIndex() + 1));
                stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
                ::FileLog.staticSet_logFileBak(::File().jinit_File_2(::FileLog.staticGet_logPath(), ::jcall(stringMaker.append_1(::FileLog.staticGet_backupFileName()).append_1(::CommonSeps.getInstance_0().PERIOD).appendint_1(::FileLog.staticGet_backupIndex()), "toString_0")));
            }
            local line = "";
            local tmpOut = ::BufferedWriter().jinit_BufferedWriter_1(::FileWriter().jinit_FileWriter_1(::FileLog.staticGet_logFileBak()));
            local tmpIn = ::BufferedReader().jinit_BufferedReader_1(::FileReader().jinit_FileReader_1(::FileLog.staticGet_logFile()));
            while (tmpIn.ready_0()) {
                line = tmpIn.readLine_0();
                tmpOut.write_3(line, 0, ::jcall(line, "length_0"));
                tmpOut.newLine_0();
            }
            tmpOut.flush_0();
            tmpOut.close_0();
            tmpIn.close_0();
            ::FileLog.staticGet_logFile().delete_0();
            return true;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            ::System.staticGet_out().println_1(("Error Creating Backup: " + ::jstr(e)));
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    // jquirrel overload: String Any String
    function put_3(specialMessage, anyType, functionName) {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        return ::FileLog.put_4(specialMessage, anyType, functionName, null);
    }
    

    // jquirrel overload: String Any String Throwable
    function put_4_jo1(specialMessage, anyType, functionName, exception) {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        try {
            if ((::FileLog.staticGet_firstTime() == true)) {
                ::FileLog.createLogFileBackup_0();
                if ((::FileLog.createLogFile_0() == false)) {
                    return ::jnewstring("Log File Creation Error");
                }
            }
            local length = ::jcall(::FileLog.staticGet_logFile(), "length_0");
            if ((length > ::FileLog.staticGet_logLength())) {
                if ((!(::FileLog.createLogFileBackup_0()) || (::FileLog.createLogFile_0() == false))) {
                    return ::jnewstring("Couldn't Create a Backup file");
                }
            }
            local className = ::jnewstring(::FileLog.staticGet_stringUtil().NULL_STRING);
            if ((functionName == null)) {
                functionName = ::jnewstring(::FileLog.staticGet_stringUtil().NULL_STRING);
            }
            if ((specialMessage == null)) {
                specialMessage = ::jnewstring(::FileLog.staticGet_stringUtil().NULL_STRING);
            }
            if ((::jcall(::jgetclass(anyType), "getName_0") != null)) {
                className = ::jnewstring(::jcall(::jgetclass(anyType), "getName_0"));
            }
            local message = ::LogFormatUtil.getInstance_0().get_4(className, functionName, specialMessage, exception);
            ::FileLog.staticGet_fileOut().write_3(message, 0, ::jcall(message, "length_0"));
            ::FileLog.staticGet_fileOut().newLine_0();
            ::FileLog.staticGet_fileOut().flush_0();
            return ::jnewstring((::FileLog.staticGet_ORG_ALLBINARY() + message));
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            return ::jnewstring(("Error: " + ::jstr(e)));
            } else {
                throw jcaught2;
            }
        }
    }
    

    // jquirrel overload: String String String
    // Quirrel: put_3 (specialMessage, className, functionName) left out: Java overloads with the same arity and the same body as the put_3 above (Quirrel rejects a duplicate class member)
    

    // jquirrel overload: String String String Exception
    function put_4_jo2(specialMessage, className, functionName, exception) {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        try {
            if ((::FileLog.staticGet_firstTime() == true)) {
                ::FileLog.createLogFileBackup_0();
                if ((::FileLog.createLogFile_0() == false)) {
                    return ::jnewstring("Log File Creation Error");
                }
            }
            local length = ::jcall(::FileLog.staticGet_logFile(), "length_0");
            if ((length > ::FileLog.staticGet_logLength())) {
                if ((!(::FileLog.createLogFileBackup_0()) || (::FileLog.createLogFile_0() == false))) {
                    return ::jnewstring("Couldn't Create a Backup file");
                }
            }
            if ((functionName == null)) {
                functionName = ::jnewstring(::FileLog.staticGet_stringUtil().NULL_STRING);
            }
            if ((specialMessage == null)) {
                specialMessage = ::jnewstring(::FileLog.staticGet_stringUtil().NULL_STRING);
            }
            local message = ::LogFormatUtil.getInstance_0().get_4(className, functionName, specialMessage, exception);
            ::FileLog.staticGet_fileOut().write_3(message, 0, ::jcall(message, "length_0"));
            ::FileLog.staticGet_fileOut().newLine_0();
            ::FileLog.staticGet_fileOut().flush_0();
            return ::jnewstring((::FileLog.staticGet_ORG_ALLBINARY() + message));
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            return ::jnewstring(("Error: " + ::jstr(e)));
            } else {
                throw jcaught3;
            }
        }
    }

    // Quirrel: Java overloads of put_4 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function put_4(jarg0, jarg1, jarg2, jarg3) {
        if (::jquirreloverload([jarg0, jarg1, jarg2, jarg3], "String Any String Throwable")) return this.put_4_jo1(jarg0, jarg1, jarg2, jarg3);
        return this.put_4_jo2(jarg0, jarg1, jarg2, jarg3);
    }
    

    function getFilePath_0() {
        if (::FileLog.jclinitstate[0] != 3) ::jclinit(::FileLog);
        return (::FileLog.staticGet_logPath() + ::FileLog.staticGet_fileName());
    }
}


