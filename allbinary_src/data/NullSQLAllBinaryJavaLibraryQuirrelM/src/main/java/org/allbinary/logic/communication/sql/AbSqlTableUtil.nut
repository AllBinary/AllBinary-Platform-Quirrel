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
    TABLE_LABEL = null;
    stringUtil = null;
    commonStrings = null;
    commonSeps = null;
    sqlStrings = null;

    function initFields_AbSqlTableUtil() {
        this.TABLE_LABEL = "Table: ";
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
    

    function backupTable_1(abSqlTable) {
        local tableName = abSqlTable.getTableName_0();
        return ((this.TABLE_LABEL + tableName) + " Backup Failed");
    }
    

    function restoreTable_2(abSqlTable, portion) {
        local tableName = abSqlTable.getTableName_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.TABLE_LABEL);
        stringBuffer.append_1(tableName);
        stringBuffer.append_1(" Restoration Failed");
        return ::jcall(stringBuffer, "toString_0");
    }
}


