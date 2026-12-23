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
// package org.allbinary.game.part

::CountedLayersHudPaintable <- class(::JObject) {
    static jclassname = "CountedLayersHudPaintable";
    static jpackage = "org.allbinary.game.part";
    static jinterfaces = " PaintableInterface UpdateMyFontInterface ";
    displayInfoSingleton = null;
    partInterfaceArray = null;
    countedTotalStringColor = 0;
    countedPartsBorder = 0;
    startIndex = 0;
    dropSize = 0;
    myFontProcessor = null;
    height = 0;

    function initFields_CountedLayersHudPaintable() {
        this.displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        ;
    }
    function staticGet_XXStringWidth() {
        if (!("CountedLayersHudPaintable.XXStringWidth" in ::jstatic)) {
            ::jstatic["CountedLayersHudPaintable.XXStringWidth"] <- 0;
            ::jstatic["CountedLayersHudPaintable.XXStringWidth"] <- 0;
        }
        return ::jstatic["CountedLayersHudPaintable.XXStringWidth"];
    }
    function staticSet_XXStringWidth(value) {
        ::jstatic["CountedLayersHudPaintable.XXStringWidth"] <- value;
        return value;
    };
    

    function jinit_CountedLayersHudPaintable_5(partInterfaceArray, dropSize, startIndex, countedTotalStringColor, countedPartsBorder) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CountedLayersHudPaintable();
        this.partInterfaceArray = partInterfaceArray;
        this.startIndex = startIndex;
        this.countedTotalStringColor = countedTotalStringColor;
        this.countedPartsBorder = countedPartsBorder;
        this.dropSize = dropSize;
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.height = font.getHeight_0();
        if ((this.dropSize > font.getHeight_0())) {
            this.height = this.dropSize;
        }
        if ((::CountedLayersHudPaintable.staticGet_XXStringWidth() == 0)) {
            local XXString = "XX";
            ::CountedLayersHudPaintable.staticSet_XXStringWidth(font.stringWidth_1(XXString));
        }
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        local lastWidth = this.displayInfoSingleton.getLastWidth_0();
        local widthEdge = ::jint(lastWidth - this.dropSize);
        local size = this.partInterfaceArray.len();
        local count = 0;
        local y = 0;
        local countedLayerInterfaceFactory = null;
        local pickedUpLayerInterfaceFactoryInterface = null;
        local layerInterface = null;
        local charArray = null;
        for (local index = this.startIndex; (index < size); index++) {
            countedLayerInterfaceFactory = this.partInterfaceArray[index];
            if ((countedLayerInterfaceFactory.getTotal_0() > 0)) {
                pickedUpLayerInterfaceFactoryInterface = countedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory_0();
                layerInterface = pickedUpLayerInterfaceFactoryInterface.getIconLayer_0();
                y = ::jint(40 + (::jint(count * this.height)));
                layerInterface.setPosition_3(widthEdge, y, layerInterface.getZP_0());
                layerInterface.paint_1(graphics);
                graphics.setColor_1(this.countedTotalStringColor);
                countedLayerInterfaceFactory.paint_1(graphics);
                charArray = countedLayerInterfaceFactory.getTotalString_0();
                graphics.drawChars_6(charArray, 0, charArray.len(), ::jint(widthEdge - countedLayerInterfaceFactory.getXOffset_0()), y, 0);
                count += (count != 2147483647 ? 1 : -4294967295);
            }
        }
        if ((count > 0)) {
            graphics.setColor_1(this.countedPartsBorder);
            graphics.drawRect_4(::jint(lastWidth - (::jint(::CountedLayersHudPaintable.staticGet_XXStringWidth() + this.dropSize))), 40, ::jint(::CountedLayersHudPaintable.staticGet_XXStringWidth() + this.dropSize), ::jint((::jint(count * this.height)) + 3));
        }
    }
    

    function paintThreed_1(graphics) {
    }
}


