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
// package org.allbinary.graphics.opengles

::OpenGLOptions <- class(::JObject) {
    static jclassname = "OpenGLOptions";
    static jpackage = "org.allbinary.graphics.opengles";
    static jinterfaces = " ";

    function initFields_OpenGLOptions() {
    }

    function jinit_OpenGLOptions_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_OpenGLOptions();
        return this;
    }
    

    function init_0() {
        local openGLFeatureFactory = ::OpenGLFeatureFactory.getInstance_0();
        if (::Features.getInstance_0().isFeature_1(openGLFeatureFactory.OPENGL_OPTIONS)) {
            local openGLMultipleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
            openGLMultipleList.add_1(openGLFeatureFactory.OPENGL);
            ::GameFeatureChoiceGroups.getMultipleInstance_0().add_2("OpenGL (Complete Restart)", openGLMultipleList);
            local openGLVersionSelectorMultipleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
            openGLVersionSelectorMultipleList.add_1(openGLFeatureFactory.OPENGL_AUTO_SELECT);
            openGLVersionSelectorMultipleList.add_1(openGLFeatureFactory.OPENGL_MINIMUM);
            ::GameFeatureChoiceGroups.getExclusiveInstance_0().add_2("OpenGL Version Selector", openGLVersionSelectorMultipleList);
            local openGLImageColorMultipleList = ::BasicArrayListD().jinit_BasicArrayListD_0();
            openGLImageColorMultipleList.add_1(openGLFeatureFactory.IMAGE_COLOR_DEPTH_4444);
            openGLImageColorMultipleList.add_1(openGLFeatureFactory.IMAGE_COLOR_DEPTH_8888);
            ::GameFeatureChoiceGroups.getExclusiveInstance_0().add_2("OpenGL Image Color RGBA", openGLImageColorMultipleList);
        }
    }
}


