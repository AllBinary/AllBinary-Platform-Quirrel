/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer

::RTSScrollSelectionFormFactory <- class(::JObject) {
    static jclassname = "RTSScrollSelectionFormFactory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";

    function initFields_RTSScrollSelectionFormFactory() {
    }

    function jinit_RTSScrollSelectionFormFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RTSScrollSelectionFormFactory();
        return this;
    }
    

    function getInstance_2(formLabel, items) {
        local basicColorFactory = ::BasicColorFactory.getInstance_0();
        local touchButtonLocationHelper = ::TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0();
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        local menuX = ::jint(::CommonButtons.getInstance_0().STANDARD_BUTTON_SIZE + touchButtonLocationHelper.getColumnsRemainderHalf_0());
        local width = ::jint(displayInfo.getLastWidth_0() - (::jint(menuX * 2)));
        local menuRectangle = ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().createXY_2(menuX, 16), width, ::CommonButtons.getInstance_0().STANDARD_BUTTON_SIZE);
        return ::MultipleScrollSelectionHorizontalForm.createForm_7(formLabel, items, menuRectangle, ::FormTypeFactory.getInstance_0().HORIZONTAL_FORM, 0, basicColorFactory.BLACK, basicColorFactory.WHITE);
    }
}


