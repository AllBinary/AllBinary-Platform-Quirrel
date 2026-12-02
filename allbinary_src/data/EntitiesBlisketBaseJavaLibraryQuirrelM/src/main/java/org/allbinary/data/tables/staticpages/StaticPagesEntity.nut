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
// package org.allbinary.data.tables.staticpages

::StaticPagesEntity <- class(::AbSqlBean) {
    static jclassname = "StaticPagesEntity";
    static jpackage = "org.allbinary.data.tables.staticpages";
    static jinterfaces = " StaticPagesEntityInterface ";
    logUtil = null;
    basicItemData = null;
    TABLENAME = null;

    function initFields_StaticPagesEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
        this.TABLENAME = "staticpages";
    }
    

    function jinit_StaticPagesEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::StaticPagesDbInitInfo().jinit_StaticPagesDbInitInfo_0());
        this.initFields_StaticPagesEntity();
        this.setTableName_1(this.TABLENAME);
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
    

    function getFile_2(store, keywords) {
        local whereHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        whereHashMap.put_2(::StoreFrontData.getInstance_0().NAME, store);
        whereHashMap.put_2(this.basicItemData.KEYWORDS, keywords);
        local file = ::AbSqlBean.getField_2.call(this, whereHashMap, ::SearchData.staticGet_PAGE());
        return file;
    }
    

    function delete_1(keywords) {
        ::AbSqlBean.deleteWhere_2.call(this, this.basicItemData.KEYWORDS, keywords);
    }
    

    function dropTable_0() {
        local returnStr = ::AbSqlBean.dropTable_0.call(this);
        return returnStr;
    }
    

    function update_1(updatedValues) {
        ::AbSqlBean.updateWhere_3.call(this, this.basicItemData.KEYWORDS, updatedValues.get_1(this.basicItemData.KEYWORDS), updatedValues);
    }
    

    function createTableStatement_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE).append_1(this.TABLENAME).append_1(this.sqlStrings.START).append_1(::StoreFrontData.getInstance_0().NAME).append_1(this.sqlTypeStrings.SIXTY_CHAR_COLUMN_NOT_NULL).append_1(this.basicItemData.KEYWORDS).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::SearchData.staticGet_PAGE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(this.sqlStrings.PRIMARY_KEY).append_1(::StoreFrontData.getInstance_0().NAME).append_1(::CommonSeps.getInstance_0().COMMA_SEP).append_1(this.basicItemData.KEYWORDS).append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
}


