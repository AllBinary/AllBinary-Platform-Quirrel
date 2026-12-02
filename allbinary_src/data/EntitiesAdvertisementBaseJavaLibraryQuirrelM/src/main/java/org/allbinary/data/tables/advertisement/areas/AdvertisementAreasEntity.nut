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
// package org.allbinary.data.tables.advertisement.areas

::AdvertisementAreasEntity <- class(::AbSqlBean) {
    static jclassname = "AdvertisementAreasEntity";
    static jpackage = "org.allbinary.data.tables.advertisement.areas";
    static jinterfaces = " AdvertisementAreasEntityInterface ";
    logUtil = null;
    tableName = null;

    function initFields_AdvertisementAreasEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tableName = "advertisements";
    }
    

    function jinit_AdvertisementAreasEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_AdvertisementAreasEntity();
        this.setTableName_1(this.tableName);
        return this;
    }
    

    function delete_1(value) {
        try {
            ::AbSqlBean.deleteWhere_2.call(this, ::EntryData.getInstance_0().ID, value);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, this.commonStrings.delete_);
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function get_1(storeName) {
        local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
        keysAndValues.put_2(::StoreFrontData.getInstance_0().NAME, storeName);
        local hashMapVector = ::AbSqlBean.getRows_1.call(this, keysAndValues);
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local size = hashMapVector.size_0();
        for (local index = 0; (index < size); index++) {
            local hashMap = hashMapVector.get_1(index);
            if ((hashMap != null)) {
                vector.add_1(::AdvertisementArea().jinit_AdvertisementArea_1(hashMap));
            }
        }
        return vector;
    }
    

    function get_2(storeName, advertisementAreaName) {
        local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
        keysAndValues.put_2(::StoreFrontData.getInstance_0().NAME, storeName);
        keysAndValues.put_2(::AdvertisementAreaData.getInstance_0().NAME, advertisementAreaName);
        local hashMap = ::AbSqlBean.getRow_1.call(this, keysAndValues);
        if ((hashMap != null)) {
            return ::AdvertisementArea().jinit_AdvertisementArea_1(hashMap);
        } else {
            return null;
        }
    }
    

    function createTableStatement_0() {
        local advertisementAreaData = ::AdvertisementAreaData.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_1(this.getTableName_0());
        stringBuffer.append_1(this.sqlStrings.START);
        stringBuffer.append_1(advertisementAreaData.NAME).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::StoreFrontData.getInstance_0().NAME).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(advertisementAreaData.DESCRIPTION).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(advertisementAreaData.CONSTRAINTS).append_1(this.sqlTypeStrings.BLOB_NOT_NULL).append_1(::AdvertisementCampaignData.getInstance_0().NAME).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::EntryData.getInstance_0().TIMECREATED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::EntryData.getInstance_0().LASTMODIFIED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.sqlStrings.PRIMARY_KEY).append_1(advertisementAreaData.NAME).append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        local returnStr = ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
        return returnStr;
    }
    

    function update_1(updatedValues) {
        ::AbSqlBean.updateWhere_3.call(this, ::AdvertisementAreaData.getInstance_0().NAME, updatedValues.get_1(::AdvertisementAreaData.getInstance_0().NAME), updatedValues);
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
    

    function insert_1(values) {
        ::AbSqlBean.insert_1.call(this, values);
    }
}


