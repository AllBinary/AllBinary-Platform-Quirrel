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
// package org.allbinary.business.user.commerce.inventory.item

::BasicItemValidation <- class(::Validation) {
    static jclassname = "BasicItemValidation";
    static jpackage = "org.allbinary.business.user.commerce.inventory.item";
    static jinterfaces = " ";
    logUtil = null;
    MAXWEIGHT = 0;
    MAXPRICE = 0;
    itemInterface = null;

    function initFields_BasicItemValidation() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.MAXWEIGHT = 14;
        this.MAXPRICE = 14;
        ;
    }
    

    function jinit_BasicItemValidation_1(itemInterface) {
        ::Validation.jinit_Validation_0.call(this);
        this.initFields_BasicItemValidation();
        this.itemInterface = itemInterface;
        return this;
    }
    

    function isValid_0() {
        try {
            if ((((this.itemInterface.getId_0() == null) || (::jcall(this.itemInterface.getId_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getId_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                return false;
            }
            local stringValidationUtil = ::StringValidationUtil.getInstance_0();
            if (((this.itemInterface.getId_0() != null) && !stringValidationUtil.isNumber_1(this.itemInterface.getId_0()))) {
                return false;
            }
            if ((((this.itemInterface.getNumber_0() == null) || (::jcall(this.itemInterface.getNumber_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getNumber_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                return false;
            }
            if (((this.itemInterface.getNumber_0() != null) && !stringValidationUtil.isNumber_1(this.itemInterface.getNumber_0()))) {
                return false;
            }
            if ((((this.itemInterface.getInBaskets_0() == null) || (::jcall(this.itemInterface.getInBaskets_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getInBaskets_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                return false;
            }
            if (((this.itemInterface.getInBaskets_0() != null) && !stringValidationUtil.isNumber_1(this.itemInterface.getInBaskets_0()))) {
                return false;
            }
            if ((((this.itemInterface.getWeight_0() == null) || (::jcall(this.itemInterface.getWeight_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getWeight_0(), "length_0") > this.MAXWEIGHT))) {
                return false;
            }
            if (((this.itemInterface.getWeight_0() != null) && !stringValidationUtil.isNumber_1(this.itemInterface.getWeight_0()))) {
                return false;
            }
            if ((((this.itemInterface.getEnabled_0() == null) || (::jcall(this.itemInterface.getEnabled_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getEnabled_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                return false;
            }
            if ((((this.itemInterface.getNewOrUsed_0() == null) || (::jcall(this.itemInterface.getNewOrUsed_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getNewOrUsed_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                return false;
            }
            if ((((this.itemInterface.getSummary_0() == null) || (::jcall(this.itemInterface.getSummary_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getSummary_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                return false;
            }
            if ((((this.itemInterface.getDescription_0() == null) || (::jcall(this.itemInterface.getDescription_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getDescription_0(), "length_0") > ::AbSqlData.staticGet_MAXBLOB()))) {
                return false;
            }
            if ((((this.itemInterface.getKeywords_0() == null) || (::jcall(this.itemInterface.getKeywords_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getKeywords_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                return false;
            }
            if ((((this.itemInterface.getCategory_0() == null) || (::jcall(this.itemInterface.getCategory_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getCategory_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                return false;
            }
            if ((((this.itemInterface.getType_0() == null) || (::jcall(this.itemInterface.getType_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getType_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                return false;
            }
            if (((this.itemInterface.getPrice_0() == null) || !this.itemInterface.getPrice_0().isValid_0())) {
                return false;
            }
            if ((((this.itemInterface.getCustoms_0() == null) || (::jcall(this.itemInterface.getCustoms_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getCustoms_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                return false;
            }
            if ((((this.itemInterface.getDownloads_0() == null) || (::jcall(this.itemInterface.getDownloads_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getDownloads_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                return false;
            }
            if ((((this.itemInterface.getGroups_0() == null) || (::jcall(this.itemInterface.getGroups_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getGroups_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                return false;
            }
            if ((((this.itemInterface.getOptions_0() == null) || (::jcall(this.itemInterface.getOptions_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getOptions_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                return false;
            }
            if ((((this.itemInterface.getPermissions_0() == null) || (::jcall(this.itemInterface.getPermissions_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getPermissions_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                return false;
            }
            if ((((this.itemInterface.getSpecials_0() == null) || (::jcall(this.itemInterface.getSpecials_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getSpecials_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                return false;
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
            if ((((this.itemInterface.getId_0() == null) || (::jcall(this.itemInterface.getId_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getId_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                stringBuffer.append_1((("Id is invalid. Must be number < " + ::jstr(::AbSqlData.staticGet_MAXNUM())) + " and > 0 digits.<br />"));
            }
            local stringValidationUtil = ::StringValidationUtil.getInstance_0();
            if (((this.itemInterface.getId_0() != null) && !stringValidationUtil.isNumber_1(this.itemInterface.getId_0()))) {
                stringBuffer.append_1("Id is invalid. Must be > 0.<br />");
            }
            if ((((this.itemInterface.getNumber_0() == null) || (::jcall(this.itemInterface.getNumber_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getNumber_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                stringBuffer.append_1((("Number of items is invalid. Must be number < " + ::jstr(::AbSqlData.staticGet_MAXNUM())) + " and > 0 digits.<br />"));
            }
            if (((this.itemInterface.getNumber_0() != null) && !stringValidationUtil.isNumber_1(this.itemInterface.getNumber_0()))) {
                stringBuffer.append_1("Number of items value is not a valid number.<br />");
            }
            if ((((this.itemInterface.getInBaskets_0() == null) || (::jcall(this.itemInterface.getInBaskets_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getInBaskets_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                stringBuffer.append_1((("Number in baskets is invalid. Must be < " + ::jstr(::AbSqlData.staticGet_MAXNUM())) + " and > 0 digits.<br />"));
            }
            if (((this.itemInterface.getInBaskets_0() != null) && !stringValidationUtil.isNumber_1(this.itemInterface.getInBaskets_0()))) {
                stringBuffer.append_1("In Baskets value is not a valid number.<br />");
            }
            if ((((this.itemInterface.getWeight_0() == null) || (::jcall(this.itemInterface.getWeight_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getWeight_0(), "length_0") > this.MAXWEIGHT))) {
                stringBuffer.append_1((("Weight value is invalid. Must be < " + ::jstr(this.MAXWEIGHT)) + " and > 0 digits.<br />"));
            }
            if (((this.itemInterface.getWeight_0() != null) && !stringValidationUtil.isNumber_1(this.itemInterface.getWeight_0()))) {
                stringBuffer.append_1("Weight value is not a valid number.<br />");
            }
            if ((((this.itemInterface.getEnabled_0() == null) || (::jcall(this.itemInterface.getEnabled_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getEnabled_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                stringBuffer.append_1((("For Sale value is invalid. Must be < " + ::jstr(::AbSqlData.staticGet_MAXSTRING())) + " and > 0 characters long.<br />"));
            }
            if ((((this.itemInterface.getNewOrUsed_0() == null) || (::jcall(this.itemInterface.getNewOrUsed_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getNewOrUsed_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                stringBuffer.append_1((("New Or Used value is invalid. Must be < " + ::jstr(::AbSqlData.staticGet_MAXSTRING())) + " and > 0 characters long.<br />"));
            }
            if ((((this.itemInterface.getSummary_0() == null) || (::jcall(this.itemInterface.getSummary_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getSummary_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                stringBuffer.append_1((("Summary value is invalid. Must be < " + ::jstr(::AbSqlData.staticGet_MAXSTRING())) + " and > 0 characters long.<br />"));
            }
            if ((((this.itemInterface.getDescription_0() == null) || (::jcall(this.itemInterface.getDescription_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getDescription_0(), "length_0") > ::AbSqlData.staticGet_MAXBLOB()))) {
                stringBuffer.append_1((("Description value is invalid. Must be < " + ::jstr(::AbSqlData.staticGet_MAXBLOB())) + " and > 0 characters long.<br />"));
            }
            if ((((this.itemInterface.getKeywords_0() == null) || (::jcall(this.itemInterface.getKeywords_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getKeywords_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                stringBuffer.append_1((("Keywords value is invalid. Must be < " + ::jstr(::AbSqlData.staticGet_MAXSTRING())) + " and > 0 characters long.<br />"));
            }
            if ((((this.itemInterface.getCategory_0() == null) || (::jcall(this.itemInterface.getCategory_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getCategory_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                stringBuffer.append_1((("Category value is invalid. Must be < " + ::jstr(::AbSqlData.staticGet_MAXSTRING())) + " and > 0 characters long.<br />"));
            }
            if ((((this.itemInterface.getType_0() == null) || (::jcall(this.itemInterface.getType_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getType_0(), "length_0") > ::AbSqlData.staticGet_MAXSTRING()))) {
                stringBuffer.append_1((("Type value is invalid. Must be < " + ::jstr(::AbSqlData.staticGet_MAXSTRING())) + " and > 0 characters long.<br />"));
            }
            if (((this.itemInterface.getPrice_0() == null) || !this.itemInterface.getPrice_0().isValid_0())) {
                stringBuffer.append_1((("Price value is invalid. Must be < " + ::jstr(this.MAXPRICE)) + " and > 0 in length.<br />"));
            }
            if ((((this.itemInterface.getCustoms_0() == null) || (::jcall(this.itemInterface.getCustoms_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getCustoms_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                stringBuffer.append_1((("Custom items value is invalid. Must be number < " + ::jstr(::AbSqlData.staticGet_MAXNUM())) + " and > 0 digits.<br />"));
            }
            if ((((this.itemInterface.getDownloads_0() == null) || (::jcall(this.itemInterface.getDownloads_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getDownloads_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                stringBuffer.append_1((("Downloadable item value is invalid. Must be number < " + ::jstr(::AbSqlData.staticGet_MAXNUM())) + " and > 0 digits.<br />"));
            }
            if ((((this.itemInterface.getGroups_0() == null) || (::jcall(this.itemInterface.getGroups_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getGroups_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                stringBuffer.append_1((("Group item value is invalid. Must be number < " + ::jstr(::AbSqlData.staticGet_MAXNUM())) + " and > 0 digits.<br />"));
            }
            if ((((this.itemInterface.getOptions_0() == null) || (::jcall(this.itemInterface.getOptions_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getOptions_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                stringBuffer.append_1((("Option item value is invalid. Must be number < " + ::jstr(::AbSqlData.staticGet_MAXNUM())) + " and > 0 digits.<br />"));
            }
            if ((((this.itemInterface.getPermissions_0() == null) || (::jcall(this.itemInterface.getPermissions_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getPermissions_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                stringBuffer.append_1((("Permission item value is invalid. Must be number < " + ::jstr(::AbSqlData.staticGet_MAXNUM())) + " and > 0 digits.<br />"));
            }
            if ((((this.itemInterface.getSpecials_0() == null) || (::jcall(this.itemInterface.getSpecials_0(), "length_0") < 1)) || (::jcall(this.itemInterface.getSpecials_0(), "length_0") > ::AbSqlData.staticGet_MAXNUM()))) {
                stringBuffer.append_1((("Special item value is invalid. Must be number < " + ::jstr(::AbSqlData.staticGet_MAXNUM())) + " and > 0 digits.<br />"));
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


