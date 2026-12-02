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
// package org.allbinary.business.user.commerce.inventory.item.download

::DownloadableItemValidation <- class(::Validation) {
    static jclassname = "DownloadableItemValidation";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item.download";
    static jinterfaces = " ";
    logUtil = null;
    downloadableItem = null;

    function initFields_DownloadableItemValidation() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_DownloadableItemValidation_1(downloadableItem) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_DownloadableItemValidation();
        this.downloadableItem = downloadableItem;
        return this;
    }
    

    function isValid_0() {
        try {
            if ((((this.downloadableItem.getId_0() == null) || (::jcall(this.downloadableItem.getId_0(), "length_0") < 1)) || (::jcall(this.downloadableItem.getId_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                return false;
            }
            if (((this.downloadableItem.getId_0() != null) && !::StringValidationUtil.getInstance_0().isNumber_1(this.downloadableItem.getId_0()))) {
                return false;
            }
            if ((((this.downloadableItem.getSystem_0() == null) || (::jcall(this.downloadableItem.getSystem_0(), "length_0") < 1)) || (::jcall(this.downloadableItem.getSystem_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                return false;
            }
            if ((((this.downloadableItem.getPlatform_0() == null) || (::jcall(this.downloadableItem.getPlatform_0(), "length_0") < 1)) || (::jcall(this.downloadableItem.getPlatform_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                return false;
            }
            if ((((this.downloadableItem.getSpecialName_0() == null) || (::jcall(this.downloadableItem.getSpecialName_0(), "length_0") < 0)) || (::jcall(this.downloadableItem.getSpecialName_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                return false;
            }
            if ((((this.downloadableItem.getVersion_0() == null) || (::jcall(this.downloadableItem.getVersion_0(), "length_0") < 1)) || (::jcall(this.downloadableItem.getVersion_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                return false;
            }
            if ((((this.downloadableItem.getChanges_0() == null) || (::jcall(this.downloadableItem.getChanges_0(), "length_0") < 1)) || (::jcall(this.downloadableItem.getChanges_0(), "length_0") > ::AbSqlData.staticGet_MAXBLOB()))) {
                return false;
            }
            if ((this.downloadableItem.getSize_0() == null)) {
                return false;
            } else {
                local size = ::jcall(this.downloadableItem.getSize_0(), "toString_0");
                if (((::jcall(size, "length_0") < 1) || (::jcall(size, "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                    return false;
                }
            }
            if ((this.downloadableItem.getValidTime_0() == null)) {
                return false;
            } else {
                local size = ::jcall(this.downloadableItem.getValidTime_0(), "toString_0");
                if (((::jcall(size, "length_0") < 1) || (::jcall(size, "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                    return false;
                }
            }
            if ((this.downloadableItem.getRetries_0() == null)) {
                return false;
            } else {
                local size = ::jcall(this.downloadableItem.getRetries_0(), "toString_0");
                if (((::jcall(size, "length_0") < 1) || (::jcall(size, "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                    return false;
                }
            }
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4("Failed to validate form", this, this.commonStrings.IS_VALID, e);
            }
            return false;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function validationInfo_0() {
        try {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            if ((((this.downloadableItem.getId_0() == null) || (::jcall(this.downloadableItem.getId_0(), "length_0") < 1)) || (::jcall(this.downloadableItem.getId_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                stringBuffer.append_1("Id is invalid. Must be number < ");
                stringBuffer.appendint_1(::AbSqlData.staticGet_MAXNUM());
                stringBuffer.append_1(" and > 0 digits.<br/>");
            }
            if (((this.downloadableItem.getId_0() != null) && !::StringValidationUtil.getInstance_0().isNumber_1(this.downloadableItem.getId_0()))) {
                stringBuffer.append_1("Id is invalid. Must be > 0.<br/>");
            }
            if ((((this.downloadableItem.getSystem_0() == null) || (::jcall(this.downloadableItem.getSystem_0(), "length_0") < 1)) || (::jcall(this.downloadableItem.getSystem_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                stringBuffer.append_1("System value is invalid. Must be < ");
                stringBuffer.appendint_1(::AbSqlData.staticGet_MAXSTRING());
                stringBuffer.append_1(" and > 0 characters long.<br/>");
            }
            if ((((this.downloadableItem.getPlatform_0() == null) || (::jcall(this.downloadableItem.getPlatform_0(), "length_0") < 1)) || (::jcall(this.downloadableItem.getPlatform_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                stringBuffer.append_1("Platform value is invalid. Must be < ");
                stringBuffer.appendint_1(::AbSqlData.staticGet_MAXSTRING());
                stringBuffer.append_1(" and > 0 characters long.<br/>");
            }
            if ((((this.downloadableItem.getSpecialName_0() == null) || (::jcall(this.downloadableItem.getSpecialName_0(), "length_0") < 0)) || (::jcall(this.downloadableItem.getSpecialName_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                stringBuffer.append_1("Special Name value is invalid. Must be < ");
                stringBuffer.appendint_1(::AbSqlData.staticGet_MAXSTRING());
                stringBuffer.append_1(" and > 0 characters long.<br/>");
            }
            if ((((this.downloadableItem.getVersion_0() == null) || (::jcall(this.downloadableItem.getVersion_0(), "length_0") < 1)) || (::jcall(this.downloadableItem.getVersion_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                stringBuffer.append_1("Version value is invalid. Must be < ");
                stringBuffer.appendint_1(::AbSqlData.staticGet_MAXSTRING());
                stringBuffer.append_1(" and > 0 characters long.<br/>");
            }
            if ((((this.downloadableItem.getChanges_0() == null) || (::jcall(this.downloadableItem.getChanges_0(), "length_0") < 0)) || (::jcall(this.downloadableItem.getChanges_0(), "length_0") > ::AbSqlData.staticGet_MAXBLOB()))) {
                stringBuffer.append_1("Changes value is invalid. Must be < ");
                stringBuffer.appendint_1(::AbSqlData.staticGet_MAXBLOB());
                stringBuffer.append_1(" and >= 0 characters long.<br/>");
            }
            if ((this.downloadableItem.getSize_0() == null)) {
                stringBuffer.append_1("File Size is null");
            } else {
                local size = ::jcall(this.downloadableItem.getSize_0(), "toString_0");
                if (((::jcall(size, "length_0") < 1) || (::jcall(size, "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                    stringBuffer.append_1("File Size is invalid. Must be number < ");
                    stringBuffer.appendint_1(::AbSqlData.staticGet_MAXNUM());
                    stringBuffer.append_1(" and > 0 digits.<br/>");
                }
            }
            if ((this.downloadableItem.getValidTime_0() == null)) {
                stringBuffer.append_1("Valid Time is null");
            } else {
                local size = ::jcall(this.downloadableItem.getValidTime_0(), "toString_0");
                if (((::jcall(size, "length_0") < 1) || (::jcall(size, "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                    stringBuffer.append_1("Valid Time is invalid. Must be number < ");
                    stringBuffer.appendint_1(::AbSqlData.staticGet_MAXNUM());
                    stringBuffer.append_1(" and > 0 digits.<br/>");
                }
            }
            if ((this.downloadableItem.getRetries_0() == null)) {
                stringBuffer.append_1("Retries is null");
            } else {
                local size = ::jcall(this.downloadableItem.getRetries_0(), "toString_0");
                if (((::jcall(size, "length_0") < 1) || (::jcall(size, "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                    stringBuffer.append_1("Retries is invalid. Must be number < ");
                    stringBuffer.appendint_1(::AbSqlData.staticGet_MAXNUM());
                    stringBuffer.append_1(" and > 0 digits.<br/>");
                }
            }
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
            } else {
                throw jcaught1;
            }
        }
    }
    

    function toValidationInfoDoc_0() {
        return null;
    }
    

    function toValidationInfoNode_1(document) {
        return null;
    }
}


