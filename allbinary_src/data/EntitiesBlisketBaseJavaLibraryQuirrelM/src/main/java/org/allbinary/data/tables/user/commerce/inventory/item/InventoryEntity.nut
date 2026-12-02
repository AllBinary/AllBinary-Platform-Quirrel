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
// package org.allbinary.data.tables.user.commerce.inventory.item

::InventoryEntity <- class(::AbSqlBean) {
    static jclassname = "InventoryEntity";
    static jpackage = "org.allbinary.data.tables.user.commerce.inventory.item";
    static jinterfaces = " InventoryEntityInterface ";
    logUtil = null;
    basicItemData = null;
    tableName = null;

    function initFields_InventoryEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
        this.tableName = "basicinventory";
    }
    

    function jinit_InventoryEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::InventoryDbInitInfo().jinit_InventoryDbInitInfo_0());
        this.initFields_InventoryEntity();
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
            ::AbSqlBean.deleteWhere_2.call(this, this.basicItemData.ID, value);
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
    

    function getItems_1(storeFrontInterface) {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
            this.logUtil.putF_3(("Getting Items For: " + ::jcall(storeFrontInterface, "getName_0")), this, "getItems");
        }
        local itemVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
        local itemHashMapVector = ::AbSqlBean.getRows_1.call(this, keysAndValues);
        local size = itemHashMapVector.size_0();
        for (local i = 0; (i < size); i++) {
            local itemHashMap = itemHashMapVector.get_1(i);
            if ((itemHashMap != null)) {
                local category = itemHashMap.get_1(this.basicItemData.CATEGORY);
                if ((!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", category) && ::jcall(category, "startsWith_1", storeFrontInterface.getCategoryPath_0()))) {
                    itemVector.add_1(::BasicItem().jinit_BasicItem_1(itemHashMap));
                }
            }
        }
        return itemVector;
    }
    

    function getItem_1(id) {
        local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
        keysAndValues.put_2(this.basicItemData.ID, id);
        local itemHashMap = ::AbSqlBean.getRow_1.call(this, keysAndValues);
        if ((itemHashMap != null)) {
            return ::BasicItem().jinit_BasicItem_1(itemHashMap);
        } else {
            return null;
        }
    }
    

    function getWeight_1(id) {
        return ::AbSqlBean.getField_3.call(this, this.basicItemData.ID, id, this.basicItemData.WEIGHT);
    }
    

    function createTableStatement_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_1(this.tableName);
        stringBuffer.append_1(this.sqlStrings.START);
        stringBuffer.append_1(this.basicItemData.ID);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.NUMBER);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.INBASKETS);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.WEIGHT);
        stringBuffer.append_1(" VARCHAR(20) NOT NULL,");
        stringBuffer.append_1(::EntryData.getInstance_0().ENABLE);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.NEWORUSED);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.SUMMARY);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.DISTRIBUTOR);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.IDUSEDBYDISTRIBUTOR);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.PRODUCEDBY);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.PRODUCTIONDATE);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.STARTPRODUCTIONDATE);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.DESCRIPTION);
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.KEYWORDS);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.CATEGORY);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.TYPE);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.SMALLIMAGE);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.MEDIUMIMAGE);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.LARGEIMAGE);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::EntryData.getInstance_0().LASTMODIFIED);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(::EntryData.getInstance_0().TIMECREATED);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.PRICE);
        stringBuffer.append_1(" VARCHAR(20) NOT NULL,");
        stringBuffer.append_1(this.basicItemData.COMMENT);
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.CUSTOMS);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.DOWNLOADS);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.GROUPS);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.OPTIONS);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.PERMISSIONS);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(this.basicItemData.SPECIALS);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append_1(this.basicItemData.ID);
        stringBuffer.append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
    

    function update_1(updatedValues) {
        ::AbSqlBean.updateWhere_3.call(this, this.basicItemData.ID, updatedValues.get_1(this.basicItemData.ID), updatedValues);
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
    

    function deleteWhere_2(key, value) {
        ::AbSqlBean.deleteWhere_2.call(this, key, value);
    }
}


