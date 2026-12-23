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

::TestInputExample <- class(::JObject) {
    static jclassname = "TestInputExample";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " TestInputInterface ";
    testValue = 0;

    function initFields_TestInputExample() {
        ;
    }

    function jinit_TestInputExample_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TestInputExample();
        return this;
    }
    

    function up_0() {
    }
    

    function down_0() {
    }
    

    function left_0() {
        this.testValue += (this.testValue != 2147483647 ? 1 : -4294967295);
    }
    

    function right_0() {
        this.testValue -= (this.testValue != -2147483648 ? 1 : -4294967295);
    }
    

    function strafeLeft_0() {
    }
    

    function strafeRight_0() {
    }
    

    function paint_1(graphics) {
    }
    

    function paintThreed_1(graphics) {
    }
}


