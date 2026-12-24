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
// package org.allbinary.graphics.j2me.workarea.tools

::ToolFactory <- class(::JObject) {
    static jclassname = "ToolFactory";
    static jpackage = "org.allbinary.graphics.j2me.workarea.tools";
    static jinterfaces = " ";
    static jclinitstate = [0, "ToolFactory"];
    logUtil = null;
    commonStrings = null;
    selectedTool = null;
    tool = null;
    SELECTED_LABEL = null;

    function initFields_ToolFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.selectedTool = null;
        this.tool = null;
        this.SELECTED_LABEL = "Selected: ";
    }

    function jinit_ToolFactory_0() {
        if (::ToolFactory.jclinitstate[0] != 3) ::jclinit(::ToolFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ToolFactory();
        return this;
    }
    function staticGet_instance() {
        if (::ToolFactory.jclinitstate[0] != 3) {
            ::jclinit(::ToolFactory);
            if (!("ToolFactory.instance" in ::jstatic)) {
                ::jstatic["ToolFactory.instance"] <- null;
                ::jstatic["ToolFactory.instance"] <- ::ToolFactory().jinit_ToolFactory_0();
            }
        }
        return ::jstatic["ToolFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ToolFactory.jclinitstate[0] != 3) ::jclinit(::ToolFactory);
        ::jstatic["ToolFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ToolFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ToolFactory.staticGet_instance();
    }
    

    function setSelectedTool_1(tool) {
        try {
            ::StatusFactory.getInstance_0().setStatus_1((this.SELECTED_LABEL + tool));
            this.tool = tool;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "setSelectionTool", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getSelectedToolFactory_0() {
        ::StatusFactory.getInstance_0().setStatus_1(("Tool In Use: " + this.tool));
        if ((this.tool != null)) {
            this.selectedTool = ::GraphicItemFactory.getInstance_0().getInstance_1(this.tool);
            this.logUtil.putF_3(("New Tool: " + ::jstr(this.selectedTool)), this, "getSelectedToolFactory");
            return this.selectedTool;
        } else {
            return null;
        }
    }
}


