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
    hashtable = null;

    function initFields_InGameFeatureChoiceGroups() {
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
    }
    function staticGet_gameFeatureChoiceGroupsExclusive() {
        if (!("InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive" in ::jstatic)) {
            ::jstatic["InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive"] <- null;
            ::jstatic["InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive"] <- ::InGameFeatureChoiceGroups().jinit_InGameFeatureChoiceGroups_0();
        }
        return ::jstatic["InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive"];
    }
    function staticSet_gameFeatureChoiceGroupsExclusive(value) {
        ::jstatic["InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive"] <- value;
        return value;
    };
    function staticGet_gameFeatureChoiceGroupsMultiple() {
        if (!("InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple" in ::jstatic)) {
            ::jstatic["InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple"] <- null;
            ::jstatic["InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple"] <- ::InGameFeatureChoiceGroups().jinit_InGameFeatureChoiceGroups_0();
        }
        return ::jstatic["InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple"];
    }
    function staticSet_gameFeatureChoiceGroupsMultiple(value) {
        ::jstatic["InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple"] <- value;
        return value;
    };
    

    function jinit_InGameFeatureChoiceGroups_0() {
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


