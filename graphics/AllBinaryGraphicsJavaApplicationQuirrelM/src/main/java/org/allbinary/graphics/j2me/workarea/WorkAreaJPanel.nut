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
// package org.allbinary.graphics.j2me.workarea

::WorkAreaJPanel <- class(::JPanel) {
    static jclassname = "WorkAreaJPanel";
    static jpackage = "org.allbinary.graphics.j2me.workarea";
    static jinterfaces = " WorkAreaJPanelInterface MyCanvasEventListener EventListener Runnable ";
    logUtil = null;
    canvasJPanelList = null;
    canvasHolderJPanel = null;
    name = null;
    selectedFrame = 0;
    propertiesJPanel = null;
    workAreaJTreeJPanel = null;
    isPlaying = false;
    innerJPanel = null;

    function initFields_WorkAreaJPanel() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        this.isPlaying = false;
        ;
    }
    function staticGet_document() {
        if (!("WorkAreaJPanel.document" in ::jstatic)) {
            ::jstatic["WorkAreaJPanel.document"] <- null;
            ::jstatic["WorkAreaJPanel.document"] <- null;
        }
        return ::jstatic["WorkAreaJPanel.document"];
    }
    function staticSet_document(value) {
        ::jstatic["WorkAreaJPanel.document"] <- value;
        return value;
    };
    

    function jinit_WorkAreaJPanel_4(name, dimension, x, y) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_WorkAreaJPanel();
        try {
            this.initComponents_0();
            this.name = name;
            this.initMyComponents_1(dimension);
            this.workAreaJTreeJPanel = ::WorkAreaJTreeJPanel().jinit_WorkAreaJTreeJPanel_1(this.name);
            local canvasJPanel = ::CanvasJPanel().jinit_CanvasJPanel_4(this.workAreaJTreeJPanel, this.getSize_0(), x, y);
            this.canvasJPanelList.add_1(canvasJPanel);
            this.selectedFrame = 0;
            this.propertiesJPanel.set_1(this.workAreaJTreeJPanel);
            this.canvasHolderJPanel.add_1(canvasJPanel);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw e;
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function jinit_WorkAreaJPanel_2(workAreaDom, dimension) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_WorkAreaJPanel();
        try {
            this.initComponents_0();
            this.name = ::jcall(workAreaDom, "getName_0");
            this.initMyComponents_1(dimension);
            local canvasNodeList = workAreaDom.getCanvasNodes_0();
            local numberOfFrames = canvasNodeList.size_0();
            for (local index = 0; (index < numberOfFrames); index++) {
                local node = canvasNodeList.get_1(index);
                local canvasJPanel = ::CanvasJPanel().jinit_CanvasJPanel_3(this.workAreaJTreeJPanel, this.getSize_0(), ::CanvasDom().jinit_CanvasDom_1(node));
                this.canvasJPanelList.add_1(canvasJPanel);
            }
            this.selectedFrame = 0;
            this.canvasHolderJPanel.add_1(this.getCurrentFrame_0());
            this.propertiesJPanel.set_1(this.workAreaJTreeJPanel);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::LOGGING.contains_1(::LOGGING.staticGet_LOADINGERROR())) {
                this.logUtil.put_4("Constructor Error", this, "WorkAreaJPanel", e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
        return this;
    }
    

    function initMyComponents_1(dimension) {
        this.workAreaJTreeJPanel = ::WorkAreaJTreeJPanel().jinit_WorkAreaJTreeJPanel_1(this.name);
        this.canvasHolderJPanel = ::JPanel().jinit_JPanel_0();
        this.canvasHolderJPanel.setSize_1(dimension);
        this.canvasHolderJPanel.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 1));
        this.setSize_1(dimension);
        this.canvasJPanelList = ::LinkedList().jinit_LinkedList_0();
        local gridBagLayout = ::GridBagLayout().jinit_GridBagLayout_0();
        local gridBagConstraints = ::GridBagConstraints().jinit_GridBagConstraints_0();
        this.innerJPanel.setLayout_1(gridBagLayout);
        gridBagConstraints.gridx = 0;
        gridBagConstraints.gridy = 0;
        gridBagConstraints.gridwidth = 1;
        gridBagConstraints.fill = ::GridBagConstraints.staticGet_BOTH();
        gridBagConstraints.weightx = 0.05;
        gridBagConstraints.weighty = 0.05;
        local toolJPanel = ::ToolJPanel().jinit_ToolJPanel_0();
        gridBagLayout.setConstraints_2(toolJPanel, gridBagConstraints);
        this.innerJPanel.add_1(toolJPanel);
        gridBagConstraints = ::GridBagConstraints().jinit_GridBagConstraints_0();
        gridBagConstraints.gridx = 1;
        gridBagConstraints.gridy = 0;
        gridBagConstraints.gridwidth = 6;
        gridBagConstraints.fill = ::GridBagConstraints.staticGet_BOTH();
        gridBagConstraints.weightx = 1;
        gridBagConstraints.weighty = 1;
        gridBagLayout.setConstraints_2(this.canvasHolderJPanel, gridBagConstraints);
        this.innerJPanel.add_1(this.canvasHolderJPanel);
        gridBagConstraints = ::GridBagConstraints().jinit_GridBagConstraints_0();
        gridBagConstraints.gridx = 8;
        gridBagConstraints.gridy = 0;
        gridBagConstraints.gridwidth = ::GridBagConstraints.staticGet_REMAINDER();
        gridBagConstraints.fill = ::GridBagConstraints.staticGet_BOTH();
        gridBagConstraints.weightx = 0.1;
        gridBagConstraints.weighty = 0.1;
        this.propertiesJPanel = ::PropertiesJPanel().jinit_PropertiesJPanel_0();
        gridBagLayout.setConstraints_2(this.propertiesJPanel, gridBagConstraints);
        this.innerJPanel.add_1(this.propertiesJPanel);
        ::MyCanvasEventService.addListener_1(this);
    }
    

    function getCanvasHashMap_0() {
        local canvasJPanelHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        local size = this.canvasJPanelList.size_0();
        for (local index = 0; (index < size); index++) {
            local canvasJPanel = this.canvasJPanelList.get_1(index);
            canvasJPanelHashMap.put_2(canvasJPanel.getTreeNode_0(), index);
        }
        return canvasJPanelHashMap;
    }
    

    function play_0() {
        this.isPlaying = true;
    }
    

    function stop_0() {
        this.isPlaying = false;
    }
    

    function isPlaying_0() {
        return this.isPlaying;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function setName_1(value) {
        this.name = value;
    }
    

    function disableCanvas_0() {
        this.canvasHolderJPanel.removeAll_0();
    }
    

    function enableCanvas_0() {
        this.canvasHolderJPanel.add_1(this.getCurrentFrame_0());
    }
    

    function deselect_0() {
        ::JPanel.setVisible_1.call(this, false);
    }
    

    function select_0() {
        ::JPanel.setVisible_1.call(this, true);
        if ((this.canvasHolderJPanel.getComponentCount_0() == 1)) {
            local component = this.canvasHolderJPanel.getComponent_1(0);
            if ((component != null)) {
                component.repaint_0();
            }
        }
    }
    

    function changeZoom_1(factor) {
        local size = this.canvasJPanelList.size_0();
        for (local index = 0; (index < size); index++) {
            local canvasJPanel = this.canvasJPanelList.get_1(index);
            canvasJPanel.getGrid_0().setZoom_1(::jint(canvasJPanel.getGrid_0().getZoom_0() + factor));
        }
    }
    

    function getCurrentFrame_0() {
        return this.canvasJPanelList.get_1(this.selectedFrame);
    }
    

    function initDuplicate_1(newCanvasJPanel) {
        if ((newCanvasJPanel != null)) {
            this.canvasJPanelList.add_1(newCanvasJPanel);
            this.select_1(::jint(this.canvasJPanelList.size_0() - 1));
        }
    }
    

    // jquirrel overload: MutableTreeNode
    function duplicate_1_jo1(treeNode) {
        local canvasJPanelHashMap = this.getCanvasHashMap_0();
        if (canvasJPanelHashMap.containsKey_1(treeNode)) {
            local frameInteger = canvasJPanelHashMap.get_1(treeNode);
            local canvasJPanel = this.canvasJPanelList.get_1(::jcall(frameInteger, "intValue_0"));
            this.initDuplicate_1(canvasJPanel.duplicate_0());
        }
    }
    

    function autoRotate_2(increments, totalAngle) {
        local incrementAngle = (::jint(totalAngle / increments));
        for (local index = 1; (index < increments); index++) {
            local canvasJPanel = this.getCurrentFrame_0();
            local newCanvasJPanel = canvasJPanel.duplicate_0();
            newCanvasJPanel.setAngle_1(::jint(incrementAngle * index));
            this.initDuplicate_1(newCanvasJPanel);
        }
    }
    

    function explodeAll_0() {
        local canvasJPanel = this.getCurrentFrame_0();
        canvasJPanel.explodeAll_0();
    }
    

    function autoExplode_2(numberOfFrames, explodeType) {
        for (local index = 1; (index < numberOfFrames); index++) {
            local canvasJPanel = this.getCurrentFrame_0();
            local newCanvasJPanel = canvasJPanel.duplicate_0();
            newCanvasJPanel.explode_2(::jint(index + 1), explodeType);
            this.initDuplicate_1(newCanvasJPanel);
        }
    }
    

    function autoMirror_0() {
        local canvasJPanel = this.getCurrentFrame_0();
        local newCanvasJPanel = canvasJPanel.duplicate_0();
        newCanvasJPanel.mirror_0();
        this.initDuplicate_1(newCanvasJPanel);
    }
    

    // jquirrel overload: int
    function select_1_jo1(index) {
        if ((index < this.canvasJPanelList.size_0())) {
            local canvasJPanel = this.canvasJPanelList.get_1(index);
            if ((canvasJPanel != null)) {
                this.canvasHolderJPanel.removeAll_0();
                this.canvasHolderJPanel.add_1(canvasJPanel);
                this.selectedFrame = index;
                canvasJPanel.changed_0();
                this.canvasHolderJPanel.repaint_0();
                canvasJPanel.repaint_0();
            }
        }
    }
    

    // jquirrel overload: MutableTreeNode
    function select_1_jo2(treeNode) {
        local canvasJPanelHashMap = this.getCanvasHashMap_0();
        local frameInteger = canvasJPanelHashMap.get_1(treeNode);
        if ((frameInteger != null)) {
            this.select_1(::jcall(frameInteger, "intValue_0"));
        }
    }
    

    function getDocument_0() {
        return ::WorkAreaJPanel.staticGet_document();
    }
    

    function toDocument_0() {
        ::WorkAreaJPanel.staticSet_document(::DomHelper.getInstance_0().createDocument_0());
        local workAreaNode = ::WorkAreaJPanel.staticGet_document().createElement_1(::WorkAreaDom.staticGet_WORKAREA());
        local nameNode = ::WorkAreaJPanel.staticGet_document().createElement_1(::WorkAreaDom.staticGet_NAME());
        local nameTextNode = ::WorkAreaJPanel.staticGet_document().createTextNode_1(this.name);
        nameNode.appendChild_1(nameTextNode);
        local framesNode = ::WorkAreaJPanel.staticGet_document().createElement_1(::WorkAreaDom.staticGet_FRAMES());
        local size = this.canvasJPanelList.size_0();
        for (local index = 0; (index < size); index++) {
            local canvasJPanel = this.canvasJPanelList.get_1(index);
            framesNode.appendChild_1(canvasJPanel.toDom_0());
        }
        workAreaNode.appendChild_1(nameNode);
        workAreaNode.appendChild_1(framesNode);
        ::WorkAreaJPanel.staticGet_document().appendChild_1(workAreaNode);
        return ::WorkAreaJPanel.staticGet_document();
    }
    

    function initComponents_0() {
        this.innerJPanel = ::JPanel().jinit_JPanel_0();
        this.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 1));
        this.innerJPanel.addKeyListener_1(::WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1().jinit_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1_1(this));
        this.add_1(this.innerJPanel);
    }
    

    function innerJPanelKeyReleased_1(evt) {
        ::StatusFactory.getInstance_0().setStatus_1("Key Pressed1");
    }
    

    function innerJPanelKeyPressed_1(evt) {
        ::StatusFactory.getInstance_0().setStatus_1("Key Pressed2");
    }
    

    function innerJPanelKeyTyped_1(evt) {
        ::StatusFactory.getInstance_0().setStatus_1("Key Pressed3");
    }
    

    function keyPressed_1(keyEvent) {
        this.getCurrentFrame_0().keyPressed_1(keyEvent);
    }
    

    function keyReleased_1(keyEvent) {
    }
    

    function keyTyped_1(keyEvent) {
    }
    

    function delete_1(evt) {
        local canvasJPanelHashMap = this.getCanvasHashMap_0();
        if (canvasJPanelHashMap.containsKey_1(evt.getTreeNode_0())) {
            this.canvasHolderJPanel.removeAll_0();
            local frameInt = canvasJPanelHashMap.get_1(evt.getTreeNode_0());
            this.canvasJPanelList.remove_1(::jcall(frameInt, "intValue_0"));
            this.select_1(::jcall(frameInt, "intValue_0"));
        }
    }
    

    // jquirrel overload: MyCanvasEvent
    function duplicate_1_jo2(evt) {
        this.duplicate_1(evt.getTreeNode_0());
    }

    // Quirrel: Java overloads of duplicate_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function duplicate_1(jarg0) {
        if (::jquirreloverload([jarg0], "MutableTreeNode")) return this.duplicate_1_jo1(jarg0);
        return this.duplicate_1_jo2(jarg0);
    }
    

    // jquirrel overload: MyCanvasEvent
    function select_1_jo3(evt) {
        this.select_1(evt.getTreeNode_0());
        ::StatusFactory.getInstance_0().setStatus_1("Frame Selected");
    }

    // Quirrel: Java overloads of select_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function select_1(jarg0) {
        if (::jquirreloverload([jarg0], "int")) return this.select_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "MutableTreeNode")) return this.select_1_jo2(jarg0);
        return this.select_1_jo3(jarg0);
    }
    

    function rotate_1(evt) {
        local canvasJPanelHashMap = this.getCanvasHashMap_0();
        local treeNode = evt.getTreeNode_0();
        local frameInt = canvasJPanelHashMap.get_1(evt.getTreeNode_0());
        local canvasJPanel = this.canvasJPanelList.get_1(::jcall(frameInt, "intValue_0"));
        if ((canvasJPanel != null)) {
            canvasJPanel.addAngle_1(evt.getAngle_0());
            this.select_1(::jcall(frameInt, "intValue_0"));
        }
        ::StatusFactory.getInstance_0().setStatus_1("Canvas Rotated");
    }
    

    function explode_1(evt) {
        this.explodeAll_0();
    }
    

    function autoExplode_1(evt) {
        this.autoExplode_2(10, 0);
    }
    

    function center_0() {
        local canvasJPanel = this.getCurrentFrame_0();
        canvasJPanel.center_0();
    }
    

    function center_1(evt) {
        this.center_0();
    }
    

    function run_0() {
        try {
            while (true) {
                if (this.isPlaying_0()) {
                    local size = this.canvasJPanelList.size_0();
                    for (local index = 0; (index < size); index++) {
                        if (!this.isPlaying_0()) {
                            break;
                        }
                        this.select_1(index);
                        ::Thread.sleep_1(100);
                    }
                } else {
                    ::Thread.sleep_1(500);
                }
                ::Thread.sleep_1(250);
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            } else {
                throw jcaught2;
            }
        }
    }
}

::WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1 <- class(::KeyAdapter) {
    static jclassname = "WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.graphics.j2me.workarea";
    static jinterfaces = " ";
    jouter = null;

    function initFields_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1_1(jouter) {
            ::KeyAdapter.jinit_KeyAdapter_0.call(this);
            this.initFields_WorkAreaJPanel_WorkAreaJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function keyTyped_1(evt) {
            this.jouter.innerJPanelKeyTyped_1(evt);
        }
        

        function keyPressed_1(evt) {
            this.jouter.innerJPanelKeyPressed_1(evt);
        }
        

        function keyReleased_1(evt) {
            this.jouter.innerJPanelKeyReleased_1(evt);
        }
}


