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
// package org.allbinary.android.input.motion.button

::TouchButtonAndroidResources <- class(::Init) {
    static jclassname = "TouchButtonAndroidResources";
    static jpackage = "org.allbinary.android.input.motion.button";
    static jinterfaces = " ";

    function initFields_TouchButtonAndroidResources() {
    }

    function jinit_TouchButtonAndroidResources_0() {
        ::Init.jinit_Init_0.call(this);
        this.initFields_TouchButtonAndroidResources();
        return this;
    }
    

    function init_0() {
        local resourceUtil = ::ResourceUtil.getInstance_0();
        local androidResources = ::AndroidResources.getInstance_0();
        local RESOURCE_STRING_ARRAY = [::TouchButtonBlankResource.getInstance_0(), ::TouchButtonGenericActionResource.getInstance_0(), ::TouchButtonStartResource.getInstance_0(), ::TouchButtonUpResource.getInstance_0(), ::TouchButtonDownResource.getInstance_0(), ::TouchButtonTurnLeftResource.getInstance_0(), ::TouchButtonTurnRightResource.getInstance_0(), ::TouchButtonStrafeLeftResource.getInstance_0(), ::TouchButtonStrafeRightResource.getInstance_0()];
        local RESOURCE_ARRAY = ::jnewarray(RESOURCE_STRING_ARRAY.len(), 0);
        if ((::CommonButtons.getInstance_0().STANDARD_BUTTON_SIZE == 128)) {
            RESOURCE_ARRAY[0] = androidResources.raw.touch_button_128_by_128;
            RESOURCE_ARRAY[1] = androidResources.raw.touch_button_generic_action_128_by_128;
            RESOURCE_ARRAY[2] = androidResources.raw.touch_button_start_128_by_128;
            RESOURCE_ARRAY[3] = androidResources.raw.touch_button_up_arrow_128_by_128;
            RESOURCE_ARRAY[4] = androidResources.raw.touch_button_down_arrow_128_by_128;
            RESOURCE_ARRAY[5] = androidResources.raw.touch_button_turn_left_arrow_128_by_128;
            RESOURCE_ARRAY[6] = androidResources.raw.touch_button_turn_right_arrow_128_by_128;
            RESOURCE_ARRAY[7] = androidResources.raw.touch_button_strafe_left_arrow_128_by_128;
            RESOURCE_ARRAY[8] = androidResources.raw.touch_button_strafe_right_arrow_128_by_128;
            if (::OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0().isOverScan_0()) {
                resourceUtil.addResource_2(RESOURCE_STRING_ARRAY[2].HINT, ::Integer.valueOf_1(androidResources.raw.ouya_o));
            }
        } else {
            RESOURCE_ARRAY[0] = androidResources.raw.touch_button_64_by_64;
            RESOURCE_ARRAY[1] = androidResources.raw.touch_button_generic_action_64_by_64;
            RESOURCE_ARRAY[2] = androidResources.raw.touch_button_start_64_by_64;
            RESOURCE_ARRAY[3] = androidResources.raw.touch_button_up_arrow_64_by_64;
            RESOURCE_ARRAY[4] = androidResources.raw.touch_button_down_arrow_64_by_64;
            RESOURCE_ARRAY[5] = androidResources.raw.touch_button_turn_left_arrow_64_by_64;
            RESOURCE_ARRAY[6] = androidResources.raw.touch_button_turn_right_arrow_64_by_64;
            RESOURCE_ARRAY[7] = androidResources.raw.touch_button_strafe_left_arrow_64_by_64;
            RESOURCE_ARRAY[8] = androidResources.raw.touch_button_strafe_right_arrow_64_by_64;
        }
        for (local index = 0; (index < RESOURCE_ARRAY.len()); index++) {
            resourceUtil.addResource_2(RESOURCE_STRING_ARRAY[index].RESOURCE, ::Integer.valueOf_1(RESOURCE_ARRAY[index]));
        }
    }
}


