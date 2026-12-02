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
// package org.allbinary.game.configuration.event

::GameInitializedEvent <- class(::AllBinaryEventObject) {
    static jclassname = "GameInitializedEvent";
    static jpackage = "org.allbinary.game.configuration.event";
    static jinterfaces = " ";
    resourceLoadingLevel = null;
    level = 0;

    function initFields_GameInitializedEvent() {
        this.resourceLoadingLevel = ::ResourceLoadingLevelFactory.getInstance_0().LEVEL;
        this.level = 0;
    }
    

    function jinit_GameInitializedEvent_1(anyType) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, anyType);
        this.initFields_GameInitializedEvent();
        return this;
    }
    

    function setLevel_1(level) {
        this.level = level;
        this.resourceLoadingLevel = ::ResourceLoadingLevelFactory.getInstance_0().LEVEL;
    }
    

    function getLevel_0() {
        return this.level;
    }
    

    function setResourceLoadingLevel_1(resourceLoadingLevel) {
        this.resourceLoadingLevel = resourceLoadingLevel;
        this.level = this.resourceLoadingLevel.getLevel_0();
    }
    

    function getResourceLoadingLevel_0() {
        return this.resourceLoadingLevel;
    }
}


