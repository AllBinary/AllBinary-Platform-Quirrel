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
// package views.generic.order

::ValidationView <- class(::OrderView) {
    static jclassname = "ValidationView";
    static jpackage = "views.generic.order";
    static jinterfaces = " ValidationComponentInterface ";
    logUtil = null;

    function initFields_ValidationView() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_ValidationView_1(transformInfoInterface) {
        ::OrderView.jinit_OrderView_1.call(this, transformInfoInterface);
        this.initFields_ValidationView();
        return this;
    }
    

    function isValid_0() {
        try {
            local valid = true;
            if ((this.order.isIdValid_0() == false)) {
                return false;
            } else {
                this.orderHistory = ::OrderHistoryFactory.getInstance_1(this.order.getId_0());
                if (((this.orderHistory == null) || (this.orderHistory.isValid_0() == false))) {
                    return false;
                }
                local orderItems = ::OrderItemsEntity().jinit_OrderItemsEntity_0();
                this.basketReview = orderItems.getBasketReview_1(this.order.getId_0());
                if (((this.basketReview == null) || (this.basketReview.isValid_0() == false))) {
                    return false;
                }
            }
            return valid;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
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
            if ((this.order.isIdValid_0() == false)) {
                stringBuffer.append_1(this.order.getIdValidationInfo_0());
            } else {
                this.orderHistory = ::OrderHistoryFactory.getInstance_1(this.order.getId_0());
                if (((this.orderHistory == null) || (this.orderHistory.isValid_0() == false))) {
                    stringBuffer.append_1("Order History data error for: ");
                    stringBuffer.append_1(this.order.getId_0());
                    stringBuffer.append_1("<br />");
                }
                local orderItems = ::OrderItemsEntity().jinit_OrderItemsEntity_0();
                this.basketReview = orderItems.getBasketReview_1(this.order.getId_0());
                if ((this.basketReview == null)) {
                    stringBuffer.append_1("Order Items data error - does not exist for: ");
                    stringBuffer.append_1(this.order.getId_0());
                    stringBuffer.append_1("<br />");
                } else if ((this.basketReview.isValid_0() == false)) {
                    stringBuffer.append_1("Order Items data error - not valid for: ");
                    stringBuffer.append_1(this.order.getId_0());
                    stringBuffer.append_1("<br />");
                }
            }
            return ::jcall(stringBuffer, "toString_0");
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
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
    

    function getTransformInfoInterface_0() {
        return ::OrderView.getTransformInfoInterface_0.call(this);
    }
}


