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
// package org.allbinary.data.tables.category

::CategoryEntity <- class(::AbSqlBean) {
    static jclassname = "CategoryEntity";
    static jpackage = "org.allbinary.data.tables.category";
    static jinterfaces = " CategoryEntityInterface ";
    logUtil = null;
    tableName = null;

    function initFields_CategoryEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tableName = "categories";
    }
    

    function jinit_CategoryEntity_1(categoryFactoryInterface) {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::InventoryDbInitInfo().jinit_InventoryDbInitInfo_0());
        this.initFields_CategoryEntity();
        this.setTableName_1(this.tableName);
        return this;
    }
    

    function jinit_CategoryEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::InventoryDbInitInfo().jinit_InventoryDbInitInfo_0());
        this.initFields_CategoryEntity();
        this.setTableName_1(this.tableName);
        return this;
    }
    

    // jquirrel overload: Category
    function insert_1_jo1(category) {
        if (category != null && !::jinstanceof(category, "Category")) return ::AbSqlBean.insert_1.call(this, category);
        try {
            local categoryVector = category.toVector_0();
            local values = ::BasicArrayListD().jinit_BasicArrayListD_0();
            values.add_1(categoryVector.get_1(0));
            values.add_1(categoryVector.get_1(1));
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
            ::AbSqlBean.deleteWhere_2.call(this, ::CategoryData.getInstance_0().NAME, value);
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
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_1(this.tableName);
        stringBuffer.append_1(this.sqlStrings.START);
        stringBuffer.append_1(::CategoryData.getInstance_0().NAME);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::CategoryData.getInstance_0().LEVEL);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append_1(::CategoryData.getInstance_0().NAME);
        stringBuffer.append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
    

    function update_1(updatedValues) {
        ::AbSqlBean.updateWhere_3.call(this, ::CategoryData.getInstance_0().NAME, updatedValues.get_1(::CategoryData.getInstance_0().NAME), updatedValues);
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
    

    // jquirrel overload: BasicArrayList
    function insert_1_jo2(values) {
        ::AbSqlBean.insert_1.call(this, values);
    }

    // Quirrel: Java overloads of insert_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function insert_1(jarg0) {
        if (::jquirreloverload([jarg0], "Category")) return this.insert_1_jo1(jarg0);
        return this.insert_1_jo2(jarg0);
    }
}


