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
// package views.generic.address.shipping

::AddTaxValidationView <- class(::ShippingAddressView) {
    static jclassname = "AddTaxValidationView";
    static jpackage = "views.generic.address.shipping";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;

    function initFields_AddTaxValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_AddTaxValidationView_1(transformInfoInterface) {
        ::ShippingAddressView.jinit_ShippingAddressView_1.call(this, transformInfoInterface);
        this.initFields_AddTaxValidationView();
        return this;
    }
    

    function isValid_0() {
        try {
            this.streetAddress = ::StreetAddress().jinit_StreetAddress_1(this.getRequest_0());
            local storeFrontInterface = ::StoreFrontFactory.getInstance_1(this.getTransformInfoInterface_0().getStoreName_0());
            local taxInterface = ::TaxFactory.getInstance_0().getInstance_2(this.abeClientInformation, storeFrontInterface);
            if ((taxInterface == null)) {
                return false;
            }
            if ((taxInterface.isValid_2(this.streetAddress, storeFrontInterface) == false)) {
                return false;
            }
            local billingAddressesEntity = ::ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(this.getWeblisketSession_0().getUserName_0());
            local streetAddressList = billingAddressesEntity.get_0();
            if ((streetAddressList == null)) {
                return false;
            }
            local size = streetAddressList.size_0();
            for (local index = 0; (index < size); index++) {
                local aStreetAddress = streetAddressList.get_1(index);
                if ((::jcall(::jcall(aStreetAddress, "getName_0"), "compareTo_1", ::ShippingAddressData.staticGet_TAX()) == 0)) {
                    return false;
                }
            }
            return true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Failed to validate", this, this.commonStrings.IS_VALID, e);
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
            local storeFrontInterface = ::StoreFrontFactory.getInstance_1(this.getTransformInfoInterface_0().getStoreName_0());
            local taxInterface = ::TaxFactory.getInstance_0().getInstance_2(this.abeClientInformation, storeFrontInterface);
            if ((taxInterface == null)) {
                stringBuffer.append_1("Unable to Load Tax Component<br/>");
            } else {
                if ((taxInterface.isValid_2(this.streetAddress, storeFrontInterface) == false)) {
                    stringBuffer.append_1("Unable to validate address with Tax Component<br/>");
                }
            }
            local billingAddressesEntity = ::ShippingAddressesEntity().jinit_ShippingAddressesEntity_1(this.getWeblisketSession_0().getUserName_0());
            local streetAddressList = billingAddressesEntity.get_0();
            local size = streetAddressList.size_0();
            for (local index = 0; (index < size); index++) {
                local aStreetAddress = streetAddressList.get_1(index);
                if ((::jcall(::jcall(aStreetAddress, "getName_0"), "compareTo_1", ::ShippingAddressData.staticGet_TAX()) == 0)) {
                    stringBuffer.append_1("Not a valid tax location<br/>");
                }
            }
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4("Failed to create validateInfo", this, "validationInfo()", e);
            }
            return "Error Creating ValidationInfo";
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
    

    function getTransformInfoInterface_0() {
        return ::ShippingAddressView.getTransformInfoInterface_0.call(this);
    }
}


