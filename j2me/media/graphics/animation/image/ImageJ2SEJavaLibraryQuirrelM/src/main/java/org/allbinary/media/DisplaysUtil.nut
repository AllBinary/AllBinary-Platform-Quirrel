/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.media

::DisplaysUtil <- class(::JObject) {
    static jclassname = "DisplaysUtil";
    static jpackage = "org.allbinary.media";
    static jinterfaces = " ";
    static jclinitstate = [0, "DisplaysUtil"];

    function initFields_DisplaysUtil() {
    }

    function jinit_DisplaysUtil_0() {
        if (::DisplaysUtil.jclinitstate[0] != 3) ::jclinit(::DisplaysUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DisplaysUtil();
        return this;
    }
    function staticGet_instance() {
        if (::DisplaysUtil.jclinitstate[0] != 3) {
            ::jclinit(::DisplaysUtil);
            if (!("DisplaysUtil.instance" in ::jstatic)) {
                ::jstatic["DisplaysUtil.instance"] <- null;
                ::jstatic["DisplaysUtil.instance"] <- ::DisplaysUtil().jinit_DisplaysUtil_0();
            }
        }
        return ::jstatic["DisplaysUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::DisplaysUtil.jclinitstate[0] != 3) ::jclinit(::DisplaysUtil);
        ::jstatic["DisplaysUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DisplaysUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::DisplaysUtil.staticGet_instance();
    }
    

    function getPrimaryScreenSize_0() {
        local dimension = ::Toolkit.getDefaultToolkit_0().getScreenSize_0();
        return ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().ZERO_ZERO, dimension.width, dimension.height);
    }
    

    function getScreenSizesAsRectangleArray_0() {
        local graphicsEnvironment = ::GraphicsEnvironment.getLocalGraphicsEnvironment_0();
        local graphicsDeviceArray = graphicsEnvironment.getScreenDevices_0();
        local graphicsDevice = null;
        local displayMode = null;
        local rectangle = null;
        local size = graphicsDeviceArray.len();
        local rectangleArray = ::jnewarray(size, null);
        for (local index = 0; (index < size); index++) {
            graphicsDevice = graphicsDeviceArray[index];
            displayMode = graphicsDevice.getDisplayMode_0();
            rectangle = ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().ZERO_ZERO, displayMode.getWidth_0(), displayMode.getHeight_0());
            rectangleArray[index] = rectangle;
        }
        return rectangleArray;
    }
}


