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
// package org.allbinary.graphics.color

::BasicColorCacheFactory <- class(::JObject) {
    static jclassname = "BasicColorCacheFactory";
    static jpackage = "org.allbinary.graphics.color";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicColorCacheFactory"];
    hashtable = null;

    function initFields_BasicColorCacheFactory() {
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
    }
    function staticGet_instance() {
        if (::BasicColorCacheFactory.jclinitstate[0] != 3) {
            ::jclinit(::BasicColorCacheFactory);
            if (!("BasicColorCacheFactory.instance" in ::jstatic)) {
                ::jstatic["BasicColorCacheFactory.instance"] <- null;
                ::jstatic["BasicColorCacheFactory.instance"] <- ::BasicColorCacheFactory().jinit_BasicColorCacheFactory_0();
            }
        }
        return ::jstatic["BasicColorCacheFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::BasicColorCacheFactory.jclinitstate[0] != 3) ::jclinit(::BasicColorCacheFactory);
        ::jstatic["BasicColorCacheFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicColorCacheFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BasicColorCacheFactory.staticGet_instance();
    }
    

    function jinit_BasicColorCacheFactory_0() {
        if (::BasicColorCacheFactory.jclinitstate[0] != 3) ::jclinit(::BasicColorCacheFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicColorCacheFactory();
        return this;
    }
    

    function add_1(basicDefaultColor) {
        this.hashtable.put_2(::jcall(basicDefaultColor, "intValue_0"), basicDefaultColor);
    }
    

    function getAndOrCreate_1(integer) {
        local basicColor = this.hashtable.get_1(integer);
        if ((basicColor == null)) {
            basicColor = ::BasicColorFactory.getInstance_0().createInstance_1(::jcall(integer, "intValue_0"));
            this.hashtable.put_2(integer, basicColor);
        }
        return basicColor;
    }
}


