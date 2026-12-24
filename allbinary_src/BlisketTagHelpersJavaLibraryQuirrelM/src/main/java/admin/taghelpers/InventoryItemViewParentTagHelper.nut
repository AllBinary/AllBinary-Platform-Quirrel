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

::InventoryItemViewParentTagHelper <- class(::JObject) {
    static jclassname = "InventoryItemViewParentTagHelper";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " ";
    static jclinitstate = [0, "InventoryItemViewParentTagHelper"];

    function initFields_InventoryItemViewParentTagHelper() {
    }

    function jinit_InventoryItemViewParentTagHelper_0() {
        if (::InventoryItemViewParentTagHelper.jclinitstate[0] != 3) ::jclinit(::InventoryItemViewParentTagHelper);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InventoryItemViewParentTagHelper();
        return this;
    }
    function staticGet_instance() {
        if (::InventoryItemViewParentTagHelper.jclinitstate[0] != 3) {
            ::jclinit(::InventoryItemViewParentTagHelper);
            if (!("InventoryItemViewParentTagHelper.instance" in ::jstatic)) {
                ::jstatic["InventoryItemViewParentTagHelper.instance"] <- null;
                ::jstatic["InventoryItemViewParentTagHelper.instance"] <- ::InventoryItemViewParentTagHelper().jinit_InventoryItemViewParentTagHelper_0();
            }
        }
        return ::jstatic["InventoryItemViewParentTagHelper.instance"];
    }
    function staticSet_instance(value) {
        if (::InventoryItemViewParentTagHelper.jclinitstate[0] != 3) ::jclinit(::InventoryItemViewParentTagHelper);
        ::jstatic["InventoryItemViewParentTagHelper.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InventoryItemViewParentTagHelper, ["instance"]);
    }
    

    function getInstance_0() {
        return ::InventoryItemViewParentTagHelper.staticGet_instance();
    }
    

    function getInventoryItemView_1(inventoryTag) {
        if ((inventoryTag != null)) {
            this.checkForValidationViewHelper_1(inventoryTag.getHelper_0());
            local validationViewHelper = inventoryTag.getHelper_0();
            local viewObject = validationViewHelper.getViewObject_0();
            if ((viewObject.getTypeId_0() != ::InventoryItemView.staticGet_TYPE_ID())) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Must have ");
                stringBuffer.append_1("InventoryItemView and not: ");
                stringBuffer.append_1(::jcall(::jgetclass(inventoryTag.getHelper_0()), "getName_0"));
                throw ::Exception().jinit_Exception_1(::jcall(stringBuffer, "toString_0"));
            }
            return viewObject;
        } else {
            throw ::Exception().jinit_Exception_1("Must have parent tag.");
        }
    }
    

    function getDownloadableInventoryItemView_1(inventoryTag) {
        if ((inventoryTag != null)) {
            this.checkForValidationViewHelper_1(inventoryTag.getHelper_0());
            local validationViewHelper = inventoryTag.getHelper_0();
            local viewObject = validationViewHelper.getViewObject_0();
            if ((viewObject.getTypeId_0() != ::DownloadableInventoryItemView.staticGet_TYPE_ID())) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Must have ");
                stringBuffer.append_1("DownloadableInventoryItemView and not: ");
                stringBuffer.append_1(::jcall(::jgetclass(inventoryTag.getHelper_0()), "getName_0"));
                throw ::Exception().jinit_Exception_1(::jcall(stringBuffer, "toString_0"));
            }
            return viewObject;
        } else {
            throw ::Exception().jinit_Exception_1("Must have parent tag.");
        }
    }
    

    function getRequestMapInterface_1(inventoryTag) {
        if ((inventoryTag != null)) {
            this.checkForValidationViewHelper_1(inventoryTag.getHelper_0());
            local validationViewHelper = inventoryTag.getHelper_0();
            local viewObject = validationViewHelper.getViewObject_0();
            if (((viewObject.getTypeId_0() != ::InventoryItemView.staticGet_TYPE_ID()) && (viewObject.getTypeId_0() != ::DownloadableInventoryItemView.staticGet_TYPE_ID()))) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Must have ");
                stringBuffer.append_1("specific TYPE_ID and not: ");
                stringBuffer.append_1(::jcall(::jgetclass(inventoryTag.getHelper_0()), "getName_0"));
                throw ::Exception().jinit_Exception_1(::jcall(stringBuffer, "toString_0"));
            }
            return viewObject;
        } else {
            throw ::Exception().jinit_Exception_1("Must have parent tag.");
        }
    }
    

    function checkForValidationViewHelper_1(helperObject) {
        if (!(::jinstanceof(helperObject, "ValidationViewHelper"))) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Must have ");
            stringBuffer.append_1("ValidationViewHelper");
            stringBuffer.append_1("and not: ");
            stringBuffer.append_1(::jcall(::jgetclass(helperObject), "getName_0"));
            throw ::Exception().jinit_Exception_1(::jcall(stringBuffer, "toString_0"));
        }
    }
}


