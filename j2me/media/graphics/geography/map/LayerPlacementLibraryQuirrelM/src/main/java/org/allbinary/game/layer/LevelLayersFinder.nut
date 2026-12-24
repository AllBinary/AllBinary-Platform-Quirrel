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
// package org.allbinary.game.layer

::LevelLayersFinder <- class(::JObject) {
    static jclassname = "LevelLayersFinder";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "LevelLayersFinder"];
    enumerationUtil = null;

    function initFields_LevelLayersFinder() {
        this.enumerationUtil = ::EnumerationUtil.getInstance_0();
    }

    function jinit_LevelLayersFinder_0() {
        if (::LevelLayersFinder.jclinitstate[0] != 3) ::jclinit(::LevelLayersFinder);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LevelLayersFinder();
        return this;
    }
    function staticGet_instance() {
        if (::LevelLayersFinder.jclinitstate[0] != 3) {
            ::jclinit(::LevelLayersFinder);
            if (!("LevelLayersFinder.instance" in ::jstatic)) {
                ::jstatic["LevelLayersFinder.instance"] <- null;
                ::jstatic["LevelLayersFinder.instance"] <- ::LevelLayersFinder().jinit_LevelLayersFinder_0();
            }
        }
        return ::jstatic["LevelLayersFinder.instance"];
    }
    function staticSet_instance(value) {
        if (::LevelLayersFinder.jclinitstate[0] != 3) ::jclinit(::LevelLayersFinder);
        ::jstatic["LevelLayersFinder.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LevelLayersFinder, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LevelLayersFinder.staticGet_instance();
    }
    

    function get_1(hashtable) {
        local smallIntegerSingletonFactory = ::SmallIntegerSingletonFactory.getInstance_0();
        local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local enumeration = hashtable.keys_0();
        local layerHashtableCanBeNull = null;
        local integerCanBeNull = null;
        local cachedIntegerCanBeNull = null;
        while (this.enumerationUtil.hasMoreElements_1(enumeration)) {
            layerHashtableCanBeNull = hashtable.get_1(this.enumerationUtil.nextElement_1(enumeration));
            integerCanBeNull = layerHashtableCanBeNull.get_1(::Layer.staticGet_ID());
            cachedIntegerCanBeNull = smallIntegerSingletonFactory.getAt_1(::jcall(integerCanBeNull, "intValue_0"));
            if (!::jcall(list, "contains_1", cachedIntegerCanBeNull)) {
                list.add_1(cachedIntegerCanBeNull);
            }
        }
        return list;
    }
}


