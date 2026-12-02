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

::InventoryRequestHelper <- class(::ModifyTable) {
    static jclassname = "InventoryRequestHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    basicItemData = null;
    itemInterface = null;

    function initFields_InventoryRequestHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
        ;
    }
    

    function jinit_InventoryRequestHelper_2(propertiesHashMap, pageContext) {
        ::ModifyTable.jinit_ModifyTable_0.call(this);
        this.initFields_InventoryRequestHelper();
        local inventoryTag = propertiesHashMap.get_1(::AbTagData.staticGet_PARENT());
        local itemView = ::InventoryItemViewParentTagHelper.getInstance_0().getInventoryItemView_1(inventoryTag);
        this.itemInterface = itemView.getItemInterface_0();
        return this;
    }
    

    function insert_0() {
        try {
            local dataMappingInterface = this.getItemInterface_0();
            local values = dataMappingInterface.toVector_0();
            ::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().insert_1(values);
            local success = "Successfully Added Product";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "insert()");
            }
            return success;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to add item to Inventory";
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
            local dataMappingInterface = this.getItemInterface_0();
            local id = dataMappingInterface.getKey_0();
            ::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().deleteWhere_2(this.basicItemData.ID, id);
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Successfully Removed the item with ");
            stringBuffer.append_1(this.basicItemData.ID);
            stringBuffer.append_1("=");
            stringBuffer.append_1(id);
            stringBuffer.append_1(" from to the Inventory table");
            local success = ::jcall(stringBuffer, "toString_0");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, this.tagStrings.DO_START_TAG);
            }
            return success;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Failed to remove item with from Inventory";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.tagStrings.DO_START_TAG, e);
            }
            return error_;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function update_0() {
        try {
            this.delete_0();
            this.insert_0();
            local success = "Item Successfully Updated";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGS)) {
                this.logUtil.putF_3(success, this, "update()");
            }
            return success;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Failed To Update Item";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error_;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function getItemInterface_0() {
        return this.itemInterface;
    }
}


