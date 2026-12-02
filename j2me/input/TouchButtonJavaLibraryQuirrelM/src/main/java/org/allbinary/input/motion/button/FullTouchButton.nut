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

::FullTouchButton <- class(::TouchButton) {
    static jclassname = "FullTouchButton";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";

    function initFields_FullTouchButton() {
    }
    

    function createButton_6(touchButtonInput, touchButtonResource, rawRectangle, cellPosition, xBorder, yBorder) {
        return ::FullTouchButton().jinit_FullTouchButton_7(touchButtonInput, ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(touchButtonResource.RESOURCE).getInstance_1(0), ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(touchButtonResource.HINT).getInstance_1(0), rawRectangle, cellPosition, xBorder, yBorder);
    }
    

    function jinit_FullTouchButton_7(touchButtonInput, animationInterface, hintAnimationInterface, rawRectangle, cellPosition, xBorder, yBorder) {
        ::TouchButton.jinit_TouchButton_7.call(this, touchButtonInput, animationInterface, hintAnimationInterface, rawRectangle, cellPosition, xBorder, yBorder);
        this.initFields_FullTouchButton();
        return this;
    }
    

    function updateRectangle_0() {
        try {
            local pointFactory = ::PointFactory.getInstance_0();
            local x = ::jint(this.rawRectangle.getWidth_0() * this.cellPositionP.getColumn_0());
            local y = ::jint(this.rawRectangle.getHeight_0() * this.cellPositionP.getRow_0());
            this.rectangleP = ::Rectangle().jinit_Rectangle_3(pointFactory.createXY_2(x, y), (this.rawRectangle.getWidth_0() + ((2 * this.xBorder))), (this.rawRectangle.getHeight_0() + ((2 * this.yBorder))));
            local point = this.rectangleP.getPoint_0();
            this.animationX = (point.getX_0() + this.xBorder);
            this.animationY = (point.getY_0() + this.yBorder);
            this.hintAnimationY = ((this.animationY - this.rectangleP.getHeight_0()) >> 1);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "updateRectangle", e);
            } else {
                throw jcaught0;
            }
        }
    }
}


