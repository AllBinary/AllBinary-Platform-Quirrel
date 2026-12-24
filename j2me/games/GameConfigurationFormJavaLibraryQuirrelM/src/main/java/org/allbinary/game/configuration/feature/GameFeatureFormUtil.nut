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

::GameFeatureFormUtil <- class(::JObject) {
    static jclassname = "GameFeatureFormUtil";
    static jpackage = "org.allbinary.game.configuration.feature";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameFeatureFormUtil"];
    logUtil = null;
    meUtil = null;

    function initFields_GameFeatureFormUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.meUtil = ::MIDPUtil.getInstance_0();
    }

    function jinit_GameFeatureFormUtil_0() {
        if (::GameFeatureFormUtil.jclinitstate[0] != 3) ::jclinit(::GameFeatureFormUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameFeatureFormUtil();
        return this;
    }
    function staticGet_instance() {
        if (::GameFeatureFormUtil.jclinitstate[0] != 3) {
            ::jclinit(::GameFeatureFormUtil);
            if (!("GameFeatureFormUtil.instance" in ::jstatic)) {
                ::jstatic["GameFeatureFormUtil.instance"] <- null;
                ::jstatic["GameFeatureFormUtil.instance"] <- ::GameFeatureFormUtil().jinit_GameFeatureFormUtil_0();
            }
        }
        return ::jstatic["GameFeatureFormUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::GameFeatureFormUtil.jclinitstate[0] != 3) ::jclinit(::GameFeatureFormUtil);
        ::jstatic["GameFeatureFormUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameFeatureFormUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameFeatureFormUtil.staticGet_instance();
    }
    

    function getChoiceGroup_3(hashtable, name, option) {
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        local choiceGroup = ::ChoiceGroup().jinit_ChoiceGroup_4(name, option, ::StringUtil.getInstance_0().getArrayInstance_0(), ::NullImage.staticGet_NULL_IMAGE_ARRAY());
        local list = hashtable.get_1(name);
        local features = ::Features.getInstance_0();
        local ADD_CHOICE = ": Adding Choice: ";
        local GET_CHOICE_GROUP = "getChoiceGroup";
        local size = list.size_0();
        for (local index = 0; (index < size); index++) {
            local gameFeature = list.objectArray[index];
            stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
            this.logUtil.putF_3(::jcall(stringMaker.append_1(name).append_1(ADD_CHOICE).append_1(::jcall(gameFeature, "toString_0")), "toString_0"), this, GET_CHOICE_GROUP);
            choiceGroup.append_2(::jcall(gameFeature, "toString_0"), ::NullImage.staticGet_NULL_IMAGE());
            if (features.isFeature_1(gameFeature)) {
                choiceGroup.setSelectedIndex_2(index, true);
            }
        }
        return choiceGroup;
    }
    

    function addChoiceGroup_3(form, hashtable, option) {
        local stringMaker = ::StringMaker().jinit_StringMaker_0();
        local ADDING_CHOICE_GROUP = "Adding Choice Group: ";
        local ADD_CHOICE_GROUP = "addChoiceGroup";
        local size = hashtable.size_0();
        local objectArray = ::HashtableUtil.getInstance_0().getKeysAsArray_1(hashtable);
        local name = null;
        for (local index = 0; (index < size); index++) {
            name = objectArray[index];
            stringMaker.delete_2(0, ::jcall(stringMaker, "length_0"));
            this.logUtil.putF_3(::jcall(stringMaker.append_1(ADDING_CHOICE_GROUP).append_1(name), "toString_0"), this, ADD_CHOICE_GROUP);
            this.meUtil.appendItem_2(form, this.getChoiceGroup_3(hashtable, name, option));
        }
    }
    

    function setDefault_1(form) {
        local size = form.size_0();
        for (local index = 0; (index < size); index++) {
            local item = form.get_1(index);
            if (::jinstanceof(item, "GameConfigurationGauge")) {
                ::GameConfigurationUtil.getInstance_0().setDefault_1(item);
            } else if (::jinstanceof(item, "ChoiceGroup")) {
                ::GameFeatureUtil.getInstance_0().setDefault_1(item);
            }
        }
    }
}


