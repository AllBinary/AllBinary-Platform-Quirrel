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
// package org.allbinary.game.ag.layer.pickup.points

::PointsResources <- class(::JObject) {
    static jclassname = "PointsResources";
    static jpackage = "org.allbinary.game.ag.layer.pickup.points";
    static jinterfaces = " ";
    static jclinitstate = [0, "PointsResources"];
    RESOURCE = null;
    RESOURCE_2 = null;
    RESOURCE_3 = null;
    RESOURCE_4 = null;

    function initFields_PointsResources() {
        this.RESOURCE = "points_drop_20_by_20.png";
        this.RESOURCE_2 = "points_2_drop_20_by_20.png";
        this.RESOURCE_3 = "points_3_drop_20_by_20.png";
        this.RESOURCE_4 = "points_4_drop_20_by_20.png";
    }
    function staticGet_SINGLETON() {
        if (::PointsResources.jclinitstate[0] != 3) {
            ::jclinit(::PointsResources);
            if (!("PointsResources.SINGLETON" in ::jstatic)) {
                ::jstatic["PointsResources.SINGLETON"] <- null;
                ::jstatic["PointsResources.SINGLETON"] <- ::PointsResources().jinit_PointsResources_0();
            }
        }
        return ::jstatic["PointsResources.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::PointsResources.jclinitstate[0] != 3) ::jclinit(::PointsResources);
        ::jstatic["PointsResources.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PointsResources, ["SINGLETON"]);
    }
    

    function jinit_PointsResources_0() {
        if (::PointsResources.jclinitstate[0] != 3) ::jclinit(::PointsResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PointsResources();
        return this;
    }
    

    function getInstance_0() {
        return ::PointsResources.staticGet_SINGLETON();
    }
}


