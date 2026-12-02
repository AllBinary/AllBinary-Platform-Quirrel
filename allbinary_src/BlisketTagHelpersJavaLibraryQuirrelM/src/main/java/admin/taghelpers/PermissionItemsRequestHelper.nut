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

::PermissionItemsRequestHelper <- class(::ModifyTable) {
    static jclassname = "PermissionItemsRequestHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    basicItemData = null;
    request = null;
    id = null;
    enabled = null;
    number = null;
    who = null;
    what = null;
    type_ = null;
    remoteAddr = null;
    startTime = null;
    endTime = null;
    price = null;
    timeEntered = null;
    lastModified = null;

    function initFields_PermissionItemsRequestHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
        ;
        this.id = null;
        this.enabled = null;
        this.number = null;
        this.who = null;
        this.what = null;
        this.type_ = null;
        this.remoteAddr = null;
        this.startTime = null;
        this.endTime = null;
        this.price = null;
        this.timeEntered = null;
        this.lastModified = null;
    }
    

    function jinit_PermissionItemsRequestHelper_2(hashMap, pageContext) {
        ::ModifyTable.jinit_ModifyTable_0.call(this);
        this.initFields_PermissionItemsRequestHelper();
        this.request = pageContext.getRequest_0();
        this.getFormData_0();
        return this;
    }
    

    function getFormData_0() {
        this.id = this.request.getParameter_1(this.basicItemData.ID);
        this.number = this.request.getParameter_1(this.basicItemData.NUMBER);
        this.enabled = this.request.getParameter_1(::EntryData.getInstance_0().ENABLE);
        this.who = this.request.getParameter_1(::PermissionItemData.staticGet_WHO());
        this.what = this.request.getParameter_1(::PermissionItemData.staticGet_WHAT());
        this.type_ = this.request.getParameter_1(::PermissionItemData.staticGet_TYPE());
        this.remoteAddr = this.request.getParameter_1(::PermissionItemData.staticGet_REMOTE_ADDR());
        this.startTime = this.request.getParameter_1(::PermissionItemData.staticGet_START_TIME());
        this.endTime = this.request.getParameter_1(::PermissionItemData.staticGet_END_TIME());
        this.price = this.request.getParameter_1(this.basicItemData.PRICE);
        this.timeEntered = this.request.getParameter_1(::EntryData.getInstance_0().TIMECREATED);
        this.lastModified = this.request.getParameter_1(::EntryData.getInstance_0().LASTMODIFIED);
    }
    

    function getHashMap_0() {
        local values = ::StdUtil.getInstance_0().createHashMap_0();
        values.put_2(this.basicItemData.ID, this.id);
        values.put_2(this.basicItemData.NUMBER, this.number);
        values.put_2(::EntryData.getInstance_0().ENABLE, this.enabled);
        values.put_2(::PermissionItemData.staticGet_WHO(), this.who);
        values.put_2(::PermissionItemData.staticGet_WHAT(), this.what);
        values.put_2(::PermissionItemData.staticGet_TYPE(), this.type_);
        values.put_2(::PermissionItemData.staticGet_REMOTE_ADDR(), this.remoteAddr);
        values.put_2(::PermissionItemData.staticGet_START_TIME(), this.startTime);
        values.put_2(::PermissionItemData.staticGet_END_TIME(), this.endTime);
        values.put_2(this.basicItemData.PRICE, this.price);
        local calendar = ::Calendar.getInstance_0();
        local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
        values.put_2(::EntryData.getInstance_0().LASTMODIFIED, time);
        return values;
    }
    

    function insert_0() {
        try {
            local calendar = ::Calendar.getInstance_0();
            local time = ::jnewstring(::jcall(calendar.getTimeInMillis_0(), "toString_0"));
            local values = ::BasicArrayListD().jinit_BasicArrayListD_0();
            values.add_1(this.id);
            values.add_1(this.number);
            values.add_1(this.enabled);
            values.add_1(this.who);
            values.add_1(this.what);
            values.add_1(this.type_);
            values.add_1(this.remoteAddr);
            values.add_1(this.startTime);
            values.add_1(this.endTime);
            values.add_1(this.price);
            values.add_1(time);
            values.add_1(time);
            ::PermissionItemsEntityFactory.getInstance_0().getPermissionItemsEntityInstance_0().insert_1(values);
            local success = (("Successfully inserted " + this.id) + " into items table");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "insert()");
            }
            return success;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = (("Failed to insert " + this.id) + " into items table");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "inserts()", e);
            }
            return error_;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function delete_0() {
        try {
            ::PermissionItemsEntityFactory.getInstance_0().getPermissionItemsEntityInstance_0().delete_1(this.id);
            local success = "Successfully deleted";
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
            local success = "Update Pricing Successful";
            local values = this.getHashMap_0();
            ::PermissionItemsEntityFactory.getInstance_0().getPermissionItemsEntityInstance_0().update_1(values);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.id).append_1(::CommonSeps.getInstance_0().SPACE).append_1(success), "toString_0"), this, "update()");
            }
            return success;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = ("Failed to update: " + this.id);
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


