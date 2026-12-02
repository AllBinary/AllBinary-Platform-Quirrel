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
// package org.allbinary.data.tables.user

::UserEntity <- class(::AbSqlBean) {
    static jclassname = "UserEntity";
    static jpackage = "org.allbinary.data.tables.user";
    static jinterfaces = " UserEntityInterface ";
    logUtil = null;
    tableName = null;
    COMMAND_SUCCESS_FOR_USER = null;
    PASSWORD_LABEL = null;
    EQUALS = null;
    COMMAND_SUCCESS_BUT_LOGIN_FAILED = null;
    INVALID_PASSWORD_LABEL = null;
    NOT_EQUAL = null;
    END_QUOTES = null;

    function initFields_UserEntity() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tableName = "user";
        this.COMMAND_SUCCESS_FOR_USER = "Command Success for user: ";
        this.PASSWORD_LABEL = " Password: ";
        this.EQUALS = "==";
        this.COMMAND_SUCCESS_BUT_LOGIN_FAILED = "Command Success but login failed for user: ";
        this.INVALID_PASSWORD_LABEL = " Password: \n\"";
        this.NOT_EQUAL = "\"!=\"";
        this.END_QUOTES = ::CommonSeps.getInstance_0().QUOTE;
    }
    

    function jinit_UserEntity_0() {
        ::AbSqlBean.jinit_AbSqlBean_1.call(this, ::UserDbInitInfo().jinit_UserDbInitInfo_0());
        this.initFields_UserEntity();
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
    

    function getAdministrators_0() {
        return this.getUsersWithRole_1(::UserRoleFactory.getInstance_0().ADMINISTRATOR);
    }
    

    function getStoreManagers_1(storeFrontInterface) {
        local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
        local usersVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        keysAndValues.put_2(::jcall(::UserRoleData.staticGet_NAME(), "toString_0"), ::jcall(::UserRoleFactory.getInstance_0().STOREMANAGER, "toString_0"));
        keysAndValues.put_2(::UserData.staticGet_PERMISSIONS(), ::jcall(storeFrontInterface, "getName_0"));
        local usersHashMapVector = ::AbSqlBean.getRows_1.call(this, keysAndValues);
        local size = usersHashMapVector.size_0();
        for (local i = 0; (i < size); i++) {
            local userHashMap = usersHashMapVector.get_1(i);
            if ((userHashMap != null)) {
                usersVector.add_1(::User().jinit_User_1(userHashMap));
            }
        }
        return usersVector;
    }
    

    function getCustomers_0() {
        return this.getUsersWithRole_1(::UserRoleFactory.getInstance_0().CUSTOMER);
    }
    

    function getUsersWithRole_1(userRole) {
        local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
        local usersVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        keysAndValues.put_2(::jcall(::UserRoleData.staticGet_NAME(), "toString_0"), ::jcall(userRole, "toString_0"));
        local usersHashMapVector = ::AbSqlBean.getRows_1.call(this, keysAndValues);
        local size = usersHashMapVector.size_0();
        for (local index = 0; (index < size); index++) {
            local userHashMap = usersHashMapVector.get_1(index);
            if ((userHashMap != null)) {
                usersVector.add_1(::User().jinit_User_1(userHashMap));
            }
        }
        return usersVector;
    }
    

    function getUsers_1(storeFrontInterface) {
        local keysAndValues = ::StdUtil.getInstance_0().createHashMap_0();
        local usersVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        keysAndValues.put_2(::StoreFrontData.getInstance_0().NAME, ::jcall(storeFrontInterface, "getName_0"));
        local usersHashMapVector = ::AbSqlBean.getRows_1.call(this, keysAndValues);
        local size = usersHashMapVector.size_0();
        for (local index = 0; (index < size); index++) {
            local userHashMap = usersHashMapVector.get_1(index);
            if ((userHashMap != null)) {
                usersVector.add_1(::User().jinit_User_1(userHashMap));
            }
        }
        return usersVector;
    }
    

    function getUser_1(userName) {
        local row = ::StdUtil.getInstance_0().createHashMap_0();
        row.put_2(::UserData.staticGet_USERNAME(), userName);
        local userHashMap = ::AbSqlBean.getRow_1.call(this, row);
        if ((userHashMap != null)) {
            return ::CreateUserFactory.getInstance_1(userHashMap);
        } else {
            return null;
        }
    }
    

    function deleteWhere_2(key, value) {
        try {
            ::AbSqlBean.deleteWhere_2.call(this, key, value);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.putF_3(this.commonStrings.SUCCESS, this, "deleteWhere");
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "deleteWhere", e);
            }
            } else {
                throw jcaught1;
            }
        }
    }
    

    function login_2(userName, password) {
        try {
            local isUserNameAndPasswordCorrect = 0;
            local result = ::AbSqlBean.getField_3.call(this, ::UserData.staticGet_USERNAME(), userName, ::UserData.staticGet_PASSWORD());
            local encryption = ::AbSqlBean.getField_3.call(this, ::UserData.staticGet_USERNAME(), userName, ::EntryData.getInstance_0().ENCRYPTION);
            if (((encryption != null) && (::jcall(encryption, "compareTo_1", this.stringUtil.EMPTY_STRING) != 0))) {
                isUserNameAndPasswordCorrect = ::jcall(result, "compareTo_1", ::SuperCrypt().jinit_SuperCrypt_1(::jcall(encryption, "intValue_0")).encrypt_1(password));
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    this.logUtil.putF_3((("Command Success but login failed for user: " + userName) + " because user did not exist"), this, "login");
                }
                return ::GLOBALS2.staticGet_LOGINFAILED();
            }
            if ((isUserNameAndPasswordCorrect == 0)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1(this.COMMAND_SUCCESS_FOR_USER);
                    stringBuffer.append_1(userName);
                    stringBuffer.append_1(this.PASSWORD_LABEL);
                    stringBuffer.append_1(password);
                    stringBuffer.append_1(this.EQUALS);
                    stringBuffer.append_1(result);
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "login");
                }
                return ::GLOBALS2.staticGet_LOGINSUCCESS();
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1(this.COMMAND_SUCCESS_BUT_LOGIN_FAILED);
                    stringBuffer.append_1(userName);
                    stringBuffer.append_1(this.INVALID_PASSWORD_LABEL);
                    stringBuffer.append_1(::SuperCrypt().jinit_SuperCrypt_1(::jcall(encryption, "intValue_0")).encrypt_1(password));
                    stringBuffer.append_1(this.NOT_EQUAL);
                    stringBuffer.append_1(result);
                    stringBuffer.append_1(this.END_QUOTES);
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, "login");
                }
                return ::GLOBALS2.staticGet_LOGINFAILED();
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLLOGGING)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "login", e);
            }
            return "Error";
            } else {
                throw jcaught2;
            }
        }
    }
    

    function update_2(userName, updatedValues) {
        ::AbSqlBean.updateWhere_3.call(this, ::UserData.staticGet_USERNAME(), userName, updatedValues);
    }
    

    function dropTables_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
    

    function createTableStatement_0() {
        local entryData = ::EntryData.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.sqlStrings.CREATE_TABLE).append_1(this.tableName).append_1(this.sqlStrings.START).append_1(::UserData.staticGet_USERNAME()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::UserData.staticGet_PREFIXNAME()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::UserData.staticGet_FIRSTNAME()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::UserData.staticGet_LASTNAME()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::UserData.staticGet_MIDDLENAME()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::UserData.staticGet_SUFFIXNAME()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::UserData.staticGet_COMPANY()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::UserData.staticGet_POSITIONATCOMPANY()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::UserData.staticGet_MAINEMAIL()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::UserData.staticGet_SECONDARYEMAIL()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::UserData.staticGet_HOMEPHONE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::UserData.staticGet_CELLPHONE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::UserData.staticGet_WORKPHONE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::UserData.staticGet_OTHERCONTACT()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::UserData.staticGet_ELECTRONICDEVICE()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::UserData.staticGet_FAX()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::jcall(::UserRoleData.staticGet_NAME(), "toString_0")).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(::UserData.staticGet_CONFIGURATION()).append_1(this.sqlTypeStrings.BLOB_NOT_NULL).append_1(::UserData.staticGet_PERMISSIONS()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(entryData.ENCRYPTION).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(::UserData.staticGet_SECRET()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(::UserData.staticGet_PASSWORD()).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN_NOT_NULL).append_1(entryData.ENABLE).append_1(this.sqlTypeStrings.MAX_CHAR_COLUMN).append_1(entryData.TIMECREATED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(entryData.LASTMODIFIED).append_1(this.sqlTypeStrings.MAX_BIG_INT_UNSIGNED_NOT_NULL).append_1(this.sqlStrings.PRIMARY_KEY).append_1(::UserData.staticGet_USERNAME()).append_1(this.sqlStrings.END);
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function createTable_0() {
        return ::AbSqlBean.createTable_1.call(this, this.createTableStatement_0());
    }
    

    function dropTable_0() {
        return ::AbSqlBean.dropTable_0.call(this);
    }
}


