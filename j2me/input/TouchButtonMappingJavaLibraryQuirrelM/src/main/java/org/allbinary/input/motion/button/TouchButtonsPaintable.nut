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
// package org.allbinary.input.motion.button

::TouchButtonsPaintable <- class(::Paintable) {
    static jclassname = "TouchButtonsPaintable";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    foregroundBasicColor = null;
    foregroundColor = 0;
    basicSetColorUtil = null;
    touchButtonFactory = null;

    function initFields_TouchButtonsPaintable() {
        ;
        ;
        this.basicSetColorUtil = ::BasicColorSetUtil.getInstance_0();
        this.touchButtonFactory = ::TouchButtonFactory.getInstance_0();
    }
    

    function jinit_TouchButtonsPaintable_1(basicColor) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_TouchButtonsPaintable();
        this.foregroundBasicColor = basicColor;
        this.foregroundColor = ::jcall(basicColor, "intValue_0");
        return this;
    }
    

    function paint_1(graphics) {
        local list = this.touchButtonFactory.getList_0();
        this.basicSetColorUtil.setBasicColorP3_3(graphics, this.foregroundBasicColor, this.foregroundColor);
        local touchButton = null;
        for (local index = list.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            touchButton = list.objectArray[index];
            touchButton.paint_1(graphics);
        }
        for (local index = list.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            touchButton = list.objectArray[index];
            touchButton.paintHint_1(graphics);
        }
    }
}


