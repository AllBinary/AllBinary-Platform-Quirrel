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
// package org.allbinary.game.configuration.feature

::Feature <- class(::JObject) {
    static jclassname = "Feature";
    static jpackage = "org.allbinary.game.configuration.feature";
    static jinterfaces = " ";
    static jclinitstate = [0, "Feature"];
    name = null;

    function initFields_Feature() {
        ;
    }
    function staticGet_hashtable() {
        if (::Feature.jclinitstate[0] != 3) {
            ::jclinit(::Feature);
            if (!("Feature.hashtable" in ::jstatic)) {
                ::jstatic["Feature.hashtable"] <- null;
                ::jstatic["Feature.hashtable"] <- ::StdUtil.getInstance_0().createHashtable_0();
            }
        }
        return ::jstatic["Feature.hashtable"];
    }
    function staticSet_hashtable(value) {
        if (::Feature.jclinitstate[0] != 3) ::jclinit(::Feature);
        ::jstatic["Feature.hashtable"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Feature, ["hashtable"]);
    }
    

    function jinit_Feature_1(name) {
        if (::Feature.jclinitstate[0] != 3) ::jclinit(::Feature);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Feature();
        this.name = name;
        ::Feature.add_2(name, this);
        ::ChangedGameFeatureListener.getInstance_0().add_1(this);
        return this;
    }
    

    function getInstance_1(name) {
        if (::Feature.jclinitstate[0] != 3) ::jclinit(::Feature);
        return ::Feature.staticGet_hashtable().get_1(name);
    }
    

    function add_2(name, gameFeature) {
        if (::Feature.jclinitstate[0] != 3) ::jclinit(::Feature);
        ::Feature.staticGet_hashtable().put_2(name, gameFeature);
    }
    

    function toString_0() {
        return this.getName_0();
    }
    

    function getName_0() {
        return this.name;
    }
}


