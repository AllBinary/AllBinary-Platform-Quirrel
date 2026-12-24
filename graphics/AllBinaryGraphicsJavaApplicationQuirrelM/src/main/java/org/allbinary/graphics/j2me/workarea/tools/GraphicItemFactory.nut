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

::GraphicItemFactory <- class(::JObject) {
    static jclassname = "GraphicItemFactory";
    static jpackage = "org.allbinary.graphics.j2me.workarea.tools";
    static jinterfaces = " ";
    static jclinitstate = [0, "GraphicItemFactory"];
    graphicItems = null;
    DEFAULT = null;

    function initFields_GraphicItemFactory() {
        ;
        this.DEFAULT = ::SelectionToolFactory().jinit_SelectionToolFactory_0();
    }
    function staticGet_instance() {
        if (::GraphicItemFactory.jclinitstate[0] != 3) {
            ::jclinit(::GraphicItemFactory);
            if (!("GraphicItemFactory.instance" in ::jstatic)) {
                ::jstatic["GraphicItemFactory.instance"] <- null;
                ::jstatic["GraphicItemFactory.instance"] <- ::GraphicItemFactory().jinit_GraphicItemFactory_0();
            }
        }
        return ::jstatic["GraphicItemFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GraphicItemFactory.jclinitstate[0] != 3) ::jclinit(::GraphicItemFactory);
        ::jstatic["GraphicItemFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GraphicItemFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GraphicItemFactory.staticGet_instance();
    }
    

    function jinit_GraphicItemFactory_0() {
        if (::GraphicItemFactory.jclinitstate[0] != 3) ::jclinit(::GraphicItemFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GraphicItemFactory();
        this.graphicItems = ::StdUtil.getInstance_0().createHashMap_0();
        this.graphicItems.put_2(::LinesGraphicItem.getStaticName_0(), ::LinesGraphicItemFactory().jinit_LinesGraphicItemFactory_0());
        return this;
    }
    

    // jquirrel overload: String
    function getInstance_1_jo1(itemName) {
        local graphicsItemInterfaceFactoryInterface = this.graphicItems.get_1(itemName);
        if ((graphicsItemInterfaceFactoryInterface == null)) {
            graphicsItemInterfaceFactoryInterface = this.DEFAULT;
        }
        return graphicsItemInterfaceFactoryInterface;
    }
    

    // jquirrel overload: BasicArrayList
    function getInstance_1_jo2(graphicItemNodeList) {
        local numberOfItems = graphicItemNodeList.size_0();
        local graphicItemHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        if (::LOGGING.contains_1(::LOGGING.staticGet_MENUEVENT())) {
        }
        for (local index = 0; (index < numberOfItems); index++) {
            local graphicItem = ::GraphicItemBuilder.getInstance_1(graphicItemNodeList.get_1(index));
            graphicItemHashMap.put_2(graphicItem.getTreeNode_0(), graphicItem);
        }
        return graphicItemHashMap;
    }

    // Quirrel: Java overloads of getInstance_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getInstance_1(jarg0) {
        if (::jquirreloverload([jarg0], "String")) return this.getInstance_1_jo1(jarg0);
        return this.getInstance_1_jo2(jarg0);
    }
}


