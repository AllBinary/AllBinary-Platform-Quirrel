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

::TouchButton <- class(::Paintable) {
    static jclassname = "TouchButton";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    touchButtonInput = null;
    animationInterface = null;
    hintAnimationInterface = null;
    rawRectangle = null;
    xBorder = 0;
    yBorder = 0;
    rectangleP = null;
    cellPositionP = null;
    animationX = 0;
    animationY = 0;
    hintAnimationY = 0;

    function initFields_TouchButton() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        this.rectangleP = ::RectangleFactory.staticGet_SINGLETON();
        ;
        this.animationX = 0;
        this.animationY = 0;
        this.hintAnimationY = 0;
    }
    

    function createButton_6(touchButtonInput, touchButtonResource, rawRectangle, cellPosition, xBorder, yBorder) {
        return ::TouchButton().jinit_TouchButton_7(touchButtonInput, ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(touchButtonResource.RESOURCE).getInstance_1(0), ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(touchButtonResource.HINT).getInstance_1(0), rawRectangle, cellPosition, xBorder, yBorder);
    }
    

    function jinit_TouchButton_7(touchButtonInput, animationInterface, hintAnimationInterface, rawRectangle, cellPosition, xBorder, yBorder) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_TouchButton();
        this.touchButtonInput = touchButtonInput;
        this.animationInterface = animationInterface;
        this.hintAnimationInterface = hintAnimationInterface;
        this.rawRectangle = rawRectangle;
        this.cellPositionP = cellPosition;
        this.xBorder = xBorder;
        this.yBorder = yBorder;
        this.updateRectangle_0();
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("Created: ").append_1(this.toString_0()), "toString_0"), this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
    

    function paintHint_1(graphics) {
        this.hintAnimationInterface.paintXY_3(graphics, this.animationX, this.hintAnimationY);
    }
    

    function paint_1(graphics) {
        this.animationInterface.paintXY_3(graphics, this.animationX, this.animationY);
    }
    

    function updateRectangle_0() {
        try {
            local pointFactory = ::PointFactory.getInstance_0();
            local x = ::jint(this.rawRectangle.getWidth_0() * this.cellPositionP.getColumn_0());
            local y = ::jint(this.rawRectangle.getHeight_0() * this.cellPositionP.getRow_0());
            this.rectangleP = ::Rectangle().jinit_Rectangle_3(pointFactory.createXY_2(::jint(x + this.xBorder), ::jint(y + this.yBorder)), this.rawRectangle.getWidth_0(), this.rawRectangle.getHeight_0());
            local point = this.rectangleP.getPoint_0();
            this.animationX = point.getX_0();
            this.animationY = point.getY_0();
            this.hintAnimationY = ::jint(this.animationY - 32);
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
    

    function getCellPosition_0() {
        return this.cellPositionP;
    }
    

    function getRectangle_0() {
        return this.rectangleP;
    }
    

    function getTouchButtonInput_0() {
        return this.touchButtonInput;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local stringUtil = ::StringUtil.getInstance_0();
        stringBuffer.append_1("TouchButton: ");
        stringBuffer.append_1(::jcall(stringUtil, "toString_1", this.getRectangle_0()));
        stringBuffer.append_1(" CellPosition: ");
        stringBuffer.append_1(::jcall(stringUtil, "toString_1", this.cellPositionP));
        stringBuffer.append_1(" xBorder: ");
        stringBuffer.appendint_1(this.xBorder);
        stringBuffer.append_1(" yBorder: ");
        stringBuffer.appendint_1(this.yBorder);
        return ::jcall(stringBuffer, "toString_0");
    }
}


