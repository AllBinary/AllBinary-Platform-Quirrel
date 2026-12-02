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

::GraphicItemBuilder <- class(::JObject) {
    static jclassname = "GraphicItemBuilder";
    static jpackage = "org.allbinary.graphics.j2me.workarea.tools";
    static jinterfaces = " ";

    function initFields_GraphicItemBuilder() {
    }
    

    function jinit_GraphicItemBuilder_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GraphicItemBuilder();
        return this;
    }
    

    function getInstance_1(node) {
        local graphicItemName = node.getNodeName_0();
        if ((::jcall(graphicItemName, "compareTo_1", ::PointsDomUtil.getInstance_0().LINES) == 0)) {
            return ::LinesGraphicItem().jinit_LinesGraphicItem_1(node);
        } else {
            throw ::Exception().jinit_Exception_1(("Graphic Item Does Not Exist: " + graphicItemName));
        }
    }
}


