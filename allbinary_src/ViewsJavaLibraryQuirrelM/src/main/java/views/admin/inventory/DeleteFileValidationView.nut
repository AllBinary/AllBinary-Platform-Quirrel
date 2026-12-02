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
// package views.admin.inventory

::DeleteFileValidationView <- class(::InventoryItemView) {
    static jclassname = "DeleteFileValidationView";
    static jpackage = "views.admin.inventory";
    static jinterfaces = " ValidationComponentInterface ";
    id = null;

    function initFields_DeleteFileValidationView() {
        this.id = null;
    }
    

    function jinit_DeleteFileValidationView_1(transformInfoInterface) {
        ::InventoryItemView.jinit_InventoryItemView_2.call(this, transformInfoInterface, ::StringUtil.getInstance_0().EMPTY_STRING);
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
    }
    

    function isValid_0() {
        try {
            if (((this.id == null) || !::StringValidationUtil.getInstance_0().isNumber_1(this.id))) {
                return false;
            }
            this.itemInterface = ::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(this.id);
            if ((this.itemInterface == null)) {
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
        return ::InventoryItemView.getTransformInfoInterface_0.call(this);
    }
}


