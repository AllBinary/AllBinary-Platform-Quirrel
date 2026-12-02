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
// package org.allbinary.data.tables.context.module.storefronts

::StoreFrontsEntity <- class(::AbSqlBean) {
    static jclassname = "StoreFrontsEntity";
    static jpackage = "org.allbinary.data.tables.context.module.storefronts";
    static jinterfaces = " StoreFrontsEntityInterface ";
    logUtil = null;
    tableName = null;

    function initFields_StoreFrontsEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tableName = "storefronts";
    }
    

    function jinit_StoreFrontsEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_StoreFrontsEntity();
        this.setTableName_1(this.tableName);
        return this;
    }
    

    function insert_1(values) {
        try {
            ::AbSqlBean.insert_1.call(this, values);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, this.INSERT);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.INSERT, e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function delete_1(value) {
        try {
            ::AbSqlBean.deleteWhere_2.call(this, ::StoreFrontData.getInstance_0().NAME, value);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, this.commonStrings.delete_);
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
            }
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getStoreFrontInterface_1(name) {
        local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
        keysAndValues.put_2(::StoreFrontData.getInstance_0().NAME, name);
        local storeHashMap = ::AbSqlBean.getRow_1.call(this, keysAndValues);
        if ((storeHashMap != null)) {
            return ::StoreFront().jinit_StoreFront_1(storeHashMap);
        } else {
            return ::StoreFront().jinit_StoreFront_0();
        }
    }
    

    function getStoreFrontNames_0() {
        local storeFrontNames = ::AbSqlBean.getColumn_1.call(this, ::StoreFrontData.getInstance_0().NAME);
        return storeFrontNames;
    }
    

    function update_1(updatedValues) {
        ::AbSqlBean.updateWhere_3.call(this, ::StoreFrontData.getInstance_0().NAME, updatedValues.get_1(::StoreFrontData.getInstance_0().NAME), updatedValues);
    }
    

    function createTableStatement_0() {
        local storeFrontData = ::StoreFrontData.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_1(this.tableName);
        stringBuffer.append_1(this.sqlStrings.START);
        stringBuffer.append_1(storeFrontData.NAME);
        stringBuffer.append_1(this.sqlTypeStrings.SIXTY_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.HOMEHOSTNAME);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.HOMEHOSTNAMEPATH);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.HOSTNAME);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.HOSTNAMEPATH);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.TESTHOMEHOSTNAME);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.TESTHOMEHOSTNAMEPATH);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.TESTHOSTNAME);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.TESTHOSTNAMEPATH);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.IMAGEPATH);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.STATICPATH);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.CATEGORYPATH);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.INVENTORYCONTROL);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.CONFIGURATION);
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(storeFrontData.SUBSTORES);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.TAGLOCATION);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.PACKAGELOCATION);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.FTP);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.FTPPATH);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.FTPUSERNAME);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.FTPPASSWORD);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.TESTFTP);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.TESTFTPPATH);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.TESTFTPUSERNAME);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(storeFrontData.TESTFTPPASSWORD);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::EntryData.getInstance_0().TIMECREATED);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(::EntryData.getInstance_0().getInstance_0().LASTMODIFIED);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append_1(storeFrontData.NAME);
        stringBuffer.append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
}


