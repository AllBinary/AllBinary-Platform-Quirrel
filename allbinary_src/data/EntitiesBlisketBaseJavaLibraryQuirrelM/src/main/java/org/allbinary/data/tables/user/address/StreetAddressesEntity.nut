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
// package org.allbinary.data.tables.user.address

::StreetAddressesEntity <- class(::AbSqlBean) {
    static jclassname = "StreetAddressesEntity";
    static jpackage = "org.allbinary.data.tables.user.address";
    static jinterfaces = " StreetAddressesEntityInterface ";
    logUtil = null;
    userName = null;

    function initFields_StreetAddressesEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_StreetAddressesEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_StreetAddressesEntity();
        return this;
    }
    

    function jinit_StreetAddressesEntity_1(userName) {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_StreetAddressesEntity();
        this.userName = userName;
        return this;
    }
    

    function remove_1(index) {
        try {
            local whereHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            whereHashMap.put_2(::UserData.staticGet_USERNAME(), this.userName);
            whereHashMap.put_2(::StreetAddressData.staticGet_ID(), ::jcall(index, "toString_0"));
            ::AbSqlBean.deleteWhere_1.call(this, whereHashMap);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "remove");
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "remove", e);
            }
            } else {
                throw jcaught0;
            }
        }
    }
    

    function add_1(address) {
        this.add_2(address, ::TableDataFactory.getInstance_0().INTEGER_MAX_VALUE_STRING);
    }
    

    function add_2(address, index) {
        try {
            local values = ::BasicArrayListD().jinit_BasicArrayListD_0();
            values.add_1(index);
            values.add_1(this.userName);
            values.add_1(::StringUtil.getInstance_0().EMPTY_STRING);
            values.add_1(::jcall(address, "getName_0"));
            values.add_1(address.getStreet_0());
            values.add_1(address.getCity_0());
            values.add_1(address.getState_0());
            values.add_1(address.getCode_0());
            values.add_1(address.getCountry_0());
            local calendar = ::Calendar.getInstance_0();
            local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
            values.add_1(time);
            ::AbSqlBean.insert_1.call(this, values);
            this.setDefault_1(this.getLastId_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "add");
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "add", e);
            }
            } else {
                throw jcaught1;
            }
        }
    }
    

    function update_1(address) {
        try {
            local addressHashMap = address.toHashMap_0();
            local whereKeyValuePairs = ::StdUtil.getInstance_0().createHashMap_0();
            whereKeyValuePairs.put_2(::StreetAddressData.staticGet_ID(), address.getId_0());
            whereKeyValuePairs.put_2(::UserData.staticGet_USERNAME(), this.userName);
            ::AbSqlBean.updateWhere_2.call(this, whereKeyValuePairs, addressHashMap);
            this.setDefault_1(address.getId_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "update");
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "add", e);
            }
            } else {
                throw jcaught2;
            }
        }
    }
    

    function getLastId_0() {
        return ::AbSqlBean.getLargestIntegerInColumnWhere_3.call(this, ::StreetAddressData.staticGet_ID(), ::UserData.staticGet_USERNAME(), this.userName);
    }
    

    function get_0() {
        try {
            local streetAddressVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local keyAndValue = ::StdUtil.getInstance_0().createHashMap_0();
            keyAndValue.put_2(::UserData.staticGet_USERNAME(), this.userName);
            local addressList = ::AbSqlBean.getRows_1.call(this, keyAndValue);
            local size = addressList.size_0();
            for (local index = 0; (index < size); index++) {
                local addressHashMap = addressList.get_1(index);
                local streetAddress = ::StreetAddress().jinit_StreetAddress_1(addressHashMap);
                if ((streetAddress != null)) {
                    streetAddressVector.add_1(streetAddress);
                }
            }
            return streetAddressVector;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function get_1(index) {
        try {
            local keyAndValue = ::StdUtil.getInstance_0().createHashMap_0();
            keyAndValue.put_2(::UserData.staticGet_USERNAME(), this.userName);
            keyAndValue.put_2(::StreetAddressData.staticGet_ID(), ::jcall(index, "toString_0"));
            local addressHashMap = ::AbSqlBean.getRow_1.call(this, keyAndValue);
            if ((addressHashMap != null)) {
                return ::StreetAddress().jinit_StreetAddress_1(addressHashMap);
            } else {
                return null;
            }
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
            } else {
                throw jcaught4;
            }
        }
    }
    

    function getDefault_0() {
        try {
            local addressHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            local updateKeyAndValue = ::StdUtil.getInstance_0().createHashMap_0();
            updateKeyAndValue.put_2(::StreetAddressData.staticGet_DEFAULT(), ::StreetAddressData.staticGet_DEFAULT());
            updateKeyAndValue.put_2(::UserData.staticGet_USERNAME(), this.userName);
            addressHashMap = ::AbSqlBean.getRow_1.call(this, updateKeyAndValue);
            if ((addressHashMap != null)) {
                local streetAddress = ::StreetAddress().jinit_StreetAddress_1(addressHashMap);
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "getDefault");
                }
                return streetAddress;
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    this.logUtil.putF_3("No Default Address Found", this, "getDefault");
                }
                return null;
            }
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "getDefault", e);
            }
            return null;
            } else {
                throw jcaught5;
            }
        }
    }
    

    function setDefault_1(value) {
        try {
            local updateKeyAndValue = ::StdUtil.getInstance_0().createHashMap_0();
            local whereKeyAndValue = ::StdUtil.getInstance_0().createHashMap_0();
            whereKeyAndValue.put_2(::UserData.staticGet_USERNAME(), this.userName);
            local streetAddress = this.getDefault_0();
            if ((streetAddress != null)) {
                updateKeyAndValue.put_2(::StreetAddressData.staticGet_DEFAULT(), ::StringUtil.getInstance_0().EMPTY_STRING);
                whereKeyAndValue.put_2(::StreetAddressData.staticGet_ID(), streetAddress.getId_0());
                ::AbSqlBean.updateWhere_2.call(this, whereKeyAndValue, updateKeyAndValue);
            }
            whereKeyAndValue.put_2(::StreetAddressData.staticGet_ID(), value);
            updateKeyAndValue.put_2(::StreetAddressData.staticGet_DEFAULT(), ::StreetAddressData.staticGet_DEFAULT());
            ::AbSqlBean.updateWhere_2.call(this, whereKeyAndValue, updateKeyAndValue);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "setDefault");
            }
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "setShippingAddress", e);
            }
            } else {
                throw jcaught6;
            }
        }
    }
    

    function getUserName_0() {
        return this.userName;
    }
    

    function createTableStatement_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE).append_1(this.getTableName_0()).append_1(this.sqlStrings.START).append_1(::StreetAddressData.staticGet_ID()).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append_1(::UserData.staticGet_USERNAME()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::StreetAddressData.staticGet_DEFAULT()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::StreetAddressData.staticGet_NAME()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::StreetAddressData.staticGet_STREET()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::StreetAddressData.staticGet_CITY()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::StreetAddressData.staticGet_STATE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::StreetAddressData.staticGet_CODE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::StreetAddressData.staticGet_COUNTRY()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::EntryData.getInstance_0().TIMECREATED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.sqlStrings.PRIMARY_KEY).append_1(::StreetAddressData.staticGet_ID()).append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
    

    function drop_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
}


