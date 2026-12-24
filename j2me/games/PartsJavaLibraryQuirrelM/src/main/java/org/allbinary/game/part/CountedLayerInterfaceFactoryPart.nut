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

::CountedLayerInterfaceFactoryPart <- class(::JObject) {
    static jclassname = "CountedLayerInterfaceFactoryPart";
    static jpackage = "org.allbinary.game.part";
    static jinterfaces = " PartInterface UpdateMyFontInterface ";
    static jclinitstate = [0, "CountedLayerInterfaceFactoryPart"];
    updateMyFontProcessor = null;
    myFontProcessor = null;
    animationInterface = null;
    total = 0;
    totalString = null;
    xOffset = 0;
    countedPickedUpLayerInterfaceFactory = null;
    primitiveLongUtil = null;

    function initFields_CountedLayerInterfaceFactoryPart() {
        this.updateMyFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.animationInterface = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
        ;
        this.totalString = ::NullUtil.getInstance_0().NULL_CHAR_ARRAY;
        ;
        this.countedPickedUpLayerInterfaceFactory = ::CountedPickedUpLayerInterfaceFactory.staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY();
        ;
    }
    function staticGet_NULL_COUNTED_LAYER_INTERFACE_FACTORY() {
        if (::CountedLayerInterfaceFactoryPart.jclinitstate[0] != 3) {
            ::jclinit(::CountedLayerInterfaceFactoryPart);
            if (!("CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY" in ::jstatic)) {
                ::jstatic["CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY"] <- null;
                ::jstatic["CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY"] <- ::CountedLayerInterfaceFactoryPart().jinit_CountedLayerInterfaceFactoryPart_2(0, ::CountedPickedUpLayerInterfaceFactory.staticGet_NULL_COUNTED_PICKUP_LAYER_FACTORY());
            }
        }
        return ::jstatic["CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY"];
    }
    function staticSet_NULL_COUNTED_LAYER_INTERFACE_FACTORY(value) {
        if (::CountedLayerInterfaceFactoryPart.jclinitstate[0] != 3) ::jclinit(::CountedLayerInterfaceFactoryPart);
        ::jstatic["CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CountedLayerInterfaceFactoryPart, ["NULL_COUNTED_LAYER_INTERFACE_FACTORY"]);
    }
    

    function jinit_CountedLayerInterfaceFactoryPart_2(total, countedPickedUpLayerInterfaceFactory) {
        if (::CountedLayerInterfaceFactoryPart.jclinitstate[0] != 3) ::jclinit(::CountedLayerInterfaceFactoryPart);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CountedLayerInterfaceFactoryPart();
        this.primitiveLongUtil = ::PrimitiveLongUtil.createPowerOfTen_1(1000);
        this.init_2(total, countedPickedUpLayerInterfaceFactory);
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.setXOffset_1(::jint(font.charsWidth_3(this.totalString, 0, this.primitiveLongUtil.getCurrentTotalDigits_0()) + ((font.getSize_0() >> (1 & 31)))));
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function init_2(total, countedPickedUpLayerInterfaceFactory) {
        this.setCountedPickedUpLayerInterfaceFactory_1(countedPickedUpLayerInterfaceFactory);
        this.total = total;
    }
    

    function getInstance_4(hashtable, x, y, z) {
        if ((this.total > 0)) {
            this.setTotal_1(::jint(this.total - 1));
            return this.getCountedPickedUpLayerInterfaceFactory_0().getNextInstance_4(hashtable, x, y, z);
        } else {
            throw ::Exception().jinit_Exception_1("No more left. Could use a listener to automatically remove");
        }
    }
    

    function getTotal_0() {
        return this.total;
    }
    

    function setTotal_1(total) {
        this.total = total;
        this.totalString = this.primitiveLongUtil.getCharArray_1(total);
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
    }
    

    function paintThreed_1(graphics) {
    }
    

    function getAnimationInterface_0() {
        return this.animationInterface;
    }
    

    function setAnimationInterface_1(animationInterface) {
        this.animationInterface = animationInterface;
    }
    

    function getXOffset_0() {
        return this.xOffset;
    }
    

    function setXOffset_1(totalStringWidth) {
        this.xOffset = totalStringWidth;
    }
    

    function getTotalString_0() {
        return this.totalString;
    }
    

    function getCountedPickedUpLayerInterfaceFactory_0() {
        return this.countedPickedUpLayerInterfaceFactory;
    }
    

    function setCountedPickedUpLayerInterfaceFactory_1(countedPickedUpLayerInterfaceFactory) {
        this.countedPickedUpLayerInterfaceFactory = countedPickedUpLayerInterfaceFactory;
    }
}


