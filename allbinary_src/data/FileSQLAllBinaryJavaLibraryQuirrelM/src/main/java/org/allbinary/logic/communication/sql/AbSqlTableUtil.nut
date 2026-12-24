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
// package org.allbinary.logic.communication.sql

::AbSqlTableUtil <- class(::JObject) {
    static jclassname = "AbSqlTableUtil";
    static jpackage = "org.allbinary.logic.communication.sql";
    static jinterfaces = " ";
    static jclinitstate = [0, "AbSqlTableUtil"];
    logUtil = null;
    EXTENSION = null;
    END = null;
    SAVING_BACKUP_PATH = null;
    FILE_LABEL = null;
    METHOD_RESTORE_TABLE = null;
    METHOD_BACKUP_TABLE = null;
    METHOD_BACKUP_FILE = null;
    METHOD_GET_OUTPUT_STREAM = null;
    TABLE_CREATION_SUCCESS = null;
    DROPPED_SUCCESS = null;
    SAVING = null;
    APPENDING = null;
    TABLE_LABEL = null;
    BACKUP_SUCCESS = null;
    ERROR_CREATING = null;
    TOTAL_LABEL = null;
    SECTION_LABEL = null;
    DASH = null;
    PORTION_RESTORED = null;
    specialCharArray = null;
    NEW_LINE = null;
    stringUtil = null;
    commonStrings = null;
    commonSeps = null;
    sqlStrings = null;

    function initFields_AbSqlTableUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.EXTENSION = ".adb";
        this.END = "')\n";
        this.SAVING_BACKUP_PATH = "Saving Backup: Path: ";
        this.FILE_LABEL = " File: ";
        this.METHOD_RESTORE_TABLE = "restoreTable()";
        this.METHOD_BACKUP_TABLE = "backupTable()";
        this.METHOD_BACKUP_FILE = "backupFile()";
        this.METHOD_GET_OUTPUT_STREAM = "getOutputStream()";
        this.TABLE_CREATION_SUCCESS = "Table Creation Successful: ";
        this.DROPPED_SUCCESS = " Dropped Successfully";
        this.SAVING = "Saving: ";
        this.APPENDING = "Appending: ";
        this.TABLE_LABEL = "Table: ";
        this.BACKUP_SUCCESS = " Backup Success";
        this.ERROR_CREATING = "Error Creating: ";
        this.TOTAL_LABEL = " Total: ";
        this.SECTION_LABEL = " Section: ";
        this.DASH = " - ";
        this.PORTION_RESTORED = " Portion Restored";
        this.specialCharArray = ['\n', '\f', '\r'];
        this.NEW_LINE = "\\n";
        this.stringUtil = ::StringUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.sqlStrings = ::SqlStrings.getInstance_0();
    }

    function jinit_AbSqlTableUtil_0() {
        if (::AbSqlTableUtil.jclinitstate[0] != 3) ::jclinit(::AbSqlTableUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbSqlTableUtil();
        return this;
    }
    function staticGet_instance() {
        if (::AbSqlTableUtil.jclinitstate[0] != 3) {
            ::jclinit(::AbSqlTableUtil);
            if (!("AbSqlTableUtil.instance" in ::jstatic)) {
                ::jstatic["AbSqlTableUtil.instance"] <- null;
                ::jstatic["AbSqlTableUtil.instance"] <- ::AbSqlTableUtil().jinit_AbSqlTableUtil_0();
            }
        }
        return ::jstatic["AbSqlTableUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::AbSqlTableUtil.jclinitstate[0] != 3) ::jclinit(::AbSqlTableUtil);
        ::jstatic["AbSqlTableUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AbSqlTableUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AbSqlTableUtil.staticGet_instance();
    }
    

    function getOutputStream_2(backupPath, tableName) {
        try {
            local fileName = (tableName + this.EXTENSION);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3((this.SAVING + tableName), this, this.METHOD_GET_OUTPUT_STREAM);
            }
            local backupFilePath = ::AbPath().jinit_AbPath_2(backupPath, fileName);
            local backupFile = ::AbFile.createAbFile_1(backupFilePath);
            if (backupFile.exists_0()) {
                this.backupFile_3(backupFilePath, backupPath, tableName);
                backupFile.delete_0();
            }
            backupFile.createNewFile_0();
            local outputStream = ::AbFileOutputStream().jinit_AbFileOutputStream_1(backupFile);
            return outputStream;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4("Create File", this, this.METHOD_GET_OUTPUT_STREAM, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function backupFile_3(path, backupPath, tableName) {
        try {
            local calendar = ::Calendar.getInstance_0();
            local timeLong = calendar.getTimeInMillis_0();
            local time = ::jcall(timeLong, "toString_0");
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            local fileName = (tableName + this.EXTENSION);
            stringBuffer.append_1(backupPath);
            stringBuffer.append_1(::AbPathData.getInstance_0().SEPARATOR);
            stringBuffer.append_1(time);
            local backupAbPath = ::AbPath().jinit_AbPath_1(::jcall(stringBuffer, "toString_0"));
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1(this.SAVING_BACKUP_PATH);
                stringBuffer.append_1(backupAbPath.toFileSystemString_0());
                stringBuffer.append_1(this.FILE_LABEL);
                stringBuffer.append_1(fileName);
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.METHOD_BACKUP_FILE);
            }
            ::Directory.create_1(backupAbPath);
            local backupFileBak = ::AbFile.createAbFile_1(backupAbPath.toFileSystemString_0());
            backupFileBak.createNewFile_0();
            ::FileUtil.getInstance_0().copy_2(path, backupAbPath);
            return true;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.METHOD_BACKUP_FILE, e);
            }
            return false;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function convertNewLines_1(value) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local index = 0;
        local lastIndex = 0;
        while ((index < ::jcall(value, "length_0"))) {
            index = ::jcall(value, "indexOf_2", this.specialCharArray[0], lastIndex);
            if ((index != ::jint(-1))) {
                local nextLine = ::jcall(value, "substring_2", lastIndex, ::jint(index - 1));
                stringBuffer.append_1(nextLine);
                stringBuffer.append_1(this.NEW_LINE);
                lastIndex = ::jint(index + 1);
            } else {
                break;
            }
        }
        if ((lastIndex < ::jcall(value, "length_0"))) {
            stringBuffer.append_1(::jcall(value, "substring_2", lastIndex, ::jcall(value, "length_0")));
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function backupTable_1(abSqlTable) {
        local tableName = abSqlTable.getTableName_0();
        try {
            local count = 0;
            local sqlStatement = (this.sqlStrings.SELECT_ALL_FROM + tableName);
            local path = (::URLGLOBALS.getMainPath_0() + ::PATH_GLOBALS.getInstance_0().BACKUP_PATH);
            if (!::Directory.create_1(::AbPath().jinit_AbPath_1(path))) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    this.logUtil.putF_3((this.ERROR_CREATING + path), this, this.METHOD_BACKUP_TABLE);
                }
            }
            local rset = abSqlTable.executeSQLStatement_1(sqlStatement);
            local rsmd = rset.getMetaData_0();
            local colNum = rsmd.getColumnCount_0();
            local QUERY_START = ::jcall(::StringBuilder().jinit_StringBuilder_0().append_1(this.sqlStrings.INSERT_INTO).append_1(tableName).append_1(this.sqlStrings.VALUES), "toString_0");
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            local outputStream = this.getOutputStream_2(path, tableName);
            while (rset.next_0()) {
                stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
                stringBuffer.append_1(QUERY_START);
                for (local i = 1; (i < colNum); i++) {
                    local value = rset.getString_1(i);
                    stringBuffer.append_1(this.convertNewLines_1(value));
                    stringBuffer.append_1(this.sqlStrings.SINGLE_QUOTE_COMMA_SEP);
                }
                stringBuffer.append_1(rset.getString_1(colNum));
                stringBuffer.append_1(this.END);
                local sqlStatementLine = ::jcall(stringBuffer, "toString_0");
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    this.logUtil.putF_3((this.APPENDING + sqlStatementLine), this, this.METHOD_BACKUP_TABLE);
                }
                outputStream.write_1(::jcall(sqlStatementLine, "getBytes_0"));
            }
            ::StreamUtil.getInstance_0().close_1(outputStream);
            return ((this.TABLE_LABEL + tableName) + this.BACKUP_SUCCESS);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4("Backup Table Failed\nSQL Statement", this, this.METHOD_BACKUP_TABLE, e);
            }
            return ((this.TABLE_LABEL + tableName) + " Backup Failed");
            } else {
                throw jcaught2;
            }
        }
    }
    

    function restoreTable_2(abSqlTable, portion) {
        local tableName = abSqlTable.getTableName_0();
        try {
            local path = (::URLGLOBALS.getMainPath_0() + ::PATH_GLOBALS.getInstance_0().BACKUP_PATH);
            local current = ::jcall(portion.getCurrent_0(), "intValue_0");
            if ((current == 0)) {
                if (::Directory.create_1(::AbPath().jinit_AbPath_1(path))) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                        this.logUtil.putF_3((this.ERROR_CREATING + path), this, this.METHOD_RESTORE_TABLE);
                    }
                }
            }
            local backupFile = ::AbFile.createAbFile_2(path, (tableName + this.EXTENSION));
            local bufferedLineReader = ::BufferedLineReader().jinit_BufferedLineReader_1(backupFile);
            local size = bufferedLineReader.getSize_0();
            local section = (::jldiv(size, ::jcall(portion.getTotal_0(), "intValue_0")) + 1);
            local start = (section * current);
            local end = (start + section);
            if ((end > size)) {
                end = size;
            }
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(this.TOTAL_LABEL);
            stringBuffer.append_1(size);
            stringBuffer.append_1(this.SECTION_LABEL);
            stringBuffer.append_1(start);
            stringBuffer.append_1(this.DASH);
            stringBuffer.append_1(end);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.METHOD_RESTORE_TABLE);
            }
            bufferedLineReader.readUpToLines_1(start);
            local line = this.stringUtil.EMPTY_STRING;
            while (((bufferedLineReader.getCurrent_0() < end) && bufferedLineReader.ready_0())) {
                line = bufferedLineReader.readLine_0();
                if ((::jcall(line, "length_0") > 1)) {
                    abSqlTable.executeSQLStatement_1(line);
                }
            }
            stringBuffer.append_1(this.commonSeps.SPACE);
            stringBuffer.append_1(this.TABLE_LABEL);
            stringBuffer.append_1(tableName);
            stringBuffer.append_1(this.PORTION_RESTORED);
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR)) {
                this.logUtil.put_4("Restore Table Failed\nSQL Statement", this, this.METHOD_RESTORE_TABLE, e);
            }
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(this.TABLE_LABEL);
            stringBuffer.append_1(tableName);
            stringBuffer.append_1(" Restoration Failed");
            return ::jcall(stringBuffer, "toString_0");
            } else {
                throw jcaught3;
            }
        }
    }
}


