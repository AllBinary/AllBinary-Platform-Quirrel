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

::UpdateFileValidationView <- class(::InventoryItemView) {
    static jclassname = "UpdateFileValidationView";
    static jpackage = "views.admin.inventory";
    static jinterfaces = " ValidationComponentInterface ";
    static jclinitstate = [0, "UpdateFileValidationView"];
    logUtil = null;

    function initFields_UpdateFileValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_UPDATEPRODUCT() {
        if (::UpdateFileValidationView.jclinitstate[0] != 3) {
            ::jclinit(::UpdateFileValidationView);
            if (!("UpdateFileValidationView.UPDATEPRODUCT" in ::jstatic)) {
                ::jstatic["UpdateFileValidationView.UPDATEPRODUCT"] <- null;
                ::jstatic["UpdateFileValidationView.UPDATEPRODUCT"] <- ::CommonStrings.getInstance_0().UPDATE;
            }
        }
        return ::jstatic["UpdateFileValidationView.UPDATEPRODUCT"];
    }
    function staticSet_UPDATEPRODUCT(value) {
        if (::UpdateFileValidationView.jclinitstate[0] != 3) ::jclinit(::UpdateFileValidationView);
        ::jstatic["UpdateFileValidationView.UPDATEPRODUCT"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UpdateFileValidationView, ["UPDATEPRODUCT"]);
    }
    

    function jinit_UpdateFileValidationView_1(transformInfoInterface) {
        if (::UpdateFileValidationView.jclinitstate[0] != 3) ::jclinit(::UpdateFileValidationView);
        ::InventoryItemView.jinit_InventoryItemView_1.call(this, transformInfoInterface);
        this.initFields_UpdateFileValidationView();
        return this;
    }
    

    function isValid_0() {
        try {
            local command = this.getRequestHashMap_0().get_1(::GLOBALS2.staticGet_ADMINCOMMAND());
            if (((command == null) || (::jcall(command, "compareTo_1", ::UpdateFileValidationView.staticGet_UPDATEPRODUCT()) != 0))) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3(("Invalid AdminCommand=" + command), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            if ((::BasicItemValidation().jinit_BasicItemValidation_1(this.itemInterface).isValid_0() == false)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("BasicItem is not valid", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            local storeFrontInterface = ::StoreFrontFactory.getInstance_1(this.getWeblisketSession_0().getStoreName_0());
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::URLGLOBALS.getWebappPath_0());
            stringBuffer.append_1(storeFrontInterface.getCurrentHostNamePath_0());
            stringBuffer.append_1(this.itemInterface.getCategory_0());
            local fullCategory = ::jcall(stringBuffer, "toString_0");
            local categoryFile = ::AbFile.createAbFile_1(fullCategory);
            if (!categoryFile.isDirectory_0()) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3(("Category Does Not Exist: " + fullCategory), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            local inventoryEntity = ::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0();
            if ((inventoryEntity.getItem_1(this.itemInterface.getId_0()) == null)) {
                return false;
            }
            local anyType = this.getRequestHashMap_0().get_1(this.basicItemData.IMAGE);
            if (::HttpFileUploadUtil.getInstance_0().isValid_1(anyType)) {
                local fileItem = anyType;
                local size = fileItem.getSize_0();
                local fileName = ::jcall(fileItem, "getName_0");
                ::HttpFileUploadUtil.log_1(fileItem);
                if ((this.isValid_2(fileName, size) == false)) {
                    return false;
                }
            }
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.put_4("Exception in validation", this, this.commonStrings.IS_VALID, e);
            }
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
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local command = this.getRequestHashMap_0().get_1(::GLOBALS2.staticGet_ADMINCOMMAND());
        if (((command == null) || (::jcall(command, "compareTo_1", ::UpdateFileValidationView.staticGet_UPDATEPRODUCT()) != 0))) {
            return ::CommonSeps.getInstance_0().SPACE;
        }
        stringBuffer.append_1(::BasicItemValidation().jinit_BasicItemValidation_1(this.itemInterface).validationInfo_0());
        local storeFrontInterface = ::StoreFrontFactory.getInstance_1(this.getWeblisketSession_0().getStoreName_0());
        local fullCategory = ((::jstr(::URLGLOBALS.getWebappPath_0()) + storeFrontInterface.getCurrentHostNamePath_0()) + this.itemInterface.getCategory_0());
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("Category: " + fullCategory), this, "validationInfo()");
        }
        try {
            if ((::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(this.itemInterface.getId_0()) == null)) {
                stringBuffer.append_1("Item does not exist.<br>");
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "MoneyException")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3("Existing Item With MoneyException", this, "validationInfo()");
            }
            } else {
                throw jcaught1;
            }
        }
        local anyType = this.getRequestHashMap_0().get_1(this.basicItemData.IMAGE);
        if (::HttpFileUploadUtil.getInstance_0().isValid_1(anyType)) {
            local fileItem = anyType;
            local size = fileItem.getSize_0();
            local fileName = ::jcall(fileItem, "getName_0");
            local fileItemFieldName = fileItem.getFieldName_0();
            this.validationInfo_4(stringBuffer, fileName, fileItemFieldName, size);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function isValid_2(fileName, size) {
        local fileData = ::FileData.getInstance_0();
        if ((size > fileData.MINIMAGEFILESIZE)) {
            if ((size < fileData.MAXIMAGEFILESIZE)) {
                if (!::StringValidationUtil.getInstance_0().isValidRequired_3(fileName, fileData.MINLEN, fileData.MAXLEN)) {
                    return false;
                }
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1("File Size To Large: ");
                    stringBuffer.appendlong_1(size);
                    stringBuffer.append_1(">");
                    stringBuffer.appendint_1(fileData.MAXIMAGEFILESIZE);
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            this.processImageFiles_0();
        }
        return true;
    }
    

    function validationInfo_4(stringBuffer, fileName, fileItemFieldName, size) {
        local fileData = ::FileData.getInstance_0();
        if ((size > fileData.MINIMAGEFILESIZE)) {
            if ((::jcall(fileItemFieldName, "compareTo_1", this.basicItemData.IMAGE) == 0)) {
                if ((size < fileData.MAXIMAGEFILESIZE)) {
                    if (!::StringValidationUtil.getInstance_0().isValidRequired_3(fileName, fileData.MINLEN, fileData.MAXLEN)) {
                        stringBuffer.append_1("FileName must be >");
                        stringBuffer.appendint_1(fileData.MINLEN);
                        stringBuffer.append_1("and <");
                        stringBuffer.appendint_1(fileData.MAXLEN);
                        stringBuffer.append_1("<br />");
                    }
                } else {
                    stringBuffer.append_1("Image File Is Not The Right Size. ");
                    stringBuffer.appendint_1(fileData.MINIMAGEFILESIZE);
                    stringBuffer.append_1("< > ");
                    stringBuffer.appendint_1(fileData.MAXIMAGEFILESIZE);
                    stringBuffer.append_1("<br />");
                }
            }
        }
    }
    

    function getTransformInfoInterface_0() {
        return ::InventoryItemView.getTransformInfoInterface_0.call(this);
    }
}


