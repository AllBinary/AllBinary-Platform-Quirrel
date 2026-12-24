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

::GameFeatureChoiceGroups <- class(::JObject) {
    static jclassname = "GameFeatureChoiceGroups";
    static jpackage = "org.allbinary.game.configuration.feature";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameFeatureChoiceGroups"];
    hashtable = null;

    function initFields_GameFeatureChoiceGroups() {
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
    }
    function staticGet_gameFeatureChoiceGroupsExclusive() {
        if (::GameFeatureChoiceGroups.jclinitstate[0] != 3) {
            ::jclinit(::GameFeatureChoiceGroups);
            if (!("GameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive" in ::jstatic)) {
                ::jstatic["GameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive"] <- null;
                ::jstatic["GameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive"] <- ::GameFeatureChoiceGroups().jinit_GameFeatureChoiceGroups_0();
            }
        }
        return ::jstatic["GameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive"];
    }
    function staticSet_gameFeatureChoiceGroupsExclusive(value) {
        if (::GameFeatureChoiceGroups.jclinitstate[0] != 3) ::jclinit(::GameFeatureChoiceGroups);
        ::jstatic["GameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive"] <- value;
        return value;
    };
    function staticGet_gameFeatureChoiceGroupsMultiple() {
        if (::GameFeatureChoiceGroups.jclinitstate[0] != 3) {
            ::jclinit(::GameFeatureChoiceGroups);
            if (!("GameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple" in ::jstatic)) {
                ::jstatic["GameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple"] <- null;
                ::jstatic["GameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple"] <- ::GameFeatureChoiceGroups().jinit_GameFeatureChoiceGroups_0();
            }
        }
        return ::jstatic["GameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple"];
    }
    function staticSet_gameFeatureChoiceGroupsMultiple(value) {
        if (::GameFeatureChoiceGroups.jclinitstate[0] != 3) ::jclinit(::GameFeatureChoiceGroups);
        ::jstatic["GameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameFeatureChoiceGroups, ["gameFeatureChoiceGroupsExclusive", "gameFeatureChoiceGroupsMultiple"]);
    }
    

    function jinit_GameFeatureChoiceGroups_0() {
        if (::GameFeatureChoiceGroups.jclinitstate[0] != 3) ::jclinit(::GameFeatureChoiceGroups);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameFeatureChoiceGroups();
        return this;
    }
    

    function getExclusiveInstance_0() {
        return ::GameFeatureChoiceGroups.staticGet_gameFeatureChoiceGroupsExclusive();
    }
    

    function getMultipleInstance_0() {
        return ::GameFeatureChoiceGroups.staticGet_gameFeatureChoiceGroupsMultiple();
    }
    

    function get_0() {
        return this.hashtable;
    }
    

    function add_2(name, list) {
        this.hashtable.put_2(name, list);
    }
}


