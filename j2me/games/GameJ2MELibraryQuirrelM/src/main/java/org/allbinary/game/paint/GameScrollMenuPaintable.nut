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
// package org.allbinary.game.paint

::GameScrollMenuPaintable <- class(::BasicGameDemoPaintable) {
    static jclassname = "GameScrollMenuPaintable";
    static jpackage = "org.allbinary.game.paint";
    static jinterfaces = " ColorChangeListener ";

    function initFields_GameScrollMenuPaintable() {
    }
    

    function jinit_GameScrollMenuPaintable_4(mainDemoStatePaintable, ownershipPaintable, helpPaintableInterface, basicColor) {
        ::BasicGameDemoPaintable.jinit_BasicGameDemoPaintable_3.call(this, mainDemoStatePaintable, ownershipPaintable, helpPaintableInterface);
        this.initFields_GameScrollMenuPaintable();
        this.setColor_1(basicColor);
        ::ColorChangeEventHandler.getInstance_0().addListenerInterface_1(this);
        return this;
    }
    

    function setState_1(state) {
        this.setCurrentStatePaintable_1(this.getMainDemoStatePaintable_0());
    }
    

    function onEvent_1(eventObject) {
    }
    

    function setColor_1(basicColor) {
        local mainGameDemoStatePaintable = this.getMainDemoStatePaintable_0();
        local formPaintable = mainGameDemoStatePaintable.getMenuPaintableInterface_0();
        local scrollSelectionForm = formPaintable.getForm_0();
        mainGameDemoStatePaintable.getOwnershipPaintableInterface_0().setBasicColorP_1(basicColor);
        scrollSelectionForm.setButtonBasicColor_1(basicColor);
        local item = null;
        local stringComponent = null;
        for (local index = ::jint(scrollSelectionForm.size_0() - 1); (index >= 0); index--) {
            item = scrollSelectionForm.get_1(index);
            stringComponent = item.getLabelStringComponent_0();
            if ((stringComponent != null)) {
                stringComponent.setForegroundBasicColor_1(basicColor);
            }
        }
    }
}


