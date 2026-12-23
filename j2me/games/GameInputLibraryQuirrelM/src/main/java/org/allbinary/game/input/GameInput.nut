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
// package org.allbinary.game.input

::GameInput <- class(::JObject) {
    static jclassname = "GameInput";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    gameKeyEventList = null;
    removalGameKeyEventList = null;
    isRemoveDuplicateKeyPresses = false;

    function initFields_GameInput() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_GameInput_2(gameKeyEventList, removalGameKeyEventList) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameInput();
        this.gameKeyEventList = gameKeyEventList;
        this.removalGameKeyEventList = removalGameKeyEventList;
        this.isRemoveDuplicateKeyPresses = ::Features.getInstance_0().isFeature_1(::InputFeatureFactory.getInstance_0().REMOVE_DUPLICATE_KEY_PRESSES);
        return this;
    }
    

    function add_1(gameKeyEvent) {
        if ((this.isRemoveDuplicateKeyPresses && ::jcall(this.gameKeyEventList, "contains_1", gameKeyEvent))) {
            return;
        }
        if ((gameKeyEvent != null)) {
            this.gameKeyEventList.add_1(gameKeyEvent);
        } else {
            this.logUtil.putF_3("Danger Passed Null GameKeyEvent", this, this.commonStrings.ADD);
        }
    }
    

    function addForRemoval_1(gameKeyEvent) {
        this.removalGameKeyEventList.add_1(gameKeyEvent);
    }
    

    function isForRemoval_1(gameKeyEvent) {
        return ::jcall(this.removalGameKeyEventList, "contains_1", gameKeyEvent);
    }
    

    function clear_0() {
        this.gameKeyEventList.clear_0();
    }
    

    function removeNonAIInputGameKeyEvents_0() {
        local list = this.gameKeyEventList;
        local gameKeyEvent = null;
        for (local index = list.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            gameKeyEvent = list.objectArray[index];
            if ((gameKeyEvent.getSourceId_0() != 1)) {
                list.removeAt_1(index);
            }
        }
    }
    

    function update_0() {
        local removeList = this.removalGameKeyEventList;
        local list = this.gameKeyEventList;
        local size = removeList.size_0();
        for (local index = 0; (index < size); index++) {
            local anyType = removeList.objectArray[index];
            for (local index2 = list.size_0(); ((--index2 == -2147483649 ? (index2 += 4294967296) : index2) >= 0); ) {
                if ((list.objectArray[index2] == anyType)) {
                    list.removeAt_1(index2);
                }
            }
        }
        removeList.clear_0();
    }
    

    function getRemovalGameKeyEventList_0() {
        return this.removalGameKeyEventList;
    }
    

    function getGameKeyEventList_0() {
        return this.gameKeyEventList;
    }
}


