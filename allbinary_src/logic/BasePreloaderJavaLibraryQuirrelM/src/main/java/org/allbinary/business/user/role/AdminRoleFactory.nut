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

::AdminRoleFactory <- class(::JObject) {
    static jclassname = "AdminRoleFactory";
    static jpackage = "org.allbinary.business.user.role";
    static jinterfaces = " ";
    static jclinitstate = [0, "AdminRoleFactory"];
    adminRoles = null;
    storeAdminRoles = null;
    storeManagementRoles = null;
    productManagementRoles = null;
    reviewManagementRoles = null;
    customerManagementRoles = null;
    workflowManagementRoles = null;
    orderManagementRoles = null;
    adjusterManagementRoles = null;
    shippingManagementRoles = null;
    webManagementRoles = null;

    function initFields_AdminRoleFactory() {
        this.adminRoles = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.storeAdminRoles = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.storeManagementRoles = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.productManagementRoles = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.reviewManagementRoles = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.customerManagementRoles = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.workflowManagementRoles = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.orderManagementRoles = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.adjusterManagementRoles = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.shippingManagementRoles = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.webManagementRoles = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_instance() {
        if (::AdminRoleFactory.jclinitstate[0] != 3) {
            ::jclinit(::AdminRoleFactory);
            if (!("AdminRoleFactory.instance" in ::jstatic)) {
                ::jstatic["AdminRoleFactory.instance"] <- null;
                ::jstatic["AdminRoleFactory.instance"] <- ::AdminRoleFactory().jinit_AdminRoleFactory_0();
            }
        }
        return ::jstatic["AdminRoleFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::AdminRoleFactory.jclinitstate[0] != 3) ::jclinit(::AdminRoleFactory);
        ::jstatic["AdminRoleFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AdminRoleFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AdminRoleFactory.staticGet_instance();
    }
    

    function jinit_AdminRoleFactory_0() {
        if (::AdminRoleFactory.jclinitstate[0] != 3) ::jclinit(::AdminRoleFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AdminRoleFactory();
        local basicUserRoleFactory = ::BasicUserRoleFactory.getInstance_0();
        this.adminRoles.add_1(basicUserRoleFactory.ADMINISTRATOR);
        this.storeAdminRoles.add_1(basicUserRoleFactory.ADMINISTRATOR);
        this.storeAdminRoles.add_1(basicUserRoleFactory.STOREMANAGER);
        this.storeManagementRoles.add_1(basicUserRoleFactory.ADMINISTRATOR);
        this.storeManagementRoles.add_1(basicUserRoleFactory.STOREMANAGER);
        this.storeManagementRoles.add_1(basicUserRoleFactory.CUSTOMERMANAGER);
        this.storeManagementRoles.add_1(basicUserRoleFactory.ADJUSTER);
        this.storeManagementRoles.add_1(basicUserRoleFactory.PRODUCTMANAGER);
        this.storeManagementRoles.add_1(basicUserRoleFactory.REVIEWER);
        this.storeManagementRoles.add_1(basicUserRoleFactory.SHIPPING);
        this.productManagementRoles.add_1(basicUserRoleFactory.ADMINISTRATOR);
        this.productManagementRoles.add_1(basicUserRoleFactory.STOREMANAGER);
        this.productManagementRoles.add_1(basicUserRoleFactory.PRODUCTMANAGER);
        this.reviewManagementRoles.add_1(basicUserRoleFactory.ADMINISTRATOR);
        this.reviewManagementRoles.add_1(basicUserRoleFactory.STOREMANAGER);
        this.reviewManagementRoles.add_1(basicUserRoleFactory.REVIEWER);
        this.customerManagementRoles.add_1(basicUserRoleFactory.ADMINISTRATOR);
        this.customerManagementRoles.add_1(basicUserRoleFactory.STOREMANAGER);
        this.customerManagementRoles.add_1(basicUserRoleFactory.CUSTOMERMANAGER);
        this.workflowManagementRoles.add_1(basicUserRoleFactory.ADMINISTRATOR);
        this.workflowManagementRoles.add_1(basicUserRoleFactory.STOREMANAGER);
        this.workflowManagementRoles.add_1(basicUserRoleFactory.WORKFLOWEDITOR);
        this.orderManagementRoles.add_1(basicUserRoleFactory.ADMINISTRATOR);
        this.orderManagementRoles.add_1(basicUserRoleFactory.STOREMANAGER);
        this.adjusterManagementRoles.add_1(basicUserRoleFactory.ADMINISTRATOR);
        this.adjusterManagementRoles.add_1(basicUserRoleFactory.STOREMANAGER);
        this.adjusterManagementRoles.add_1(basicUserRoleFactory.ADJUSTER);
        this.shippingManagementRoles.add_1(basicUserRoleFactory.ADMINISTRATOR);
        this.shippingManagementRoles.add_1(basicUserRoleFactory.STOREMANAGER);
        this.shippingManagementRoles.add_1(basicUserRoleFactory.SHIPPING);
        this.webManagementRoles.add_1(basicUserRoleFactory.ADMINISTRATOR);
        this.webManagementRoles.add_1(basicUserRoleFactory.STOREMANAGER);
        this.webManagementRoles.add_1(basicUserRoleFactory.WEBMANAGER);
        this.webManagementRoles.add_1(basicUserRoleFactory.WORKFLOWEDITOR);
        this.webManagementRoles.add_1(basicUserRoleFactory.VIEWEDITOR);
        return this;
    }
    

    function getProductManagementRoles_0() {
        return this.productManagementRoles;
    }
    

    function getAdminRoles_0() {
        return this.adminRoles;
    }
    

    function getStoreAdminRoles_0() {
        return this.storeAdminRoles;
    }
    

    function getStoreManagementRoles_0() {
        return this.storeManagementRoles;
    }
    

    function getReviewManagementRoles_0() {
        return this.reviewManagementRoles;
    }
    

    function getCustomerManagementRoles_0() {
        return this.customerManagementRoles;
    }
    

    function getWorkflowManagementRoles_0() {
        return this.workflowManagementRoles;
    }
    

    function getWebManagementRoles_0() {
        return this.webManagementRoles;
    }
    

    function getShippingManagementRoles_0() {
        return this.shippingManagementRoles;
    }
    

    function getAdjusterManagementRoles_0() {
        return this.adjusterManagementRoles;
    }
    

    function getOrderManagementRoles_0() {
        return this.orderManagementRoles;
    }
}


