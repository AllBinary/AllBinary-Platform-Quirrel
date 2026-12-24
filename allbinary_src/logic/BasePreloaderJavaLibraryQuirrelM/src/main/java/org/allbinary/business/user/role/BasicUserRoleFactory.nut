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

::BasicUserRoleFactory <- class(::JObject) {
    static jclassname = "BasicUserRoleFactory";
    static jpackage = "org.allbinary.business.user.role";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicUserRoleFactory"];
    INACTIVITYTIMEOUT = 0;
    CUSTOMERTIMEOUT = 0;
    CUSTOMERMAXSESSIONTIME = 0;
    MAXSESSIONTIME = 0;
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

    function initFields_BasicUserRoleFactory() {
        this.INACTIVITYTIMEOUT = 360000000;
        this.CUSTOMERTIMEOUT = 360000000;
        this.CUSTOMERMAXSESSIONTIME = 360000000;
        this.MAXSESSIONTIME = 360000000;
        this.INSTALLER = ::BasicUserRole().jinit_BasicUserRole_4("Installer", 16, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
        this.ADMINISTRATOR = ::BasicUserRole().jinit_BasicUserRole_4("Administrator", 0, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
        this.CUSTOMER = ::BasicUserRole().jinit_BasicUserRole_5("CustomerUser", "Customer User", 1, this.CUSTOMERTIMEOUT, this.CUSTOMERMAXSESSIONTIME);
        this.SUBSCRIBERCUSTOMER = ::BasicUserRole().jinit_BasicUserRole_5("SubscriberUser", "Subscriber User", 2, this.CUSTOMERTIMEOUT, this.CUSTOMERMAXSESSIONTIME);
        this.WHOLESALECUSTOMER = ::BasicUserRole().jinit_BasicUserRole_5("WholesaleUser", "Wholesale User", 3, this.CUSTOMERTIMEOUT, this.CUSTOMERMAXSESSIONTIME);
        this.STOREMANAGER = ::BasicUserRole().jinit_BasicUserRole_5("StoreManager", "Store Manager", 4, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
        this.PRODUCTMANAGER = ::BasicUserRole().jinit_BasicUserRole_5("ProductManager", "Product Manager", 5, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
        this.CUSTOMERMANAGER = ::BasicUserRole().jinit_BasicUserRole_5("UserManager", "User Manager", 6, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
        this.PAYMENTMANAGER = ::BasicUserRole().jinit_BasicUserRole_5("PaymentManager", "Payment Manager", 7, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
        this.ORDERMANAGER = ::BasicUserRole().jinit_BasicUserRole_5("OrderManager", "Order Manager", 8, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
        this.WEBMANAGER = ::BasicUserRole().jinit_BasicUserRole_5("WebManager", "Web Manager", 9, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
        this.REVIEWER = ::BasicUserRole().jinit_BasicUserRole_4("Reviewer", 10, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
        this.SHIPPING = ::BasicUserRole().jinit_BasicUserRole_4("Shipping", 11, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
        this.ADJUSTER = ::BasicUserRole().jinit_BasicUserRole_4("Adjuster", 12, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
        this.WORKFLOWEDITOR = ::BasicUserRole().jinit_BasicUserRole_5("WorkFlowEditor", "WorkFlow Editor", 13, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
        this.WIZARD = ::BasicUserRole().jinit_BasicUserRole_5("WizardUser", "Wizard User", 14, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
        this.VIEWEDITOR = ::BasicUserRole().jinit_BasicUserRole_5("ViewEditor", "View Editor", 15, this.MAXSESSIONTIME, this.INACTIVITYTIMEOUT);
    }

    function jinit_BasicUserRoleFactory_0() {
        if (::BasicUserRoleFactory.jclinitstate[0] != 3) ::jclinit(::BasicUserRoleFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicUserRoleFactory();
        return this;
    }
    function staticGet_instance() {
        if (::BasicUserRoleFactory.jclinitstate[0] != 3) {
            ::jclinit(::BasicUserRoleFactory);
            if (!("BasicUserRoleFactory.instance" in ::jstatic)) {
                ::jstatic["BasicUserRoleFactory.instance"] <- null;
                ::jstatic["BasicUserRoleFactory.instance"] <- ::BasicUserRoleFactory().jinit_BasicUserRoleFactory_0();
            }
        }
        return ::jstatic["BasicUserRoleFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicUserRoleFactory.jclinitstate[0] != 3) ::jclinit(::BasicUserRoleFactory);
        ::jstatic["BasicUserRoleFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicUserRoleFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicUserRoleFactory.staticGet_instance();
    }
}


