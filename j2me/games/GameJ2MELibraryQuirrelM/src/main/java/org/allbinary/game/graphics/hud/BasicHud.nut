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
// package org.allbinary.game.graphics.hud

::BasicHud <- class(::JObject) {
    static jclassname = "BasicHud";
    static jpackage = "org.allbinary.game.graphics.hud";
    static jinterfaces = " UpdateMyFontInterface ";
    logUtil = null;
    commonStrings = null;
    canvasStrings = null;
    basicSetColorUtil = null;
    displayInfo = null;
    updateMyFontProcessor = null;
    myFontProcessor = null;
    location = 0;
    direction = 0;
    bufferZone = 0;
    bufferZoneY = 0;
    hudGraphicsPosition = null;
    x = 0;
    y = 0;
    basicColor = null;
    color = 0;
    updateMaxWidth = 0;
    updateMaxHeight = 0;
    offsetY = 0;

    function initFields_BasicHud() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.canvasStrings = ::CanvasStrings.getInstance_0();
        this.basicSetColorUtil = ::BasicColorSetUtil.getInstance_0();
        this.displayInfo = ::DisplayInfoSingleton.getInstance_0();
        this.updateMyFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.location = 0;
        this.direction = 0;
        this.bufferZone = 0;
        this.bufferZoneY = 0;
        this.hudGraphicsPosition = ::HudGraphicsPosition.staticGet_NULL_HUD_GRAPHICS_POSITION();
        this.x = 0;
        this.y = 0;
        this.basicColor = ::BasicColorFactory.getInstance_0().BLACK;
        ;
        this.updateMaxWidth = 0;
        this.updateMaxHeight = 0;
        this.offsetY = 0;
    }
    

    function jinit_BasicHud_4(location, direction, bufferZone, basicColor) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicHud();
        this.setLocation_1(location);
        this.setDirection_1(direction);
        this.setBufferZone_1(bufferZone);
        this.onDisplayChangeEvent_1(::DisplayInfoSingleton.getInstance_0().displayChangeEvent);
        this.setBasicColorP_1(basicColor);
        this.color = ::jcall(basicColor, "intValue_0");
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        try {
            this.hudGraphicsPosition = this.getHudGraphicsPositionWH_4(this.displayInfo.getLastWidth_0(), this.displayInfo.getLastHeight_0(), this.updateMaxWidth, this.updateMaxHeight);
            this.x = this.hudGraphicsPosition.getPoint_0().getX_0();
            this.setY_1(this.hudGraphicsPosition.getPoint_0().getY_0());
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
            } else {
                throw jcaught0;
            }
        }
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function getLocation_0() {
        return this.location;
    }
    

    function getDirection_0() {
        return this.direction;
    }
    

    function getHudGraphicsPositionWH_4(width, height, maxWidth, maxHeight) {
        local x = 0;
        local y = 0;
        local anchor = 0;
        local basicHudFactory = ::BasicHudFactory.getInstance_0();
        if ((basicHudFactory.BOTTOMLEFT == this.getLocation_0())) {
            x = ::jint(this.bufferZone + 2);
            y = ::jint(::jint(height - maxHeight) - this.bufferZone);
            anchor = (::Graphics.staticGet_BOTTOM() & ::Graphics.staticGet_LEFT());
        } else if ((basicHudFactory.BOTTOMRIGHT == this.getLocation_0())) {
            x = ::jint(width - maxWidth);
            y = ::jint(::jint(height - maxHeight) - this.bufferZone);
            anchor = (::Graphics.staticGet_BOTTOM() & ::Graphics.staticGet_RIGHT());
        } else if ((basicHudFactory.TOPLEFT == this.getLocation_0())) {
            x = ::jint(this.bufferZone + 2);
            y = this.bufferZoneY;
            anchor = ::Anchor.staticGet_TOP_LEFT();
        } else if ((basicHudFactory.TOPRIGHT == this.getLocation_0())) {
            x = ::jint(width - maxWidth);
            y = this.bufferZoneY;
            anchor = (::Graphics.staticGet_TOP() & ::Graphics.staticGet_RIGHT());
        } else if ((basicHudFactory.TOPCENTER == this.getLocation_0())) {
            x = (::jint((::jint(width - maxWidth)) / 2));
            y = this.bufferZoneY;
            anchor = (::Graphics.staticGet_TOP() & ::Graphics.staticGet_HCENTER());
        } else if ((basicHudFactory.BOTTOMCENTER == this.getLocation_0())) {
            x = (::jint((::jint(width - maxWidth)) / 2));
            y = ::jint(::jint(height - maxHeight) - this.bufferZone);
            anchor = (::Graphics.staticGet_BOTTOM() & ::Graphics.staticGet_HCENTER());
        } else if ((basicHudFactory.ABSOLUTE == this.getLocation_0())) {
            x = maxHeight;
            y = maxWidth;
            anchor = 0;
        }
        return ::HudGraphicsPosition().jinit_HudGraphicsPosition_2(this.getPoint_2(x, y), anchor);
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onDisplayChangeEvent_1(displayChangeEvent) {
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    function getPoint_2(x, y) {
        return ::PointFactory.getInstance_0().createXY_2(x, y);
    }
    

    function getBufferZone_0() {
        return this.bufferZone;
    }
    

    function setBufferZone_1(bufferZone) {
        this.bufferZone = bufferZone;
        if (::J2MEUtil.isHTML_0()) {
            this.bufferZoneY = this.bufferZone;
        } else {
            this.bufferZoneY = ::jint(this.bufferZone + 5);
        }
    }
    

    function setLocation_1(location) {
        this.location = location;
    }
    

    function setDirection_1(direction) {
        this.direction = direction;
    }
    

    function getHudGraphicsPosition_0() {
        return this.hudGraphicsPosition;
    }
    

    function getColor_0() {
        return this.color;
    }
    

    function getX_0() {
        return this.x;
    }
    

    function setX_1(x) {
        this.x = x;
    }
    

    function setBasicColorP_1(basicColor) {
        this.basicColor = basicColor;
    }
    

    function getBasicColorP_0() {
        return this.basicColor;
    }
    

    function setY_1(y) {
        this.y = y;
    }
    

    function getY_0() {
        return this.y;
    }
    

    function paintSSO_4(graphics, string, string2, offset) {
        this.myFontProcessor.process_1(graphics);
        this.basicSetColorUtil.setBasicColorP_2(graphics, this.getBasicColorP_0());
        graphics.drawString_4(string, this.x, this.getY_0(), this.hudGraphicsPosition.getAnchor_0());
        graphics.drawString_4(string2, ::jint(this.x + offset), this.getY_0(), this.hudGraphicsPosition.getAnchor_0());
    }
    

    function paintSSOO_5(graphics, string, string2, offset, offset2) {
        this.myFontProcessor.process_1(graphics);
        graphics.setColor_1(this.getColor_0());
        graphics.drawString_4(string, ::jint(this.x + offset), this.getY_0(), this.hudGraphicsPosition.getAnchor_0());
        graphics.drawString_4(string2, ::jint(this.x + offset2), this.getY_0(), this.hudGraphicsPosition.getAnchor_0());
    }
    

    function paintDXY_9(graphics, charArray, offset, len, charArray2, offset2, len2, xOffset, xOffset2) {
        this.myFontProcessor.process_1(graphics);
        this.basicSetColorUtil.setBasicColorP_2(graphics, this.getBasicColorP_0());
        local y = this.getY_0();
        graphics.drawChars_6(charArray, offset, len, ::jint(this.x + xOffset), y, this.hudGraphicsPosition.getAnchor_0());
        graphics.drawChars_6(charArray2, offset2, len2, ::jint(this.x + xOffset2), y, this.hudGraphicsPosition.getAnchor_0());
    }
    

    function paintDX_8(graphics, charArray, offset, len, charArray2, offset2, len2, xOffset) {
        this.myFontProcessor.process_1(graphics);
        this.basicSetColorUtil.setBasicColorP_2(graphics, this.getBasicColorP_0());
        local y = this.getY_0();
        graphics.drawChars_6(charArray, offset, len, this.x, y, this.hudGraphicsPosition.getAnchor_0());
        graphics.drawChars_6(charArray2, offset2, len2, ::jint(this.x + xOffset), y, this.hudGraphicsPosition.getAnchor_0());
    }
    

    function paintOffsetAndLength_4(graphics, charArray, offset, len) {
        this.myFontProcessor.process_1(graphics);
        this.basicSetColorUtil.setBasicColorP_2(graphics, this.getBasicColorP_0());
        local y = this.getY_0();
        graphics.drawChars_6(charArray, offset, len, this.x, y, this.hudGraphicsPosition.getAnchor_0());
    }
    

    function paintString_2(graphics, string) {
        this.myFontProcessor.process_1(graphics);
        this.basicSetColorUtil.setBasicColorP_2(graphics, this.getBasicColorP_0());
        local y = ::jint(this.getY_0() + this.offsetY);
        graphics.drawString_4(string, this.x, y, this.hudGraphicsPosition.getAnchor_0());
    }
}


