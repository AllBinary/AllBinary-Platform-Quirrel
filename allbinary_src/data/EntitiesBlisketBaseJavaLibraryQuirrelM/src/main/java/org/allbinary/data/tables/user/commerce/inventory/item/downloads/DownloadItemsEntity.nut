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
// package org.allbinary.data.tables.user.commerce.inventory.item.downloads

::DownloadItemsEntity <- class(::AbSqlBean) {
    static jclassname = "DownloadItemsEntity";
    static jpackage = "org.allbinary.data.tables.user.commerce.inventory.item.downloads";
    static jinterfaces = " DownloadItemsEntityInterface ";
    logUtil = null;
    basicItemData = null;
    tableName = null;

    function initFields_DownloadItemsEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
        this.tableName = "downloaditems";
    }
    

    function jinit_DownloadItemsEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::InventoryDbInitInfo().jinit_InventoryDbInitInfo_0());
        this.initFields_DownloadItemsEntity();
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
            ::AbSqlBean.deleteWhere_2.call(this, ::DownloadItemData.staticGet_ID(), value);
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
    

    function update_1(updatedValues) {
        ::AbSqlBean.updateWhere_3.call(this, ::DownloadItemData.staticGet_ID(), updatedValues.get_1(::DownloadItemData.staticGet_ID()), updatedValues);
    }
    

    function getForItem_1(id) {
        local returnVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
        keysAndValues.put_2(this.basicItemData.ID, id);
        local vector = ::AbSqlBean.getRows_1.call(this, keysAndValues);
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local hashMap = vector.get_1(index);
            returnVector.add_1(::DownloadableItem().jinit_DownloadableItem_1(hashMap));
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
            this.logUtil.putF_3(("Found: " + ::jstr(size)), this, "getForItem");
        }
        return returnVector;
    }
    

    function getForItem_2(id, downloadItemId) {
        local returnVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
        keysAndValues.put_2(this.basicItemData.ID, id);
        keysAndValues.put_2(::DownloadItemData.staticGet_ID(), downloadItemId);
        local vector = ::AbSqlBean.getRows_1.call(this, keysAndValues);
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local hashMap = vector.get_1(index);
            returnVector.add_1(::DownloadableItem().jinit_DownloadableItem_1(hashMap));
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
            this.logUtil.putF_3(("Found: " + ::jstr(size)), this, "getForItem");
        }
        return returnVector;
    }
    

    function createTableStatement_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE).append_1(this.tableName).append_1(this.sqlStrings.START).append_1(::DownloadItemData.staticGet_ID()).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.basicItemData.ID).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::EntryData.getInstance_0().ENABLE).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::DownloadItemData.staticGet_SPECIAL_NAME()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::DownloadItemData.staticGet_VERSION()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::DownloadItemData.staticGet_CHANGES()).append_1(this.sqlTypeStrings.BLOB_NOT_NULL).append_1(::DownloadItemData.staticGet_SYSTEM()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::DownloadItemData.staticGet_PLATFORM()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::DownloadItemData.staticGet_LICENSE_FILE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::DownloadItemData.staticGet_FILE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::DownloadItemData.staticGet_SIZE()).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::DownloadItemData.staticGet_VALID_TIME()).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::DownloadItemData.staticGet_RETRIES()).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::EntryData.getInstance_0().TIMECREATED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::EntryData.getInstance_0().LASTMODIFIED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.sqlStrings.PRIMARY_KEY).append_1(::DownloadItemData.staticGet_ID()).append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
}


