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

::AddFileValidationView <- class(::InventoryItemView) {
    static jclassname = "AddFileValidationView";
    static jpackage = "views.admin.inventory";
    static jinterfaces = " ValidationComponentInterface ";
    static jclinitstate = [0, "AddFileValidationView"];
    logUtil = null;
    basicItemData = null;

    function initFields_AddFileValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
    }
    function staticGet_ADDPRODUCT() {
        if (!("AddFileValidationView.ADDPRODUCT" in ::jstatic)) ::jstatic["AddFileValidationView.ADDPRODUCT"] <- "Add Product";
        return ::jstatic["AddFileValidationView.ADDPRODUCT"];
    }
    function staticSet_ADDPRODUCT(value) {
        if (::AddFileValidationView.jclinitstate[0] != 3) ::jclinit(::AddFileValidationView);
        ::jstatic["AddFileValidationView.ADDPRODUCT"] <- value;
        return value;
    };
    function staticGet_NEXTSTEP() {
        if (::AddFileValidationView.jclinitstate[0] != 3) {
            ::jclinit(::AddFileValidationView);
            if (!("AddFileValidationView.NEXTSTEP" in ::jstatic)) {
                ::jstatic["AddFileValidationView.NEXTSTEP"] <- null;
                ::jstatic["AddFileValidationView.NEXTSTEP"] <- (::CommonLabels.getInstance_0().NEXT + " Step");
            }
        }
        return ::jstatic["AddFileValidationView.NEXTSTEP"];
    }
    function staticSet_NEXTSTEP(value) {
        if (::AddFileValidationView.jclinitstate[0] != 3) ::jclinit(::AddFileValidationView);
        ::jstatic["AddFileValidationView.NEXTSTEP"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AddFileValidationView, ["ADDPRODUCT", "NEXTSTEP"]);
    }
    

    function jinit_AddFileValidationView_1(transformInfoInterface) {
        if (::AddFileValidationView.jclinitstate[0] != 3) ::jclinit(::AddFileValidationView);
        ::InventoryItemView.jinit_InventoryItemView_1.call(this, transformInfoInterface);
        this.initFields_AddFileValidationView();
        return this;
    }
    

    function isValid_0() {
        try {
            local command = this.getRequestHashMap_0().get_1(::GLOBALS2.staticGet_ADMINCOMMAND());
            if ((::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", command) || (((::jcall(command, "compareTo_1", ::AddFileValidationView.staticGet_ADDPRODUCT()) != 0) && (::jcall(command, "compareTo_1", ::AddFileValidationView.staticGet_NEXTSTEP()) != 0))))) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1("Invalid AdminCommand: ");
                    stringBuffer.append_1(command);
                    stringBuffer.append_1(" must be: ");
                    stringBuffer.append_1(::AddFileValidationView.staticGet_ADDPRODUCT());
                    stringBuffer.append_1(" or ");
                    stringBuffer.append_1(::AddFileValidationView.staticGet_NEXTSTEP());
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            local basicItemValidation = ::BasicItemValidation().jinit_BasicItemValidation_1(this.itemInterface);
            if ((basicItemValidation.isValid_0() == false)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3(basicItemValidation.validationInfo_0(), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            local storeFrontInterface = ::StoreFrontFactory.getInstance_1(this.getWeblisketSession_0().getStoreName_0());
            this.itemInterface.setCategory_1((storeFrontInterface.getCategoryPath_0() + this.itemInterface.getCategory_0()));
            local fullCategory = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::URLGLOBALS.getWebappPath_0()).append_1(storeFrontInterface.getCurrentHostNamePath_0()).append_1(this.itemInterface.getCategory_0()), "toString_0");
            local categoryFile = ::AbFile.createAbFile_1(fullCategory);
            if (!categoryFile.isDirectory_0()) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3(("Category Does Not Exist: " + fullCategory), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            if ((::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(this.itemInterface.getId_0()) != null)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("Item Already Exists", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            local imageFileItemObject = this.getRequestHashMap_0().get_1(this.basicItemData.IMAGE);
            if (::HttpFileUploadUtil.getInstance_0().isValid_1(imageFileItemObject)) {
                local fileItem = imageFileItemObject;
                local fileName = ::jcall(fileItem, "getName_0");
                local size = fileItem.getSize_0();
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
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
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
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            local command = this.getRequestHashMap_0().get_1(::GLOBALS2.staticGet_ADMINCOMMAND());
            if ((::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", command) || (((::jcall(command, "compareTo_1", ::AddFileValidationView.staticGet_ADDPRODUCT()) != 0) && (::jcall(command, "compareTo_1", ::AddFileValidationView.staticGet_NEXTSTEP()) != 0))))) {
                return ::StringUtil.getInstance_0().EMPTY_STRING;
            }
            local basicItemValidation = ::BasicItemValidation().jinit_BasicItemValidation_1(this.itemInterface);
            if ((basicItemValidation.isValid_0() == false)) {
                stringBuffer.append_1(basicItemValidation.validationInfo_0());
                stringBuffer.append_1("<br/>");
            }
            local storeFrontInterface = ::StoreFrontFactory.getInstance_1(this.getWeblisketSession_0().getStoreName_0());
            local fullCategory = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::URLGLOBALS.getWebappPath_0()).append_1(storeFrontInterface.getCurrentHostNamePath_0()).append_1(this.itemInterface.getCategory_0()), "toString_0");
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                this.logUtil.putF_3(("Category: " + fullCategory), this, "validationInfo()");
            }
            local categoryFile = ::AbFile.createAbFile_1(fullCategory);
            if (!categoryFile.isDirectory_0()) {
                stringBuffer.append_1("Category ");
                stringBuffer.append_1(this.itemInterface.getCategory_0());
                stringBuffer.append_1(" does not exist.<br />");
            }
            try {
                if ((::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().getItem_1(this.itemInterface.getId_0()) != null)) {
                    stringBuffer.append_1("Id is already in use. Refresh the page for a valid id.<br/>");
                }
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "MoneyException")) {
                    local e = jcaught2;
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("Existing Item With MoneyException", this, "validationInfo()");
                }
                } else {
                    throw jcaught2;
                }
            }
            local anyType = this.getRequestHashMap_0().get_1(this.basicItemData.IMAGE);
            if (::HttpFileUploadUtil.getInstance_0().isValid_1(anyType)) {
                local fileItem = anyType;
                local fileName = ::jcall(fileItem, "getName_0");
                local fileItemFieldName = fileItem.getFieldName_0();
                local size = fileItem.getSize_0();
                this.validationInfo_4(stringBuffer, fileName, fileItemFieldName, size);
            }
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Getting Validation Info";
            } else {
                throw jcaught1;
            }
        }
    }
    

    function isValid_2(fileName, size) {
        local fileData = ::FileData.getInstance_0();
        if ((size > fileData.MINIMAGEFILESIZE)) {
            if ((size < fileData.MAXIMAGEFILESIZE)) {
                if (!::StringValidationUtil.getInstance_0().isValidRequired_3(fileName, fileData.MINLEN, fileData.MAXLEN)) {
                    return false;
                } else {
                    local pathData = ::AbPathData.getInstance_0();
                    local extension = pathData.getExtension_1(fileName);
                    local uploadMedia = ::UploadMediaSingleton.getInstance_0();
                    if ((!uploadMedia.isWriterSupported_1(extension) && !uploadMedia.isReaderSupported_1(extension))) {
                        return false;
                    }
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
        } else {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("File Size To Small: ");
                stringBuffer.appendlong_1(size);
                stringBuffer.append_1(">");
                stringBuffer.appendint_1(fileData.MINIMAGEFILESIZE);
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.IS_VALID);
            }
            return false;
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
                        stringBuffer.append_1(" and <");
                        stringBuffer.appendint_1(fileData.MAXLEN);
                        stringBuffer.append_1("<br/>");
                    } else {
                        local pathData = ::AbPathData.getInstance_0();
                        local extension = pathData.getExtension_1(fileName);
                        local uploadMedia = ::UploadMediaSingleton.getInstance_0();
                        if ((!uploadMedia.isWriterSupported_1(extension) && !uploadMedia.isReaderSupported_1(extension))) {
                            stringBuffer.append_1("Image type: ");
                            stringBuffer.append_1(extension);
                            stringBuffer.append_1(" not supported.<br />");
                        }
                    }
                } else {
                    stringBuffer.append_1("Image File Is To Large. ");
                    stringBuffer.appendint_1(fileData.MINIMAGEFILESIZE);
                    stringBuffer.append_1(" < > ");
                    stringBuffer.appendint_1(fileData.MAXIMAGEFILESIZE);
                    stringBuffer.append_1("<br/>");
                }
            }
        } else {
            stringBuffer.append_1("Image File Is To Small. ");
            stringBuffer.appendint_1(fileData.MINIMAGEFILESIZE);
            stringBuffer.append_1(" < > ");
            stringBuffer.appendint_1(fileData.MAXIMAGEFILESIZE);
            stringBuffer.append_1("<br/>");
        }
    }
    

    function getTransformInfoInterface_0() {
        return ::InventoryItemView.getTransformInfoInterface_0.call(this);
    }
}


