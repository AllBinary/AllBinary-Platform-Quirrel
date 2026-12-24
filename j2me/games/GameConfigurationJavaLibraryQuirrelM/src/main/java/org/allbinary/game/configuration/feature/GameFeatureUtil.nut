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

::GameFeatureUtil <- class(::JObject) {
    static jclassname = "GameFeatureUtil";
    static jpackage = "org.allbinary.game.configuration.feature";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameFeatureUtil"];
    logUtil = null;
    tsUtil = null;
    enumerationUtil = null;
    ON_GAME_FEATURE_CHANGE = null;
    GAME_FEATURE_CHANGED = null;

    function initFields_GameFeatureUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.tsUtil = ::TsUtil.getInstance_0();
        this.enumerationUtil = ::EnumerationUtil.getInstance_0();
        this.ON_GAME_FEATURE_CHANGE = "onGameFeatureChange";
        this.GAME_FEATURE_CHANGED = "Game Feature Changed: ";
    }

    function jinit_GameFeatureUtil_0() {
        if (::GameFeatureUtil.jclinitstate[0] != 3) ::jclinit(::GameFeatureUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameFeatureUtil();
        return this;
    }
    function staticGet_instance() {
        if (::GameFeatureUtil.jclinitstate[0] != 3) {
            ::jclinit(::GameFeatureUtil);
            if (!("GameFeatureUtil.instance" in ::jstatic)) {
                ::jstatic["GameFeatureUtil.instance"] <- null;
                ::jstatic["GameFeatureUtil.instance"] <- ::GameFeatureUtil().jinit_GameFeatureUtil_0();
            }
        }
        return ::jstatic["GameFeatureUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::GameFeatureUtil.jclinitstate[0] != 3) ::jclinit(::GameFeatureUtil);
        ::jstatic["GameFeatureUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameFeatureUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameFeatureUtil.staticGet_instance();
    }
    

    function setDefault_1(choiceGroup) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local METHOD_NAME = "setDefault";
        local SELECTED_ARRAY_RETURN = "selectedArray_return[";
        local SELECTED_SEP = "] = ";
        local selectedArray_return = ::jnewarray(choiceGroup.size_0(), false);
        local total = choiceGroup.getSelectedFlags_1(selectedArray_return);
        stringBuffer.append_1("Multiple Total Choices: ");
        stringBuffer.appendint_1(total);
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, METHOD_NAME);
        local features = ::Features.getInstance_0();
        for (local index = 0; (index < selectedArray_return.len()); index++) {
            local isSelected = selectedArray_return[index];
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1(SELECTED_ARRAY_RETURN);
            stringBuffer.appendint_1(index);
            stringBuffer.append_1(SELECTED_SEP);
            stringBuffer.appendboolean_1(isSelected);
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, METHOD_NAME);
            local selectedChoiceLabel = choiceGroup.getString_1(index);
            local gameFeature = ::Feature.getInstance_1(selectedChoiceLabel);
            if (features.isDefault_1(gameFeature)) {
                features.add_1(gameFeature);
                choiceGroup.setSelectedIndex_2(index, true);
            } else {
                features.remove_1(gameFeature);
                choiceGroup.setSelectedIndex_2(index, false);
            }
        }
    }
    

    function updateMultiple_1(choiceGroup) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local METHOD_NAME = "updateMultiple";
        local SELECTED_ARRAY_RETURN = "selectedArray_return[";
        local SELECTED_SEP = "] = ";
        local selectedArray_return = ::jnewarray(choiceGroup.size_0(), false);
        local total = choiceGroup.getSelectedFlags_1(selectedArray_return);
        stringBuffer.append_1("Multiple Total Choices: ");
        stringBuffer.appendint_1(total);
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, METHOD_NAME);
        local features = ::Features.getInstance_0();
        for (local index = 0; (index < selectedArray_return.len()); index++) {
            local isSelected = selectedArray_return[index];
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1(SELECTED_ARRAY_RETURN);
            stringBuffer.appendint_1(index);
            stringBuffer.append_1(SELECTED_SEP);
            stringBuffer.appendboolean_1(isSelected);
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, METHOD_NAME);
            local selectedChoiceLabel = choiceGroup.getString_1(index);
            local gameFeature = ::Feature.getInstance_1(selectedChoiceLabel);
            if ((!isSelected && features.isFeature_1(gameFeature))) {
                features.remove_1(gameFeature);
            } else if ((isSelected && !features.isFeature_1(gameFeature))) {
                features.add_1(gameFeature);
            }
        }
    }
    

    function updateExclusiveForChoiceGroup_1(choiceGroup) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local METHOD_NAME = "updateExclusive";
        local SELECTED_ARRAY_RETURN = "selectedArray_return[";
        local SELECTED_SEP = "] = ";
        local selectedArray_return = ::jnewarray(choiceGroup.size_0(), false);
        local total = choiceGroup.getSelectedFlags_1(selectedArray_return);
        stringBuffer.append_1("Exclusive Total Choices: 1==");
        stringBuffer.appendint_1(total);
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, METHOD_NAME);
        for (local index = 0; (index < selectedArray_return.len()); index++) {
            local isSelected = selectedArray_return[index];
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1(SELECTED_ARRAY_RETURN);
            stringBuffer.appendint_1(index);
            stringBuffer.append_1(SELECTED_SEP);
            stringBuffer.appendboolean_1(isSelected);
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, METHOD_NAME);
            if (isSelected) {
                local selectedChoiceLabel = choiceGroup.getString_1(index);
                this.updateExclusive_1(selectedChoiceLabel);
            }
        }
    }
    

    function isExclusive_1(itemLabel) {
        local enumeration = ::GameFeatureChoiceGroups.getExclusiveInstance_0().get_0().keys_0();
        local name = null;
        while (this.enumerationUtil.hasMoreElements_1(enumeration)) {
            name = this.enumerationUtil.nextElement_1(enumeration);
            if ((::jcall(this.tsUtil, "compareTo_2", itemLabel, name) == 0)) {
                return true;
            }
        }
        return false;
    }
    

    function updateExclusive_1(selectedChoiceLabel) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().ITEM_LABEL).append_1(selectedChoiceLabel), "toString_0"), this, "updateExclusive");
        local gameFeature = ::Feature.getInstance_1(selectedChoiceLabel);
        local hashtable = ::GameFeatureChoiceGroups.getExclusiveInstance_0().get_0();
        local objectArray = ::HashtableUtil.getInstance_0().getKeysAsArray_1(hashtable);
        local basicArrayList = null;
        local anyType = null;
        local size = objectArray.len();
        for (local index = 0; (index < size); index++) {
            anyType = objectArray[index];
            basicArrayList = hashtable.get_1(anyType);
            this.updateExclusiveList_2(gameFeature, basicArrayList);
        }
    }
    

    function updateExclusiveList_2(gameFeature, list) {
        if (::jcall(list, "contains_1", gameFeature)) {
            local features = ::Features.getInstance_0();
            local addIndex = ::jcall(list, "indexOf_1", gameFeature);
            local size = list.size_0();
            for (local index = 0; (index < size); index++) {
                if ((addIndex != index)) {
                    features.remove_1(list.objectArray[index]);
                } else {
                    features.add_1(list.objectArray[index]);
                }
            }
        }
    }
}


