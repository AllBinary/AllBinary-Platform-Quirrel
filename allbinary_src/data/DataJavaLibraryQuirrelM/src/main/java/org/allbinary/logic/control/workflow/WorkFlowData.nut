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
// package org.allbinary.logic.control.workflow

::WorkFlowData <- class(::JObject) {
    static jclassname = "WorkFlowData";
    static jpackage = "org.allbinary.logic.control.workflow";
    static jinterfaces = " ";
    static jclinitstate = [0, "WorkFlowData"];
    WORKFLOWS = null;
    WORKFLOW = null;
    NAME = null;
    DATA = null;

    function initFields_WorkFlowData() {
        this.WORKFLOWS = "WORKFLOWS";
        this.WORKFLOW = "WORKFLOW";
        this.NAME = "WORKFLOW_NAME";
        this.DATA = "WORKFLOW_DATA";
    }
    function staticGet_instance() {
        if (::WorkFlowData.jclinitstate[0] != 3) {
            ::jclinit(::WorkFlowData);
            if (!("WorkFlowData.instance" in ::jstatic)) {
                ::jstatic["WorkFlowData.instance"] <- null;
                ::jstatic["WorkFlowData.instance"] <- ::WorkFlowData().jinit_WorkFlowData_0();
            }
        }
        return ::jstatic["WorkFlowData.instance"];
    }
    function staticSet_instance(value) {
        if (::WorkFlowData.jclinitstate[0] != 3) ::jclinit(::WorkFlowData);
        ::jstatic["WorkFlowData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WorkFlowData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::WorkFlowData.staticGet_instance();
    }
    

    function jinit_WorkFlowData_0() {
        if (::WorkFlowData.jclinitstate[0] != 3) ::jclinit(::WorkFlowData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WorkFlowData();
        return this;
    }
}


