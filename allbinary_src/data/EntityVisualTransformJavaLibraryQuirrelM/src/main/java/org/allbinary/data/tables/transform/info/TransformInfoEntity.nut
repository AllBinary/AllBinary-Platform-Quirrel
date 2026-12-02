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
// package org.allbinary.data.tables.transform.info

::TransformInfoEntity <- class(::AbSqlBean) {
    static jclassname = "TransformInfoEntity";
    static jpackage = "org.allbinary.data.tables.transform.info";
    static jinterfaces = " TransformInfoEntityInterface ";
    logUtil = null;
    tableName = null;
    abeClientInformation = null;
    transformInfoFactoryInterface = null;
    transformInfoObjectConfigAndManipulatorFactoryInterface = null;
    transformInfoObjectConfigGeneratorFactoryInterface = null;

    function initFields_TransformInfoEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tableName = "transforminfo";
        this.abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_TransformInfoEntity_3(transformInfoObjectConfigGeneratorFactoryInterface, transformInfoObjectConfigAndManipulatorFactoryInterface, transformInfoFactoryInterface) {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_TransformInfoEntity();
        this.setTableName_1(this.tableName);
        this.transformInfoObjectConfigGeneratorFactoryInterface = transformInfoObjectConfigGeneratorFactoryInterface;
        this.transformInfoObjectConfigAndManipulatorFactoryInterface = transformInfoObjectConfigAndManipulatorFactoryInterface;
        this.transformInfoFactoryInterface = transformInfoFactoryInterface;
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
            ::AbSqlBean.deleteWhere_2.call(this, ::TransformInfoData.getInstance_0().NAME, value);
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
    

    function get_3(name, propertiesHashMap, pageContext) {
        local transformInfoData = ::TransformInfoData.getInstance_0();
        local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
        keysAndValues.put_2(transformInfoData.NAME, name);
        local hashMap = ::AbSqlBean.getRow_1.call(this, keysAndValues);
        if ((hashMap != null)) {
            local anyType = hashMap.get_1(transformInfoData.OBJECTCONFIG);
            if ((anyType != null)) {
                local string = anyType;
                hashMap.put_2(transformInfoData.OBJECTCONFIG, ::jnewstring(::Encoder.decode_1(string)));
            }
            local objectData = hashMap.get_1(transformInfoData.DATA);
            if ((objectData != null)) {
                local string = objectData;
                hashMap.put_2(transformInfoData.DATA, ::jnewstring(::Encoder.decode_1(string)));
            }
            return this.transformInfoFactoryInterface.getInstance_3(hashMap, propertiesHashMap, pageContext);
        } else {
            return null;
        }
    }
    

    function getObjectConfigs_1(storeName) {
        local objectConfigVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local objectConfigColumnVector = this.getColumnWhere_3(::TransformInfoData.getInstance_0().OBJECTCONFIG, ::StoreFrontData.getInstance_0().NAME, storeName);
        local size = objectConfigColumnVector.size_0();
        for (local i = 0; (i < size); i++) {
            local objectConfigString = objectConfigColumnVector.get_1(i);
            objectConfigString = ::jnewstring(::Encoder.decode_1(objectConfigString));
            objectConfigVector.add_1(this.transformInfoObjectConfigAndManipulatorFactoryInterface.getInstance_3(this.abeClientInformation, this, ::DomDocumentHelper.create_1(objectConfigString)));
        }
        return objectConfigVector;
    }
    

    function getNames_1(storeName) {
        local viewNameVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local columnVector = this.getColumnWhere_3(::TransformInfoData.getInstance_0().NAME, ::StoreFrontData.getInstance_0().NAME, storeName);
        local size = columnVector.size_0();
        for (local i = 0; (i < size); i++) {
            local viewNameString = columnVector.get_1(i);
            viewNameVector.add_1(viewNameString);
        }
        return viewNameVector;
    }
    

    function createTableStatement_0() {
        local transformInfoData = ::TransformInfoData.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE);
        stringBuffer.append_1(this.tableName);
        stringBuffer.append_1(this.sqlStrings.START);
        stringBuffer.append_1(transformInfoData.NAME);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(::StoreFrontData.getInstance_0().NAME);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(transformInfoData.OBJECTFILENAME);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(transformInfoData.OBJECT);
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(transformInfoData.OBJECTCONFIGFILENAME);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(transformInfoData.OBJECTCONFIG);
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(transformInfoData.TEMPLATEFILENAME);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(transformInfoData.TEMPLATE);
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(transformInfoData.DATAFILENAME);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL);
        stringBuffer.append_1(transformInfoData.DATA);
        stringBuffer.append_1(this.sqlTypeStrings.BLOB_NOT_NULL);
        stringBuffer.append_1(::EntryData.getInstance_0().LASTMODIFIED);
        stringBuffer.append_1(::EntryData.getInstance_0().TIMECREATED);
        stringBuffer.append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL);
        stringBuffer.append_1(this.sqlStrings.PRIMARY_KEY);
        stringBuffer.append_1(transformInfoData.NAME);
        stringBuffer.append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
    

    function update_1(updatedValues) {
        ::AbSqlBean.updateWhere_3.call(this, ::TransformInfoData.getInstance_0().NAME, updatedValues.get_1(::TransformInfoData.getInstance_0().NAME), updatedValues);
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
}


