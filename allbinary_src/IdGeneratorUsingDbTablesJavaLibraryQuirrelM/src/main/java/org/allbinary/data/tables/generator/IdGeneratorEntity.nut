/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.data.tables.generator

::IdGeneratorEntity <- class(::AbSqlBean) {
    static jclassname = "IdGeneratorEntity";
    static jpackage = "org.allbinary.data.tables.generator";
    static jinterfaces = " IdGeneratorEntityInterface ";
    logUtil = null;
    tableName = null;
    tableData = null;
    NAME = null;
    VALUE = null;

    function initFields_IdGeneratorEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tableName = "idgenerator";
        ;
        this.NAME = "NAME";
        this.VALUE = "VALUE";
    }
    

    function jinit_IdGeneratorEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_IdGeneratorEntity();
        this.tableData = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.sqlStrings.CREATE_TABLE).append_1(this.tableName).append_1(this.sqlStrings.START).append_1(this.NAME).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(this.VALUE).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.sqlStrings.PRIMARY_KEY).append_1(this.NAME).append_1(this.sqlStrings.END), "toString_0");
        ::AbSqlBean.setTableName_1.call(this, this.tableName);
        return this;
    }
    

    function get_1(name) {
        local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
        keysAndValues.put_2(this.NAME, name);
        local hashMap = ::AbSqlBean.getRow_1.call(this, keysAndValues);
        if ((::jcall((hashMap.get_1(this.NAME)), "compareTo_1", name) != 0)) {
            throw ::Exception().jinit_Exception_1("results do not match");
        }
        local value = hashMap.get_1(this.VALUE);
        return ::Long.parseLong_1(value);
    }
    

    function insert_1(values) {
        try {
            ::AbSqlBean.insert_1.call(this, values);
            this.logUtil.putF_3(this.commonStrings.SUCCESS, this, this.INSERT);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.FAILURE, this, this.INSERT, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function delete_1(value) {
        try {
            ::AbSqlBean.deleteWhere_2.call(this, this.NAME, value);
            this.logUtil.putF_3(this.commonStrings.SUCCESS, this, this.commonStrings.delete_);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function update_2(name, value) {
        local map = ::StdUtil.getInstance_0().createHashMap_0();
        map.put_2(this.NAME, name);
        map.put_2(this.VALUE, ::jcall(value, "toString_0"));
        this.update_1(map);
    }
    

    function update_1(hashMap) {
        ::AbSqlBean.updateWhere_3.call(this, this.NAME, hashMap.get_1(this.NAME), hashMap);
    }
    

    function createTable_0() {
        local returnStr = ::AbSqlBean.createTable_1.call(this, this.tableData);
        return returnStr;
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
    

    function deleteWhere_2(key, value) {
        ::AbSqlBean.deleteWhere_2.call(this, key, value);
    }
}


