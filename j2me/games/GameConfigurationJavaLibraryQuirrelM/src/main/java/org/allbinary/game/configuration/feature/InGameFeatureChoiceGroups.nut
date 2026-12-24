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

::InGameFeatureChoiceGroups <- class(::JObject) {
    static jclassname = "InGameFeatureChoiceGroups";
    static jpackage = "org.allbinary.game.configuration.feature";
    static jinterfaces = " ";
    static jclinitstate = [0, "InGameFeatureChoiceGroups"];
    hashtable = null;

    function initFields_InGameFeatureChoiceGroups() {
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
    }
    function staticGet_gameFeatureChoiceGroupsExclusive() {
        if (::InGameFeatureChoiceGroups.jclinitstate[0] != 3) {
            ::jclinit(::InGameFeatureChoiceGroups);
            if (!("InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive" in ::jstatic)) {
                ::jstatic["InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive"] <- null;
                ::jstatic["InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive"] <- ::InGameFeatureChoiceGroups().jinit_InGameFeatureChoiceGroups_0();
            }
        }
        return ::jstatic["InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive"];
    }
    function staticSet_gameFeatureChoiceGroupsExclusive(value) {
        if (::InGameFeatureChoiceGroups.jclinitstate[0] != 3) ::jclinit(::InGameFeatureChoiceGroups);
        ::jstatic["InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive"] <- value;
        return value;
    };
    function staticGet_gameFeatureChoiceGroupsMultiple() {
        if (::InGameFeatureChoiceGroups.jclinitstate[0] != 3) {
            ::jclinit(::InGameFeatureChoiceGroups);
            if (!("InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple" in ::jstatic)) {
                ::jstatic["InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple"] <- null;
                ::jstatic["InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple"] <- ::InGameFeatureChoiceGroups().jinit_InGameFeatureChoiceGroups_0();
            }
        }
        return ::jstatic["InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple"];
    }
    function staticSet_gameFeatureChoiceGroupsMultiple(value) {
        if (::InGameFeatureChoiceGroups.jclinitstate[0] != 3) ::jclinit(::InGameFeatureChoiceGroups);
        ::jstatic["InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InGameFeatureChoiceGroups, ["gameFeatureChoiceGroupsExclusive", "gameFeatureChoiceGroupsMultiple"]);
    }
    

    function jinit_InGameFeatureChoiceGroups_0() {
        if (::InGameFeatureChoiceGroups.jclinitstate[0] != 3) ::jclinit(::InGameFeatureChoiceGroups);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InGameFeatureChoiceGroups();
        return this;
    }
    

    function getExclusiveInstance_0() {
        return ::InGameFeatureChoiceGroups.staticGet_gameFeatureChoiceGroupsExclusive();
    }
    

    function getMultipleInstance_0() {
        return ::InGameFeatureChoiceGroups.staticGet_gameFeatureChoiceGroupsMultiple();
    }
    

    function get_0() {
        return this.hashtable;
    }
    

    function add_2(name, list) {
        this.hashtable.put_2(name, list);
    }
}


