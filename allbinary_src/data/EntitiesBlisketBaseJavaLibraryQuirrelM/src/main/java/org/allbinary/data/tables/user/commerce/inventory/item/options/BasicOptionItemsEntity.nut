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
// package org.allbinary.data.tables.user.commerce.inventory.item.options

::BasicOptionItemsEntity <- class(::AbSqlBean) {
    static jclassname = "BasicOptionItemsEntity";
    static jpackage = "org.allbinary.data.tables.user.commerce.inventory.item.options";
    static jinterfaces = " BasicOptionItemsEntityInterface ";
    logUtil = null;
    basicItemData = null;
    tableName = null;

    function initFields_BasicOptionItemsEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
        this.tableName = "basicoptionitems";
    }
    

    function jinit_BasicOptionItemsEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::InventoryDbInitInfo().jinit_InventoryDbInitInfo_0());
        this.initFields_BasicOptionItemsEntity();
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
    

    function createTableStatement_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE).append_1(this.tableName).append_1(this.sqlStrings.START).append_1(this.basicItemData.ID).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(::BasicOptionItemData.staticGet_OPTION_ONE_TITLE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::BasicOptionItemData.staticGet_DEFAULT_OPTION_ITEM()).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::BasicOptionItemData.staticGet_DEFAULT_OPTION_VALUE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::BasicOptionItemData.staticGet_OPTION_ONE_ONE_ITEM()).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_ONE_VALUE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_TWO_ITEM()).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_TWO_VALUE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_THREE_ITEM()).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_THREE_VALUE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_FOUR_ITEM()).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_FOUR_VALUE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_FIVE_ITEM()).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_FIVE_VALUE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_SIX_ITEM()).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_SIX_VALUE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_SEVEN_ITEM()).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_SEVEN_VALUE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_EIGHT_ITEM()).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_EIGHT_VALUE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_NINE_ITEM()).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::BasicOptionItemData.staticGet_OPTION_ONE_NINE_VALUE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::EntryData.getInstance_0().TIMECREATED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::EntryData.getInstance_0().LASTMODIFIED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.sqlStrings.PRIMARY_KEY).append_1(this.basicItemData.ID).append_1(this.sqlStrings.END);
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
}


