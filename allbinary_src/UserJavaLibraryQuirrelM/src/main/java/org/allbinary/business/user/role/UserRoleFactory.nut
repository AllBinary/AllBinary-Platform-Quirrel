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
// package org.allbinary.business.user.role

::UserRoleFactory <- class(::JObject) {
    static jclassname = "UserRoleFactory";
    static jpackage = "org.allbinary.business.user.role";
    static jinterfaces = " ";
    static jclinitstate = [0, "UserRoleFactory"];
    basicUserRoleFactory = null;
    INSTALLER = null;
    ADMINISTRATOR = null;
    CUSTOMER = null;
    SUBSCRIBERCUSTOMER = null;
    WHOLESALECUSTOMER = null;
    STOREMANAGER = null;
    PRODUCTMANAGER = null;
    CUSTOMERMANAGER = null;
    PAYMENTMANAGER = null;
    ORDERMANAGER = null;
    WEBMANAGER = null;
    REVIEWER = null;
    SHIPPING = null;
    ADJUSTER = null;
    WORKFLOWEDITOR = null;
    WIZARD = null;
    VIEWEDITOR = null;

    function initFields_UserRoleFactory() {
        this.basicUserRoleFactory = ::BasicUserRoleFactory.getInstance_0();
        this.INSTALLER = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.INSTALLER, null);
        this.ADMINISTRATOR = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.ADMINISTRATOR, ::AdminUserFactory().jinit_AdminUserFactory_0());
        this.CUSTOMER = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.CUSTOMER, ::UserFactory().jinit_UserFactory_0());
        this.SUBSCRIBERCUSTOMER = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.SUBSCRIBERCUSTOMER, ::SubscriberUserFactory().jinit_SubscriberUserFactory_0());
        this.WHOLESALECUSTOMER = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.WHOLESALECUSTOMER, ::WholesaleUserFactory().jinit_WholesaleUserFactory_0());
        this.STOREMANAGER = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.STOREMANAGER, ::StoreAdminUserFactory().jinit_StoreAdminUserFactory_0());
        this.PRODUCTMANAGER = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.PRODUCTMANAGER, ::ProductStoreAdminUserFactory().jinit_ProductStoreAdminUserFactory_0());
        this.CUSTOMERMANAGER = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.CUSTOMERMANAGER, ::CustomerStoreAdminUserFactory().jinit_CustomerStoreAdminUserFactory_0());
        this.PAYMENTMANAGER = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.PAYMENTMANAGER, ::PaymentStoreAdminUserFactory().jinit_PaymentStoreAdminUserFactory_0());
        this.ORDERMANAGER = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.ORDERMANAGER, ::OrderStoreAdminUserFactory().jinit_OrderStoreAdminUserFactory_0());
        this.WEBMANAGER = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.WEBMANAGER, ::WebStoreAdminUserFactory().jinit_WebStoreAdminUserFactory_0());
        this.REVIEWER = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.REVIEWER, ::ReviewOrderStoreAdminUserFactory().jinit_ReviewOrderStoreAdminUserFactory_0());
        this.SHIPPING = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.SHIPPING, ::ShipOrderStoreAdminUserFactory().jinit_ShipOrderStoreAdminUserFactory_0());
        this.ADJUSTER = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.ADJUSTER, ::AdjustOrderStoreAdminUserFactory().jinit_AdjustOrderStoreAdminUserFactory_0());
        this.WORKFLOWEDITOR = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.WORKFLOWEDITOR, ::WorkflowEditorWebStoreAdminUserFactory().jinit_WorkflowEditorWebStoreAdminUserFactory_0());
        this.WIZARD = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.WIZARD, ::WizardWebStoreAdminUserFactory().jinit_WizardWebStoreAdminUserFactory_0());
        this.VIEWEDITOR = ::UserRoleB().jinit_UserRoleB_2(this.basicUserRoleFactory.VIEWEDITOR, ::ViewEditorWebStoreAdminUserFactory().jinit_ViewEditorWebStoreAdminUserFactory_0());
    }

    function jinit_UserRoleFactory_0() {
        if (::UserRoleFactory.jclinitstate[0] != 3) ::jclinit(::UserRoleFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserRoleFactory();
        return this;
    }
    function staticGet_instance() {
        if (::UserRoleFactory.jclinitstate[0] != 3) {
            ::jclinit(::UserRoleFactory);
            if (!("UserRoleFactory.instance" in ::jstatic)) {
                ::jstatic["UserRoleFactory.instance"] <- null;
                ::jstatic["UserRoleFactory.instance"] <- ::UserRoleFactory().jinit_UserRoleFactory_0();
            }
        }
        return ::jstatic["UserRoleFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::UserRoleFactory.jclinitstate[0] != 3) ::jclinit(::UserRoleFactory);
        ::jstatic["UserRoleFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UserRoleFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::UserRoleFactory.staticGet_instance();
    }
}


