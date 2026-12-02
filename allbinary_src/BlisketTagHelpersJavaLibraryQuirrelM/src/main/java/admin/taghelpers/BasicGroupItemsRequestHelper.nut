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

::BasicGroupItemsRequestHelper <- class(::ModifyTable) {
    static jclassname = "BasicGroupItemsRequestHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    basicItemData = null;
    request = null;
    id = null;
    itemOne = null;
    itemTwo = null;
    itemThree = null;
    itemFour = null;
    itemFive = null;
    itemSix = null;
    itemSeven = null;
    itemEight = null;
    itemNine = null;
    itemTen = null;
    timeEntered = null;
    lastModified = null;

    function initFields_BasicGroupItemsRequestHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
        ;
        this.id = null;
        this.itemOne = null;
        this.itemTwo = null;
        this.itemThree = null;
        this.itemFour = null;
        this.itemFive = null;
        this.itemSix = null;
        this.itemSeven = null;
        this.itemEight = null;
        this.itemNine = null;
        this.itemTen = null;
        this.timeEntered = null;
        this.lastModified = null;
    }
    

    function jinit_BasicGroupItemsRequestHelper_2(hashMap, pageContext) {
        ::ModifyTable.jinit_ModifyTable_0.call(this);
        this.initFields_BasicGroupItemsRequestHelper();
        this.request = pageContext.getRequest_0();
        this.getFormData_0();
        return this;
    }
    

    function getFormData_0() {
        this.id = this.request.getParameter_1(this.basicItemData.ID);
        this.itemOne = this.request.getParameter_1(::BasicGroupItemData.staticGet_ITEM_ONE());
        this.itemTwo = this.request.getParameter_1(::BasicGroupItemData.staticGet_ITEM_TWO());
        this.itemThree = this.request.getParameter_1(::BasicGroupItemData.staticGet_ITEM_THREE());
        this.itemFour = this.request.getParameter_1(::BasicGroupItemData.staticGet_ITEM_FOUR());
        this.itemFive = this.request.getParameter_1(::BasicGroupItemData.staticGet_ITEM_FIVE());
        this.itemSix = this.request.getParameter_1(::BasicGroupItemData.staticGet_ITEM_SIX());
        this.itemSeven = this.request.getParameter_1(::BasicGroupItemData.staticGet_ITEM_SEVEN());
        this.itemEight = this.request.getParameter_1(::BasicGroupItemData.staticGet_ITEM_EIGHT());
        this.itemNine = this.request.getParameter_1(::BasicGroupItemData.staticGet_ITEM_NINE());
        this.itemTen = this.request.getParameter_1(::BasicGroupItemData.staticGet_ITEM_TEN());
        this.timeEntered = this.request.getParameter_1(::EntryData.getInstance_0().TIMECREATED);
        this.lastModified = this.request.getParameter_1(::EntryData.getInstance_0().LASTMODIFIED);
    }
    

    function getHashMap_0() {
        local values = ::StdUtil.getInstance_0().createHashMap_0();
        values.put_2(this.basicItemData.ID, this.id);
        values.put_2(::BasicGroupItemData.staticGet_ITEM_ONE(), this.itemOne);
        values.put_2(::BasicGroupItemData.staticGet_ITEM_TWO(), this.itemTwo);
        values.put_2(::BasicGroupItemData.staticGet_ITEM_THREE(), this.itemThree);
        values.put_2(::BasicGroupItemData.staticGet_ITEM_FOUR(), this.itemFour);
        values.put_2(::BasicGroupItemData.staticGet_ITEM_FIVE(), this.itemFive);
        values.put_2(::BasicGroupItemData.staticGet_ITEM_SIX(), this.itemSix);
        values.put_2(::BasicGroupItemData.staticGet_ITEM_SEVEN(), this.itemSeven);
        values.put_2(::BasicGroupItemData.staticGet_ITEM_EIGHT(), this.itemEight);
        values.put_2(::BasicGroupItemData.staticGet_ITEM_NINE(), this.itemNine);
        values.put_2(::BasicGroupItemData.staticGet_ITEM_TEN(), this.itemTen);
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
            values.add_1(this.itemOne);
            values.add_1(this.itemTwo);
            values.add_1(this.itemThree);
            values.add_1(this.itemFour);
            values.add_1(this.itemFive);
            values.add_1(this.itemSix);
            values.add_1(this.itemSeven);
            values.add_1(this.itemEight);
            values.add_1(this.itemNine);
            values.add_1(this.itemTen);
            values.add_1(time);
            values.add_1(time);
            ::BasicGroupItemsEntityFactory.getInstance_0().getBasicGroupItemsEntityInstance_0().insert_1(values);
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
            ::BasicGroupItemsEntityFactory.getInstance_0().getBasicGroupItemsEntityInstance_0().delete_1(this.id);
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
            ::BasicGroupItemsEntityFactory.getInstance_0().getBasicGroupItemsEntityInstance_0().update_1(values);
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


