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
// package org.allbinary.business.context.modules.storefront.statistics

::StoreFrontStatisticsData <- class(::JObject) {
    static jclassname = "StoreFrontStatisticsData";
    static jpackage = "org.allbinary.business.context.modules.storefront.statistics";
    static jinterfaces = " ";
    static jclinitstate = [0, "StoreFrontStatisticsData"];
    NAME = null;

    function initFields_StoreFrontStatisticsData() {
        this.NAME = "STOREFRONT_STATISTICS_NAME";
    }
    function staticGet_instance() {
        if (::StoreFrontStatisticsData.jclinitstate[0] != 3) {
            ::jclinit(::StoreFrontStatisticsData);
            if (!("StoreFrontStatisticsData.instance" in ::jstatic)) {
                ::jstatic["StoreFrontStatisticsData.instance"] <- null;
                ::jstatic["StoreFrontStatisticsData.instance"] <- ::StoreFrontStatisticsData().jinit_StoreFrontStatisticsData_0();
            }
        }
        return ::jstatic["StoreFrontStatisticsData.instance"];
    }
    function staticSet_instance(value) {
        if (::StoreFrontStatisticsData.jclinitstate[0] != 3) ::jclinit(::StoreFrontStatisticsData);
        ::jstatic["StoreFrontStatisticsData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StoreFrontStatisticsData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StoreFrontStatisticsData.staticGet_instance();
    }
    

    function jinit_StoreFrontStatisticsData_0() {
        if (::StoreFrontStatisticsData.jclinitstate[0] != 3) ::jclinit(::StoreFrontStatisticsData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontStatisticsData();
        return this;
    }
}


