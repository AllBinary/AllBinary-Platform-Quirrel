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
// package views.admin.inventory.download

::DeleteFileValidationView <- class(::DownloadableInventoryItemView) {
    static jclassname = "DeleteFileValidationView";
    static jpackage = "views.admin.inventory.download";
    static jinterfaces = " ValidationComponentInterface ";
    downloadItemId = null;

    function initFields_DeleteFileValidationView() {
        this.downloadItemId = null;
    }
    

    function jinit_DeleteFileValidationView_1(transformInfoInterface) {
        ::DownloadableInventoryItemView.jinit_DownloadableInventoryItemView_2.call(this, transformInfoInterface, ::StringUtil.getInstance_0().EMPTY_STRING);
        this.initFields_DeleteFileValidationView();
        this.getFormData_0();
        return this;
    }
    

    function getFormData_0() {
        local hashMap = ::RequestParams().jinit_RequestParams_1(this.request).toHashMap_0();
        if ((hashMap == null)) {
            throw ::Exception().jinit_Exception_1("No Request Params Found");
        }
        this.id = hashMap.get_1(this.basicItemData.ID);
        this.downloadItemId = hashMap.get_1(::DownloadItemData.staticGet_ID());
    }
    

    function isValid_0() {
        try {
            if (((this.id == null) || !::StringValidationUtil.getInstance_0().isNumber_1(this.id))) {
                return false;
            }
            local inventoryEntity = ::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0();
            this.itemInterface = inventoryEntity.getItem_1(this.id);
            if ((this.itemInterface == null)) {
                return false;
            }
            local downloadItemsEntity = ::DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0();
            local vector = downloadItemsEntity.getForItem_2(this.id, this.downloadItemId);
            if ((vector.size_0() != 1)) {
                return false;
            }
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function validationInfo_0() {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            if (((this.id == null) || !::StringValidationUtil.getInstance_0().isNumber_1(this.id))) {
                stringBuffer.append_1("Id is not valid.<br />");
            }
            if ((::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(this.id) == null)) {
                stringBuffer.append_1("Item does not exist.<br />");
            }
            local downloadItemsEntity = ::DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0();
            local vector = downloadItemsEntity.getForItem_2(this.id, this.downloadItemId);
            if ((vector.size_0() == 0)) {
                stringBuffer.append_1("DownloadItem does not exist.<br />");
            }
            if ((vector.size_0() > 1)) {
                stringBuffer.append_1("To Many DownloadItems exist.<br />");
            }
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            return "Unkown Validation Error.<br />";
            } else {
                throw jcaught1;
            }
        }
    }
    

    function getTransformInfoInterface_0() {
        return ::DownloadableInventoryItemView.getTransformInfoInterface_0.call(this);
    }
}


