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

::EditValidationView <- class(::DownloadableInventoryItemView) {
    static jclassname = "EditValidationView";
    static jpackage = "views.admin.inventory.download";
    static jinterfaces = " ValidationComponentInterface ";
    downloadItemId = null;

    function initFields_EditValidationView() {
        this.downloadItemId = null;
    }
    

    function jinit_EditValidationView_1(transformInfoInterface) {
        ::DownloadableInventoryItemView.jinit_DownloadableInventoryItemView_2.call(this, transformInfoInterface, ::StringUtil.getInstance_0().EMPTY_STRING);
        this.initFields_EditValidationView();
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
        if (((this.id == null) || !::StringValidationUtil.getInstance_0().isNumber_1(this.id))) {
            return false;
        }
        this.itemInterface = ::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(this.id);
        if ((this.itemInterface == null)) {
            return false;
        }
        local downloadable = ::Integer.parseInt_1(this.itemInterface.getDownloads_0());
        if ((downloadable != 0)) {
            local downloadItemsEntity = ::DownloadItemsEntityFactory.getInstance_0().getDownloadItemsEntityInstance_0();
            local vector = downloadItemsEntity.getForItem_2(this.id, this.downloadItemId);
            if ((vector.size_0() != 1)) {
                return false;
            }
            this.downloadableItem = vector.get_1(0);
        } else {
            return false;
        }
        return true;
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
    

    function validationInfo_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        if (((this.id == null) || !::StringValidationUtil.getInstance_0().isNumber_1(this.id))) {
            stringBuffer.append_1("Id is not valid.<br />");
        }
        if ((::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(this.id) == null)) {
            stringBuffer.append_1("Item does not exist.<br />");
        }
        local downloadable = ::Integer.parseInt_1(this.itemInterface.getDownloads_0());
        if ((downloadable != 0)) {
            if ((this.downloadableItem == null)) {
                stringBuffer.append_1("DownloadableItem does not exist for item.<br />");
            }
        } else {
            stringBuffer.append_1("Item should not have DownloadableItem.<br />");
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getTransformInfoInterface_0() {
        return ::DownloadableInventoryItemView.getTransformInfoInterface_0.call(this);
    }
}


