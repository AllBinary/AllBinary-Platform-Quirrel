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
// package admin.taghelpers

::UserHelper <- class(::Table) {
    static jclassname = "UserHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    hashMap = null;
    pageContext = null;
    request = null;
    path = null;
    portion = null;

    function initFields_UserHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_UserHelper_2(hashMap, pageContext) {
        ::Table.jinit_Table_0.call(this);
        this.initFields_UserHelper();
        this.hashMap = hashMap;
        this.pageContext = pageContext;
        this.request = pageContext.getRequest_0();
        this.path = (::URLGLOBALS.getMainPath_0() + ::FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH);
        this.portion = ::Portion().jinit_Portion_1(hashMap);
        return this;
    }
    

    function delete_0() {
        try {
            local requestHashMap = ::RequestParams().jinit_RequestParams_1(this.request).toHashMap_0();
            local userName = ::UserName().jinit_UserName_1(requestHashMap);
            ::UserEntityFactory.getInstance_0().deleteWhere_2(::UserData.staticGet_USERNAME(), userName.get_0());
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Successfully Removed the user with ");
            stringBuffer.append_1(::UserData.staticGet_USERNAME());
            stringBuffer.append_1("=");
            stringBuffer.append_1(userName.get_0());
            stringBuffer.append_1(" from to the user table");
            local success = ::jcall(stringBuffer, "toString_0");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "delete()");
            }
            return success;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = (("Failed to remove user with " + ::UserData.staticGet_USERNAME()) + " from User table");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "delete()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function insert_0() {
        try {
            local userInterface = ::NewUserFactory.getInstance_2(this.request, this.hashMap);
            local enable = this.hashMap.get_1(::EntryData.getInstance_0().ENABLE);
            if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", enable)) {
                userInterface.setEnable_1(enable);
            }
            local values = userInterface.toVector_0();
            ::UserEntityFactory.getInstance_0().insert_1(values);
            local success = "New User Successfully added to the Users Table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "add()");
            }
            return success;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to add User";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "add()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function update_0() {
        try {
            local user = ::NewUserFactory.getInstance_2(this.request, this.hashMap);
            local values = user.toHashMap_0();
            ::UserEntityFactory.getInstance_0().update_2(user.getUserName_0(), values);
            local success = "New User Successfully added to the Users Table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "update()");
            }
            return success;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to add User";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function drop_0() {
        try {
            local success = ::UserEntityFactory.getInstance_0().dropTable_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                this.logUtil.putF_3(success, this, this.commonStrings.DROP);
            }
            return success;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            local error_ = "Failed to drop user table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error_;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function create_0() {
        try {
            local success = ::UserEntityFactory.getInstance_0().createTable_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                this.logUtil.putF_3(success, this, "create()");
            }
            return success;
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            local error_ = "Failed to create user table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "create()", e);
            }
            return error_;
            } else {
                throw jcaught4;
            }
        }
    }
    

    function restore_0() {
        try {
            local success = "Restore Successful";
            local result = ::AbSqlTableUtil.getInstance_0().restoreTable_2(::UserEntityFactory.getInstance_0(), this.portion);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "restore()");
            }
            return result;
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            local error_ = "Failed to restore backup";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "restore()", e);
            }
            return error_;
            } else {
                throw jcaught5;
            }
        }
    }
    

    function backup_0() {
        try {
            local success = "Restore Successful";
            local result = ::AbSqlTableUtil.getInstance_0().backupTable_1(::UserEntityFactory.getInstance_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                this.logUtil.putF_3(success, this, "backup()");
            }
            return result;
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            local error_ = "Failed to make backup";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "backup()", e);
            }
            return error_;
            } else {
                throw jcaught6;
            }
        }
    }
}


