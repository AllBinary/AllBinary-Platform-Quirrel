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
// package org.allbinary.graphics.j2me.workarea.tools.event

::MyGraphicItemEventSource <- class(::JObject) {
    static jclassname = "MyGraphicItemEventSource";
    static jpackage = "org.allbinary.graphics.j2me.workarea.tools.event";
    static jinterfaces = " ";
    command = null;
    treeNode = null;
    angle = 0.0;

    function initFields_MyGraphicItemEventSource() {
        ;
        ;
        this.angle = 0.0;
    }
    

    function jinit_MyGraphicItemEventSource_2(command, treeNode) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MyGraphicItemEventSource();
        this.command = command;
        this.treeNode = treeNode;
        return this;
    }
    

    function jinit_MyGraphicItemEventSource_3(command, angle, treeNode) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MyGraphicItemEventSource();
        this.command = command;
        this.treeNode = treeNode;
        this.setAngle_1(angle);
        return this;
    }
    

    function getCommand_0() {
        return this.command;
    }
    

    function getTreeNode_0() {
        return this.treeNode;
    }
    

    function getAngle_0() {
        return this.angle;
    }
    

    function setAngle_1(angle) {
        this.angle = angle;
    }
}


