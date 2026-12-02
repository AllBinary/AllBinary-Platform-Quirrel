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

::AdminConfigurationRequestHelper <- class(::ModifyTable) {
    static jclassname = "AdminConfigurationRequestHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    request = null;

    function initFields_AdminConfigurationRequestHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_AdminConfigurationRequestHelper_2(hashMap, pageContext) {
        ::ModifyTable.jinit_ModifyTable_0.call(this);
        this.initFields_AdminConfigurationRequestHelper();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
            this.logUtil.putF_3(this.commonStrings.CONSTRUCTOR, this, this.commonStrings.CONSTRUCTOR);
        }
        this.request = pageContext.getRequest_0();
        return this;
    }
    

    function insert_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(this.commonStrings.START, this, "insert()");
            }
            local success = "Successfully inserted AdminConfiguration";
            local adminConfigurationInterface = ::AdminConfiguration().jinit_AdminConfiguration_1(this.request);
            adminConfigurationInterface.write_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "insert()");
            }
            return success;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to created AdminConfiguration";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "insert()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function delete_0() {
        try {
            local success = "Successfully deleted AdminConfiguration";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "delete()");
            }
            return success;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to delete";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "delete()", e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function update_0() {
        try {
            local success = "Updated AdminConfiguration Successful";
            local adminConfigurationInterface = ::AdminConfiguration().jinit_AdminConfiguration_1(this.request);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "update()");
            }
            return success;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed to update";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
}


