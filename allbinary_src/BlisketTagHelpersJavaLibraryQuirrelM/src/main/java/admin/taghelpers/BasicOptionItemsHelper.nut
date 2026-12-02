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

::BasicOptionItemsHelper <- class(::BasicTable) {
    static jclassname = "BasicOptionItemsHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    portion = null;

    function initFields_BasicOptionItemsHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_BasicOptionItemsHelper_2(hashMap, pageContext) {
        ::BasicTable.jinit_BasicTable_0.call(this);
        this.initFields_BasicOptionItemsHelper();
        this.portion = ::Portion().jinit_Portion_1(hashMap);
        return this;
    }
    

    function create_0() {
        try {
            local success = ::BasicOptionItemsEntityFactory.getInstance_0().getBasicOptionItemsEntityInstance_0().createTable_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "create()");
            }
            return success;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to create table";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "create()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function drop_0() {
        try {
            local success = ::BasicOptionItemsEntityFactory.getInstance_0().getBasicOptionItemsEntityInstance_0().dropTable_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, this.commonStrings.DROP);
            }
            return success;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to drop pricing tables";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function restore_0() {
        try {
            local success = "Restore Successful";
            local basicOptionItemsEntity = ::BasicOptionItemsEntityFactory.getInstance_0().getBasicOptionItemsEntityInstance_0();
            local result = ::AbSqlTableUtil.getInstance_0().restoreTable_2(basicOptionItemsEntity, this.portion);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "restore()");
            }
            return result;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to restore backup";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "restore()", e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function backup_0() {
        try {
            local success = "Restore Successful";
            local result = ::AbSqlTableUtil.getInstance_0().backupTable_1(::BasicOptionItemsEntityFactory.getInstance_0().getBasicOptionItemsEntityInstance_0());
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "backup()");
            }
            return result;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            local error_ = "Failed to make backup";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "backup()", e);
            }
            return error_;
            } else {
                throw jcaught3;
            }
        }
    }
}


