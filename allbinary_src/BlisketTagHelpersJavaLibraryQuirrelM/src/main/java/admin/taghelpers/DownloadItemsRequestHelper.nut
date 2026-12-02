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

::DownloadItemsRequestHelper <- class(::ModifyTable) {
    static jclassname = "DownloadItemsRequestHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    downloadableItem = null;

    function initFields_DownloadItemsRequestHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_DownloadItemsRequestHelper_2(hashMap, pageContext) {
        ::ModifyTable.jinit_ModifyTable_0.call(this);
        this.initFields_DownloadItemsRequestHelper();
        local inventoryTag = hashMap.get_1(::AbTagData.staticGet_PARENT());
        local inventoryItemViewParentTagHelper = ::InventoryItemViewParentTagHelper.getInstance_0();
        local downloadableInventoryItemView = inventoryItemViewParentTagHelper.getDownloadableInventoryItemView_1(inventoryTag);
        this.downloadableItem = downloadableInventoryItemView.getDownloadableItem_0();
        return this;
    }
    

    function insert_0() {
        try {
            local vector = this.downloadableItem.toVector_0();
            ::DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0().insert_1(vector);
            local success = (("Successfully inserted " + this.downloadableItem.getId_0()) + " into downloaditems table");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "insert()");
            }
            return success;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = (("Failed to insert " + this.downloadableItem.getId_0()) + " into downloaditems table");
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
            ::DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0().delete_1(this.downloadableItem.getId_0());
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
            local success = "Update Successful";
            local values = this.downloadableItem.toHashMap_0();
            ::DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0().update_1(values);
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(((this.downloadableItem.getId_0() + ::CommonSeps.getInstance_0().SPACE) + success), this, "update()");
            }
            return success;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = ("Failed to update: " + this.downloadableItem.getId_0());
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


