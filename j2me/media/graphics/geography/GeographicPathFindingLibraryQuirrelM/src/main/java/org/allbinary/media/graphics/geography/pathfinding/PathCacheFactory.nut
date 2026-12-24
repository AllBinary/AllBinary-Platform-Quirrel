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
// package org.allbinary.media.graphics.geography.pathfinding

::PathCacheFactory <- class(::JObject) {
    static jclassname = "PathCacheFactory";
    static jpackage = "org.allbinary.media.graphics.geography.pathfinding";
    static jinterfaces = " ";
    static jclinitstate = [0, "PathCacheFactory"];
    basicArrayListUtil = null;
    hashtable = null;

    function initFields_PathCacheFactory() {
        this.basicArrayListUtil = ::BasicArrayListUtil.getInstance_0();
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
    }
    function staticGet_pathFactory() {
        if (::PathCacheFactory.jclinitstate[0] != 3) {
            ::jclinit(::PathCacheFactory);
            if (!("PathCacheFactory.pathFactory" in ::jstatic)) {
                ::jstatic["PathCacheFactory.pathFactory"] <- null;
                ::jstatic["PathCacheFactory.pathFactory"] <- ::PathCacheFactory().jinit_PathCacheFactory_0();
            }
        }
        return ::jstatic["PathCacheFactory.pathFactory"];
    }
    function staticSet_pathFactory(value) {
        if (::PathCacheFactory.jclinitstate[0] != 3) ::jclinit(::PathCacheFactory);
        ::jstatic["PathCacheFactory.pathFactory"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PathCacheFactory, ["pathFactory"]);
    }
    

    function jinit_PathCacheFactory_0() {
        if (::PathCacheFactory.jclinitstate[0] != 3) ::jclinit(::PathCacheFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PathCacheFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::PathCacheFactory.staticGet_pathFactory();
    }
    

    function getSize_0() {
        return this.hashtable.size_0();
    }
    

    function add_2(pathId, list) {
        this.hashtable.put_2(pathId, list);
    }
    

    function remove_1(pathId) {
        this.hashtable.remove_1(pathId);
    }
    

    function removeAll_0() {
        this.hashtable.clear_0();
        if ((this.hashtable.size_0() > 0)) {
            throw ::Exception().jinit_Exception_1("Did not clear");
        }
    }
    

    function getOrCreate_1(pathIdInteger) {
        local listCanBeNull = this.hashtable.get_1(pathIdInteger);
        if ((listCanBeNull == null)) {
            listCanBeNull = this.basicArrayListUtil.getImmutableInstance_0();
        }
        return listCanBeNull;
    }
}


