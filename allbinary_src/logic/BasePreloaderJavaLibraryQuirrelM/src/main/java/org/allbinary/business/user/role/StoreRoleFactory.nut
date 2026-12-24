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

::StoreRoleFactory <- class(::JObject) {
    static jclassname = "StoreRoleFactory";
    static jpackage = "org.allbinary.business.user.role";
    static jinterfaces = " ";
    static jclinitstate = [0, "StoreRoleFactory"];
    roles = null;
    subscriberRoles = null;
    wholesaleRoles = null;

    function initFields_StoreRoleFactory() {
        this.roles = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.subscriberRoles = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.wholesaleRoles = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    function staticGet_instance() {
        if (::StoreRoleFactory.jclinitstate[0] != 3) {
            ::jclinit(::StoreRoleFactory);
            if (!("StoreRoleFactory.instance" in ::jstatic)) {
                ::jstatic["StoreRoleFactory.instance"] <- null;
                ::jstatic["StoreRoleFactory.instance"] <- ::StoreRoleFactory().jinit_StoreRoleFactory_0();
            }
        }
        return ::jstatic["StoreRoleFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::StoreRoleFactory.jclinitstate[0] != 3) ::jclinit(::StoreRoleFactory);
        ::jstatic["StoreRoleFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StoreRoleFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StoreRoleFactory.staticGet_instance();
    }
    

    function jinit_StoreRoleFactory_0() {
        if (::StoreRoleFactory.jclinitstate[0] != 3) ::jclinit(::StoreRoleFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreRoleFactory();
        local basicUserRoleFactory = ::BasicUserRoleFactory.getInstance_0();
        this.roles.add_1(basicUserRoleFactory.CUSTOMER);
        this.roles.add_1(basicUserRoleFactory.SUBSCRIBERCUSTOMER);
        this.roles.add_1(basicUserRoleFactory.WHOLESALECUSTOMER);
        this.subscriberRoles.add_1(basicUserRoleFactory.SUBSCRIBERCUSTOMER);
        this.wholesaleRoles.add_1(basicUserRoleFactory.WHOLESALECUSTOMER);
        return this;
    }
    

    function getRoles_0() {
        return this.roles;
    }
    

    function getSubscriberRoles_0() {
        return this.subscriberRoles;
    }
    

    function getWholesaleRoles_0() {
        return this.wholesaleRoles;
    }
}


