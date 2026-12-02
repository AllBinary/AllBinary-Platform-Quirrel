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
// package org.allbinary.game.resource

::ResourceRelativeRelationshipFactory <- class(::JObject) {
    static jclassname = "ResourceRelativeRelationshipFactory";
    static jpackage = "org.allbinary.game.resource";
    static jinterfaces = " ResourceRelativeRelationshipFactoryInterface ";
    basicArrayListUtil = null;
    hashtable = null;
    initialized = false;

    function initFields_ResourceRelativeRelationshipFactory() {
        this.basicArrayListUtil = ::BasicArrayListUtil.getInstance_0();
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
        this.initialized = false;
    }

    function jinit_ResourceRelativeRelationshipFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ResourceRelativeRelationshipFactory();
        return this;
    }
    

    function init_1(level) {
        this.setInitialized_1(true);
    }
    

    function getResourceRelativeRelationshipList_1(resource) {
        local listCanBeNull = this.hashtable.get_1(resource);
        if ((listCanBeNull == null)) {
            return this.basicArrayListUtil.getImmutableInstance_0();
        }
        return listCanBeNull;
    }
    

    function addResourceRelativeRelationship_2(resource, hardPoint) {
        local list = this.getResourceRelativeRelationshipList_1(resource);
        if ((list == this.basicArrayListUtil.getImmutableInstance_0())) {
            list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        }
        list.add_1(hardPoint);
        this.hashtable.put_2(resource, list);
    }
    

    function isLoadingLevel_1(level) {
        return false;
    }
    

    function isFeature_0() {
        return false;
    }
    

    function setInitialized_1(initialized) {
        this.initialized = initialized;
    }
    

    function isInitialized_0() {
        return this.initialized;
    }
}


