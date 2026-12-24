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
// package org.allbinary.business.context.modules.storefront.statistics.users

::StoreFrontUsersStatisticsData <- class(::JObject) {
    static jclassname = "StoreFrontUsersStatisticsData";
    static jpackage = "org.allbinary.business.context.modules.storefront.statistics.users";
    static jinterfaces = " ";
    static jclinitstate = [0, "StoreFrontUsersStatisticsData"];
    NAME = null;
    NUMBEROFUSERS = null;

    function initFields_StoreFrontUsersStatisticsData() {
        this.NAME = "STOREFRONT_USERS_STATISTICS_NAME";
        this.NUMBEROFUSERS = "STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS";
    }
    function staticGet_instance() {
        if (::StoreFrontUsersStatisticsData.jclinitstate[0] != 3) {
            ::jclinit(::StoreFrontUsersStatisticsData);
            if (!("StoreFrontUsersStatisticsData.instance" in ::jstatic)) {
                ::jstatic["StoreFrontUsersStatisticsData.instance"] <- null;
                ::jstatic["StoreFrontUsersStatisticsData.instance"] <- ::StoreFrontUsersStatisticsData().jinit_StoreFrontUsersStatisticsData_0();
            }
        }
        return ::jstatic["StoreFrontUsersStatisticsData.instance"];
    }
    function staticSet_instance(value) {
        if (::StoreFrontUsersStatisticsData.jclinitstate[0] != 3) ::jclinit(::StoreFrontUsersStatisticsData);
        ::jstatic["StoreFrontUsersStatisticsData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StoreFrontUsersStatisticsData, ["instance"]);
    }
    

    function jinit_StoreFrontUsersStatisticsData_0() {
        if (::StoreFrontUsersStatisticsData.jclinitstate[0] != 3) ::jclinit(::StoreFrontUsersStatisticsData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontUsersStatisticsData();
        return this;
    }
    

    function getInstance_0() {
        return ::StoreFrontUsersStatisticsData.staticGet_instance();
    }
}


