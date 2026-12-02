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

::AddFileValidationView <- class(::DownloadableInventoryItemView) {
    static jclassname = "AddFileValidationView";
    static jpackage = "views.admin.inventory.download";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;
    basicItemData = null;

    function initFields_AddFileValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.basicItemData = ::BasicItemData.getInstance_0();
    }
    function staticGet_ADDPRODUCT() {
        if (!("AddFileValidationView.ADDPRODUCT" in ::jstatic)) {
            ::jstatic["AddFileValidationView.ADDPRODUCT"] <- null;
            ::jstatic["AddFileValidationView.ADDPRODUCT"] <- "Finish";
        }
        return ::jstatic["AddFileValidationView.ADDPRODUCT"];
    }
    function staticSet_ADDPRODUCT(value) {
        ::jstatic["AddFileValidationView.ADDPRODUCT"] <- value;
        return value;
    };
    function staticGet_ADDANOTHERDOWNLOADABLE() {
        if (!("AddFileValidationView.ADDANOTHERDOWNLOADABLE" in ::jstatic)) {
            ::jstatic["AddFileValidationView.ADDANOTHERDOWNLOADABLE"] <- null;
            ::jstatic["AddFileValidationView.ADDANOTHERDOWNLOADABLE"] <- "Add Another";
        }
        return ::jstatic["AddFileValidationView.ADDANOTHERDOWNLOADABLE"];
    }
    function staticSet_ADDANOTHERDOWNLOADABLE(value) {
        ::jstatic["AddFileValidationView.ADDANOTHERDOWNLOADABLE"] <- value;
        return value;
    };
    

    function jinit_AddFileValidationView_1(transformInfoInterface) {
        ::DownloadableInventoryItemView.jinit_DownloadableInventoryItemView_1.call(this, transformInfoInterface);
        this.initFields_AddFileValidationView();
        return this;
    }
    

    function isValid_0() {
        try {
            local command = this.getRequestHashMap_0().get_1(::GLOBALS2.staticGet_ADMINCOMMAND());
            if ((::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", command) || (((::jcall(command, "compareTo_1", ::AddFileValidationView.staticGet_ADDPRODUCT()) != 0) && (::jcall(command, "compareTo_1", ::AddFileValidationView.staticGet_ADDANOTHERDOWNLOADABLE()) != 0))))) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3(("Invalid AdminCommand=" + command), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            try {
                local inventoryEntity = ::InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0();
                this.itemInterface = inventoryEntity.getItem_1(this.id);
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "MoneyException")) {
                    local e = jcaught1;
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.put_4("Existing Item With MoneyException", this, this.commonStrings.IS_VALID, e);
                }
                } else {
                    throw jcaught1;
                }
            }
            if ((this.itemInterface == null)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("Item Does Not Exist", this, this.commonStrings.IS_VALID);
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
            local fullCategory = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::URLGLOBALS.getWebappPath_0()).append_1(storeFrontInterface.getCurrentHostNamePath_0()).append_1(this.itemInterface.getCategory_0()), "toString_0");
            local categoryFile = ::AbFile.createAbFile_1(fullCategory);
            if (!categoryFile.isDirectory_0()) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3(("Category Does Not Exist: " + fullCategory), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            local downloadableFileObject = this.getRequestHashMap_0().get_1(::DownloadItemData.staticGet_FILE());
            if (::HttpFileUploadUtil.getInstance_0().isValid_1(downloadableFileObject)) {
                local fileItem = downloadableFileObject;
                local fileName = ::jcall(fileItem, "getName_0");
                local size = fileItem.getSize_0();
                ::HttpFileUploadUtil.log_1(fileItem);
                if ((this.isValid_2(fileName, size) == false)) {
                    return false;
                } else {
                    this.processFile_1(fileItem);
                    this.getRequestHashMap_0().put_2(::DownloadItemData.staticGet_SIZE(), ::Long.toString_1(size));
                }
            } else {
                this.getRequestHashMap_0().remove_1(::DownloadItemData.staticGet_FILE());
            }
            local licenseFileObject = this.getRequestHashMap_0().get_1(::DownloadItemData.staticGet_LICENSE_FILE());
            if (::HttpFileUploadUtil.getInstance_0().isValid_1(licenseFileObject)) {
                local fileItem = licenseFileObject;
                local fileName = ::jcall(fileItem, "getName_0");
                local size = fileItem.getSize_0();
                ::HttpFileUploadUtil.log_1(fileItem);
                if ((this.isValid_2(fileName, size) == false)) {
                } else {
                    this.processFile_1(fileItem);
                }
            } else {
                this.getRequestHashMap_0().remove_1(::DownloadItemData.staticGet_LICENSE_FILE());
            }
            local extraFilesObject = this.getRequestHashMap_0().get_1(::DownloadItemData.staticGet_EXTRA_FILES());
            if (::HttpFileUploadUtil.getInstance_0().isValid_1(extraFilesObject)) {
                local fileItem = extraFilesObject;
                local fileName = ::jcall(fileItem, "getName_0");
                local size = fileItem.getSize_0();
                ::HttpFileUploadUtil.log_1(fileItem);
                if ((this.isValid_2(fileName, size) == false)) {
                } else {
                    this.processFile_1(fileItem);
                    this.unzip_1(fileItem);
                }
            } else {
                this.getRequestHashMap_0().remove_1(::DownloadItemData.staticGet_EXTRA_FILES());
            }
            local hashMap = this.getRequestHashMap_0();
            hashMap.put_2(this.basicItemData.ID, this.itemInterface.getId_0());
            local licenseObject = hashMap.get_1(::DownloadItemData.staticGet_LICENSE_FILE());
            if ((licenseObject != null)) {
                hashMap.put_2(::DownloadItemData.staticGet_LICENSE_FILE(), ::jcall((licenseObject), "getName_0"));
            } else {
                hashMap.put_2(::DownloadItemData.staticGet_LICENSE_FILE(), ::StringUtil.getInstance_0().EMPTY_STRING);
            }
            local fileObject = hashMap.get_1(::DownloadItemData.staticGet_FILE());
            if ((fileObject != null)) {
                hashMap.put_2(::DownloadItemData.staticGet_FILE(), ::jcall((fileObject), "getName_0"));
            } else {
                hashMap.put_2(::DownloadItemData.staticGet_FILE(), ::StringUtil.getInstance_0().EMPTY_STRING);
            }
            this.downloadableItem = ::DownloadableItem().jinit_DownloadableItem_1(hashMap);
            local downloadableItemValidation = ::DownloadableItemValidation().jinit_DownloadableItemValidation_1(this.downloadableItem);
            if ((downloadableItemValidation.isValid_0() == false)) {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3("DownloadableItem is not valid", this, this.commonStrings.IS_VALID);
                }
                return false;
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
            if ((::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", command) || (((::jcall(command, "compareTo_1", ::AddFileValidationView.staticGet_ADDPRODUCT()) != 0) && (::jcall(command, "compareTo_1", ::AddFileValidationView.staticGet_ADDANOTHERDOWNLOADABLE()) != 0))))) {
                return ::StringUtil.getInstance_0().EMPTY_STRING;
            }
            if ((this.itemInterface == null)) {
                local ITEM_NOT_FOUND = "Item Does Not Exist";
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    this.logUtil.putF_3(ITEM_NOT_FOUND, this, "validationInfo()");
                }
                return ITEM_NOT_FOUND;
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
                stringBuffer.append_1(" does not exist.");
                stringBuffer.append_1("<br />");
            }
            local downloadableFileObject = this.getRequestHashMap_0().get_1(::DownloadItemData.staticGet_FILE());
            if (::HttpFileUploadUtil.getInstance_0().isValid_1(downloadableFileObject)) {
                local fileItem = downloadableFileObject;
                local fileName = ::jcall(fileItem, "getName_0");
                local size = fileItem.getSize_0();
                this.validationInfo_3(stringBuffer, fileName, size);
            } else {
                stringBuffer.append_1("Download File Missing");
                stringBuffer.append_1("<br/>");
            }
            local licenseFileObject = this.getRequestHashMap_0().get_1(::DownloadItemData.staticGet_LICENSE_FILE());
            if (::HttpFileUploadUtil.getInstance_0().isValid_1(licenseFileObject)) {
                local fileItem = licenseFileObject;
                local fileName = ::jcall(fileItem, "getName_0");
                local size = fileItem.getSize_0();
                this.validationInfo_3(stringBuffer, fileName, size);
            } else {
            }
            local extraFilesObject = this.getRequestHashMap_0().get_1(::DownloadItemData.staticGet_EXTRA_FILES());
            if (::HttpFileUploadUtil.getInstance_0().isValid_1(extraFilesObject)) {
                local fileItem = extraFilesObject;
                local fileName = ::jcall(fileItem, "getName_0");
                local size = fileItem.getSize_0();
                this.validationInfo_3(stringBuffer, fileName, size);
            } else {
            }
            if ((this.downloadableItem != null)) {
                local downloadableItemValidation = ::DownloadableItemValidation().jinit_DownloadableItemValidation_1(this.downloadableItem);
                if ((downloadableItemValidation.isValid_0() == false)) {
                    local log = downloadableItemValidation.validationInfo_0();
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                        this.logUtil.putF_3(log, this, this.commonStrings.IS_VALID);
                    }
                    stringBuffer.append_1(log);
                    stringBuffer.append_1("<br/>");
                }
            }
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Getting Validation Info";
            } else {
                throw jcaught2;
            }
        }
    }
    

    function isValid_2(fileName, size) {
        local fileData = ::FileData.getInstance_0();
        if ((size > fileData.MINDOWNLOADABLEFILESIZE)) {
            if ((size < fileData.MAXDOWNLOADABLEFILESIZE)) {
                if (!::StringValidationUtil.getInstance_0().isValidRequired_3(fileName, fileData.MINLEN, fileData.MAXLEN)) {
                    if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                        stringBuffer.append_1("File name is not valid: ");
                        stringBuffer.append_1(fileName);
                        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.IS_VALID);
                    }
                    return false;
                } else {
                }
            } else {
                if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                    local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                    stringBuffer.append_1("File Size To Large: ");
                    stringBuffer.appendlong_1(size);
                    stringBuffer.append_1(">");
                    stringBuffer.appendint_1(fileData.MAXDOWNLOADABLEFILESIZE);
                    this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
        } else {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("File Size To Small: ");
                stringBuffer.appendlong_1(size);
                stringBuffer.append_1(">");
                stringBuffer.appendint_1(fileData.MINDOWNLOADABLEFILESIZE);
                this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.IS_VALID);
            }
            return false;
        }
        return true;
    }
    

    function validationInfo_3(stringBuffer, fileName, size) {
        local fileData = ::FileData.getInstance_0();
        if ((size > fileData.MINDOWNLOADABLEFILESIZE)) {
            if ((size < fileData.MAXDOWNLOADABLEFILESIZE)) {
                if (!::StringValidationUtil.getInstance_0().isValidRequired_3(fileName, fileData.MINLEN, fileData.MAXLEN)) {
                    stringBuffer.append_1("File Name must be more than ");
                    stringBuffer.appendint_1(fileData.MINLEN);
                    stringBuffer.append_1(" and less than ");
                    stringBuffer.appendint_1(fileData.MAXLEN);
                    stringBuffer.append_1(" characters in length: ");
                    stringBuffer.append_1(fileName);
                    stringBuffer.append_1("<br/>");
                } else {
                }
            } else {
                stringBuffer.append_1("File Is Not The Right Size. ");
                stringBuffer.appendint_1(fileData.MINDOWNLOADABLEFILESIZE);
                stringBuffer.append_1("< >");
                stringBuffer.appendint_1(fileData.MAXDOWNLOADABLEFILESIZE);
                stringBuffer.append_1("<br/>");
            }
        }
    }
    

    function getTransformInfoInterface_0() {
        return ::DownloadableInventoryItemView.getTransformInfoInterface_0.call(this);
    }
}


