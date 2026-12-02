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
// package org.allbinary.data.tables.advertisement.campaign.internal

::AdvertisementCampaignInternalEntity <- class(::AbSqlBean) {
    static jclassname = "AdvertisementCampaignInternalEntity";
    static jpackage = "org.allbinary.data.tables.advertisement.campaign.internal";
    static jinterfaces = " AdvertisementCampaignInternalEntityInterface ";
    logUtil = null;
    tableName = null;

    function initFields_AdvertisementCampaignInternalEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tableName = "adCampaignInternal";
    }
    

    function jinit_AdvertisementCampaignInternalEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_AdvertisementCampaignInternalEntity();
        this.setTableName_1(this.tableName);
        return this;
    }
    

    function delete_1(value) {
        try {
            ::AbSqlBean.deleteWhere_2.call(this, ::StoreFrontData.getInstance_0().NAME, value);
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
    

    function getCampaignsInStore_1(storeName) {
        local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
        keysAndValues.put_2(::StoreFrontData.getInstance_0().NAME, storeName);
        local hashMapVector = ::AbSqlBean.getRows_1.call(this, keysAndValues);
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local size = hashMapVector.size_0();
        for (local index = 0; (index < size); index++) {
            local hashMap = hashMapVector.get_1(index);
            if ((hashMap != null)) {
                vector.add_1(::AdvertisementCampaign().jinit_AdvertisementCampaign_1(hashMap));
            }
        }
        return ::AdvertisementCampaigns().jinit_AdvertisementCampaigns_1(vector);
    }
    

    function get_2(storeName, name) {
        local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
        keysAndValues.put_2(::StoreFrontData.getInstance_0().NAME, storeName);
        keysAndValues.put_2(::AdvertisementCampaignData.getInstance_0().NAME, name);
        local hashMap = ::AbSqlBean.getRow_1.call(this, keysAndValues);
        if ((hashMap != null)) {
            return ::AdvertisementCampaign().jinit_AdvertisementCampaign_1(hashMap);
        } else {
            return null;
        }
    }
    

    function update_1(updatedValues) {
        ::AbSqlBean.updateWhere_3.call(this, ::EntryData.getInstance_0().getInstance_0().ID, updatedValues.get_1(::EntryData.getInstance_0().getInstance_0().ID), updatedValues);
    }
    

    function createTableStatement_0() {
        local entryData = ::EntryData.getInstance_0().getInstance_0();
        local advertisementCampaignData = ::AdvertisementCampaignData.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_1(this.getTableName_0());
        stringBuffer.append_1(this.sqlStrings.START);
        stringBuffer.append_1(entryData.ID).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::StoreFrontData.getInstance_0().NAME).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(advertisementCampaignData.NAME).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(advertisementCampaignData.DESCRIPTION).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(advertisementCampaignData.CONFIG).append_1(this.sqlTypeStrings.BLOB_NOT_NULL).append_1(::TimeData.getInstance_0().START).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::TimeData.getInstance_0().END).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(entryData.TIMECREATED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(entryData.LASTMODIFIED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.sqlStrings.PRIMARY_KEY).append_1(entryData.ID).append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        local returnStr = ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
        return returnStr;
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
    

    function insert_1(values) {
        ::AbSqlBean.insert_1.call(this, values);
    }
}


