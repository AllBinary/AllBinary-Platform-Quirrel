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
// package org.allbinary.game.ai.path

::BasicDirectionAIHelper <- class(::JObject) {
    static jclassname = "BasicDirectionAIHelper";
    static jpackage = "org.allbinary.game.ai.path";
    static jinterfaces = " ";
    name = null;
    angleInfo = null;

    function initFields_BasicDirectionAIHelper() {
        ;
        ;
    }
    

    function jinit_BasicDirectionAIHelper_2(name, angleInfo) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicDirectionAIHelper();
        this.name = name;
        this.angleInfo = angleInfo;
        return this;
    }
    

    function turnAI_1(frame) {
        local keyDirection = ::jint(-1);
        local directionAngle = this.angleInfo.getAngleIncrementInfo_0().getFrameAngle_1(frame);
        local angle = this.angleInfo.getAngle_0();
        local degrees = ::Math.abs_1(::jint(directionAngle - ::jint(angle)));
        if ((degrees < 180)) {
            if ((::jint(angle) > directionAngle)) {
                keyDirection = ::Canvas.staticGet_LEFT();
            } else if ((::jint(angle) < directionAngle)) {
                keyDirection = ::Canvas.staticGet_RIGHT();
            }
        } else {
            if ((::jint(angle) > directionAngle)) {
                keyDirection = ::Canvas.staticGet_RIGHT();
            } else if ((::jint(angle) < directionAngle)) {
                keyDirection = ::Canvas.staticGet_LEFT();
            }
        }
        return keyDirection;
    }
    

    function getAIKeyPressed_1(frame) {
        local angle = ::jshort(this.angleInfo.getAngleIncrementInfo_0().getFrameAngle_1(::jcall(frame, "intValue_0")));
        if ((this.angleInfo.getAngle_0() != angle)) {
            return this.turnAI_1(::jcall(frame, "intValue_0"));
        } else {
            return ::Canvas.staticGet_UP();
        }
    }
    

    function getAIKeyPressedFromDirection_1(geographicMapDirectionData) {
        local keyDirection = ::jint(-1);
        local angleIncrementInfo = this.angleInfo.getAngleIncrementInfo_0();
        local directionFactory = ::DirectionFactory.getInstance_0();
        if ((geographicMapDirectionData == directionFactory.DOWN)) {
            keyDirection = this.getAIKeyPressed_1(angleIncrementInfo.DOWN_FRAME);
        } else if ((geographicMapDirectionData == directionFactory.UP)) {
            keyDirection = this.getAIKeyPressed_1(angleIncrementInfo.UP_FRAME);
        } else if ((geographicMapDirectionData == directionFactory.LEFT)) {
            keyDirection = this.getAIKeyPressed_1(angleIncrementInfo.LEFT_FRAME);
        } else if ((geographicMapDirectionData == directionFactory.RIGHT)) {
            keyDirection = this.getAIKeyPressed_1(angleIncrementInfo.RIGHT_FRAME);
        }
        return keyDirection;
    }
    

    function getAngleInfoP_0() {
        return this.angleInfo;
    }
    

    function getName_0() {
        return this.name;
    }
}


