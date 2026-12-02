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

::OnDemandResourcesFactory <- class(::JObject) {
    static jclassname = "OnDemandResourcesFactory";
    static jpackage = "org.allbinary.game.layer.resources";
    static jinterfaces = " ";

    function initFields_OnDemandResourcesFactory() {
    }

    function jinit_OnDemandResourcesFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OnDemandResourcesFactory();
        return this;
    }
    

    function size_0() {
        return 0;
    }
    

    function remove_1(layerId) {
        return ::OnDemandResources.staticGet_NULL_ON_DEMAND_RESOURCES();
    }
}


