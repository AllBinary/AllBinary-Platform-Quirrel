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
// package org.allbinary.input.media.image.capture

::ScreenScavangerRobot <- class(::JObject) {
    static jclassname = "ScreenScavangerRobot";
    static jpackage = "org.allbinary.input.media.image.capture";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;

    function initFields_ScreenScavangerRobot() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    

    function jinit_ScreenScavangerRobot_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ScreenScavangerRobot();
        return this;
    }
    

    function getScreenAsBufferedImages_0() {
        this.logUtil.putF_3(this.commonStrings.START, this, "getScreenAsBufferedImages");
        local dimScreenSize = ::Toolkit.getDefaultToolkit_0().getScreenSize_0();
        local rectScreenSize = ::Rectangle().jinit_Rectangle_1(dimScreenSize);
        local robotHashtable = ::InputRobotFactory.getInstance_0().get_0();
        local bufferedImageArray = ::jnewarray(1, null);
        local index = 0;
        local inputRobotInterface = robotHashtable.get_1("Java Robot");
        bufferedImageArray[index] = inputRobotInterface.createScreenCapture_1(rectScreenSize);
        this.logUtil.putF_3("Finish", this, "getScreenAsBufferedImages");
        return bufferedImageArray;
    }
}


