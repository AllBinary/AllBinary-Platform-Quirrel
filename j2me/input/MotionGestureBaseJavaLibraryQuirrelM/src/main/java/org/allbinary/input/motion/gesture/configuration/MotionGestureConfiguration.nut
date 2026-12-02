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
// package org.allbinary.input.motion.gesture.configuration

::MotionGestureConfiguration <- class(::JObject) {
    static jclassname = "MotionGestureConfiguration";
    static jpackage = "org.allbinary.input.motion.gesture.configuration";
    static jinterfaces = " ";
    diagonalMotionGestureAllowed = false;
    diagonalTolerance = 0;
    minimumMotionGesture = 0;
    button = null;
    color = null;
    executingActions = false;
    mouseButtonMask = 0;
    activeCommands = null;

    function initFields_MotionGestureConfiguration() {
        this.diagonalMotionGestureAllowed = true;
        this.diagonalTolerance = 7;
        this.minimumMotionGesture = 9;
        this.button = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.color = ::BasicColorFactory.getInstance_0().BLUE;
        this.executingActions = true;
        this.mouseButtonMask = 0;
        this.activeCommands = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function jinit_MotionGestureConfiguration_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MotionGestureConfiguration();
        return this;
    }
    

    function addMotionGestureAction_2(list, commandAction) {
        this.activeCommands.add_1(::MotionGestureToMotionGestureActionAssociation().jinit_MotionGestureToMotionGestureActionAssociation_2(list, commandAction));
    }
    

    function clearMotionGestureAction_0() {
        this.activeCommands.clear_0();
    }
    

    function getAssociateCommandActionsList_0() {
        return this.activeCommands;
    }
    

    function isDiagonalMotionGestureAllowed_0() {
        return this.diagonalMotionGestureAllowed;
    }
    

    function isExecutingActionsAllowed_0() {
        return this.executingActions;
    }
    

    function setExecutingActionsAllowed_1(executingActionAllowed) {
        this.executingActions = executingActionAllowed;
    }
    

    function setDiagonalMotionGestureAllowed_1(diagonalMotionGestureAllowed) {
        this.diagonalMotionGestureAllowed = diagonalMotionGestureAllowed;
    }
    

    function getDiagonalTolerance_0() {
        return this.diagonalTolerance;
    }
    

    function setDiagonalTolerance_1(diagonalTolerance) {
        this.diagonalTolerance = diagonalTolerance;
    }
    

    function getMinimumMotionGesture_0() {
        return this.minimumMotionGesture;
    }
    

    function setMinimumMotionGesture_1(minimumMotionGesture) {
        this.minimumMotionGesture = minimumMotionGesture;
    }
    

    function getButton_0() {
        return this.button;
    }
    

    function setButton_1(button) {
        this.button = button;
    }
    

    function getColor_0() {
        return this.color;
    }
    

    function setColor_1(color) {
        this.color = color;
    }
    

    function getMouseButtonMask_0() {
        return this.mouseButtonMask;
    }
    

    function setMouseButtonMask_1(mouseButtonMask) {
        this.mouseButtonMask = mouseButtonMask;
    }
}


