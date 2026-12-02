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
// package org.allbinary.game.configuration

::InGameFeatures <- class(::Init) {
    static jclassname = "InGameFeatures";
    static jpackage = "org.allbinary.game.configuration";
    static jinterfaces = " ";

    function initFields_InGameFeatures() {
    }

    function jinit_InGameFeatures_0() {
        ::Init.jinit_Init_0.call(this);
        this.initFields_InGameFeatures();
        return this;
    }
    

    function init_0() {
        local LABEL = "Screen Buttons";
        local orientationData = ::OrientationData.getInstance_0();
        local exclusiveOrientationSensorVector = ::GameFeatureChoiceGroups.getExclusiveInstance_0().get_0().get_1(orientationData.ORIENTATION_SENSOR_INPUT);
        local inGameFeatureChoiceGroups = ::InGameFeatureChoiceGroups.getExclusiveInstance_0();
        if ((exclusiveOrientationSensorVector != null)) {
            local inGameExclusiveOrientationSensorVectorCanBeNull = inGameFeatureChoiceGroups.get_0().get_1(orientationData.ORIENTATION_SENSOR_INPUT);
            if ((inGameExclusiveOrientationSensorVectorCanBeNull == null)) {
                this.addToInGameMenu_0();
            } else {
                local inGameExclusiveOrientationSensorVector = inGameExclusiveOrientationSensorVectorCanBeNull;
                if ((inGameExclusiveOrientationSensorVector.size_0() == 0)) {
                    this.addToInGameMenu_0();
                }
            }
        }
        local features = ::Features.getInstance_0();
        if (((features.isFeature_1(::TouchFeatureFactory.getInstance_0().SHOW_SCREEN_BUTTONS) || features.isFeature_1(::TouchFeatureFactory.getInstance_0().AUTO_HIDE_SHOW_SCREEN_BUTTONS)) || features.isFeature_1(::TouchFeatureFactory.getInstance_0().HIDE_SCREEN_BUTTONS))) {
            local exclusiveScreenButtonsVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
            local touchFeatureFactory = ::TouchFeatureFactory.getInstance_0();
            exclusiveScreenButtonsVector.add_1(touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS);
            exclusiveScreenButtonsVector.add_1(touchFeatureFactory.SHOW_SCREEN_BUTTONS);
            exclusiveScreenButtonsVector.add_1(touchFeatureFactory.HIDE_SCREEN_BUTTONS);
            inGameFeatureChoiceGroups.add_2(LABEL, exclusiveScreenButtonsVector);
        }
    }
    

    function addToInGameMenu_0() {
        local orientationData = ::OrientationData.getInstance_0();
        local inGameExclusiveOrientationSensorVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        inGameExclusiveOrientationSensorVector.add_1(::SensorFeatureFactory.getInstance_0().ORIENTATION_SENSORS);
        inGameExclusiveOrientationSensorVector.add_1(::SensorFeatureFactory.getInstance_0().NO_ORIENTATION);
        ::InGameFeatureChoiceGroups.getExclusiveInstance_0().add_2(orientationData.ORIENTATION_SENSOR_INPUT, inGameExclusiveOrientationSensorVector);
    }
    

    function isAny_0() {
        local features = ::Features.getInstance_0();
        local touchFeatureFactory = ::TouchFeatureFactory.getInstance_0();
        if (((features.isFeature_1(touchFeatureFactory.SHOW_SCREEN_BUTTONS) || features.isFeature_1(touchFeatureFactory.AUTO_HIDE_SHOW_SCREEN_BUTTONS)) || features.isFeature_1(touchFeatureFactory.HIDE_SCREEN_BUTTONS))) {
            return true;
        }
        local exclusiveOrientationSensorVector = ::GameFeatureChoiceGroups.getExclusiveInstance_0().get_0().get_1(::OrientationData.getInstance_0().ORIENTATION_SENSOR_INPUT);
        if ((exclusiveOrientationSensorVector != null)) {
            return true;
        }
        return false;
    }
}


