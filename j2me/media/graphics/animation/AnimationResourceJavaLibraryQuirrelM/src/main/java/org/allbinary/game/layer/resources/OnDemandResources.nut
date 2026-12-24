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
// package org.allbinary.game.layer.resources

::OnDemandResources <- class(::JObject) {
    static jclassname = "OnDemandResources";
    static jpackage = "org.allbinary.game.layer.resources";
    static jinterfaces = " ";
    static jclinitstate = [0, "OnDemandResources"];
    logUtil = null;

    function initFields_OnDemandResources() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_NULL_ON_DEMAND_RESOURCES() {
        if (::OnDemandResources.jclinitstate[0] != 3) {
            ::jclinit(::OnDemandResources);
            if (!("OnDemandResources.NULL_ON_DEMAND_RESOURCES" in ::jstatic)) {
                ::jstatic["OnDemandResources.NULL_ON_DEMAND_RESOURCES"] <- null;
                ::jstatic["OnDemandResources.NULL_ON_DEMAND_RESOURCES"] <- ::OnDemandResources().jinit_OnDemandResources_0();
            }
        }
        return ::jstatic["OnDemandResources.NULL_ON_DEMAND_RESOURCES"];
    }
    function staticSet_NULL_ON_DEMAND_RESOURCES(value) {
        if (::OnDemandResources.jclinitstate[0] != 3) ::jclinit(::OnDemandResources);
        ::jstatic["OnDemandResources.NULL_ON_DEMAND_RESOURCES"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::OnDemandResources, ["NULL_ON_DEMAND_RESOURCES"]);
    }
    

    function jinit_OnDemandResources_0() {
        if (::OnDemandResources.jclinitstate[0] != 3) ::jclinit(::OnDemandResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OnDemandResources();
        return this;
    }
    

    function waitFor_0() {
    }
    

    function init_0() {
    }
    

    function initAt_5(imageCache, resourceAnimationInterfaceFactoryInterfaceFactory, portion, loadingString, index) {
        return 0;
    }
}


