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
// package org.allbinary.business.context.modules.storefronts

::BasicStoreFrontsEntity <- class(::InitSql) {
    static jclassname = "BasicStoreFrontsEntity";
    static jpackage = "org.allbinary.business.context.modules.storefronts";
    static jinterfaces = " ";
    logUtil = null;
    tableName = null;

    function initFields_BasicStoreFrontsEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tableName = "storefronts";
    }
    

    function jinit_BasicStoreFrontsEntity_0() {
        ::InitSql.jinit_InitSql_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_BasicStoreFrontsEntity();
        this.setTable_1(this.tableName);
        return this;
    }
    

    function getStoreFrontInterface_1(name) {
        local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
        keysAndValues.put_2(::StoreFrontData.getInstance_0().NAME, name);
        local storeHashMap = ::InitSql.getRow_1.call(this, keysAndValues);
        if ((storeHashMap == null)) {
            throw ::Exception().jinit_Exception_1(("No Such Store: " + name));
        }
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().FACTORYERROR)) {
            this.logUtil.putF_3(("StoreFront: " + ::jcall(storeHashMap, "toString_0")), this, "getStore()");
        }
        return ::BasicStoreFront().jinit_BasicStoreFront_1(storeHashMap);
    }
}


