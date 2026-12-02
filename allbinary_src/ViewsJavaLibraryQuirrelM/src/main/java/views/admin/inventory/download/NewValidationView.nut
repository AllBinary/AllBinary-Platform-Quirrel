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

::NewValidationView <- class(::DownloadableInventoryItemView) {
    static jclassname = "NewValidationView";
    static jpackage = "views.admin.inventory.download";
    static jinterfaces = " ValidationComponentInterface ";

    function initFields_NewValidationView() {
    }
    

    function jinit_NewValidationView_1(transformInfoInterface) {
        ::DownloadableInventoryItemView.jinit_DownloadableInventoryItemView_2.call(this, transformInfoInterface, ::StringUtil.getInstance_0().EMPTY_STRING);
        this.initFields_NewValidationView();
        this.itemInterface = ::BasicItem().jinit_BasicItem_0();
        this.downloadableItem = ::DownloadableItem().jinit_DownloadableItem_1(this.itemInterface.getId_0());
        return this;
    }
    

    function isValid_0() {
        try {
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
        return "Error Creating New Downloadable Item";
    }
    

    function getTransformInfoInterface_0() {
        return ::DownloadableInventoryItemView.getTransformInfoInterface_0.call(this);
    }
}


