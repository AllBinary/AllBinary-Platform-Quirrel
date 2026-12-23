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

::WorkAreaJTreeJPanel <- class(::JPanel) {
    static jclassname = "WorkAreaJTreeJPanel";
    static jpackage = "org.allbinary.graphics.j2me.workarea";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    rootTreeNode = null;
    workAreaJTree = null;
    highlightedBasicArrayList = null;
    copyJMenuItem = null;
    deleteJMenuItem = null;
    itemJPopupMenu = null;
    itemJScrollPane1 = null;
    rotateJMenuItem = null;
    workAreaPropertiesJPanel = null;

    function initFields_WorkAreaJTreeJPanel() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_WorkAreaJTreeJPanel_1(workAreaName) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_WorkAreaJTreeJPanel();
        this.initComponents_0();
        this.rootTreeNode = ::DefaultMutableTreeNode().jinit_DefaultMutableTreeNode_1(workAreaName);
        this.workAreaPropertiesJPanel.removeAll_0();
        this.updateTree_0();
        this.highlightedBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function add_1(treeNode) {
        this.rootTreeNode.add_1(treeNode);
    }
    

    function updateTree_0() {
        this.workAreaJTree = ::JTree().jinit_JTree_1(this.rootTreeNode);
        this.workAreaJTree.addMouseListener_1(::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1_1(this));
        this.workAreaPropertiesJPanel.removeAll_0();
        this.workAreaPropertiesJPanel.add_1(this.workAreaJTree);
    }
    

    // jquirrel overload: []
    function getNode_1_jo1(treePathArray) {
        local basicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        if ((treePathArray != null)) {
            for (local index = 0; (index < treePathArray.len()); index++) {
                basicArrayList.add_1(this.getNode_1(treePathArray[index]));
            }
        }
        return basicArrayList;
    }
    

    // jquirrel overload: TreePath
    function getNode_1_jo2(treePath) {
        if ((treePath != null)) {
            local obj = treePath.getPath_0();
            if ((obj != null)) {
                local node = obj[::jint(obj.len() - 1)];
                return node;
            }
        }
        return null;
    }

    // Quirrel: Java overloads of getNode_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getNode_1(jarg0) {
        if (::jquirreloverload([jarg0], "[]")) return this.getNode_1_jo1(jarg0);
        return this.getNode_1_jo2(jarg0);
    }
    

    function deselectAll_0() {
        local size = this.highlightedBasicArrayList.size_0();
        this.logUtil.putF_3(("size: " + ::jstr(size)), this, "deselectAll");
        for (local index = 0; (index < size); index++) {
            local node = this.highlightedBasicArrayList.get_1(index);
            ::MyGraphicItemEventService.fire_1(::MyGraphicItemEvent().jinit_MyGraphicItemEvent_1(::MyGraphicItemEventSource().jinit_MyGraphicItemEventSource_2(::MyGraphicItemEventService.staticGet_DESELECT(), node)));
        }
        this.highlightedBasicArrayList.clear_0();
    }
    

    function selectGraphicItem_1(node) {
        this.highlightedBasicArrayList.add_1(node);
        ::MyGraphicItemEventService.fire_1(::MyGraphicItemEvent().jinit_MyGraphicItemEvent_1(::MyGraphicItemEventSource().jinit_MyGraphicItemEventSource_2(::MyGraphicItemEventService.staticGet_SELECT(), node)));
    }
    

    function removeGraphicItem_1(node) {
        ::MyGraphicItemEventService.fire_1(::MyGraphicItemEvent().jinit_MyGraphicItemEvent_1(::MyGraphicItemEventSource().jinit_MyGraphicItemEventSource_2(::MyGraphicItemEventService.staticGet_DELETE(), node)));
    }
    

    function removeCanvas_1(node) {
        ::MyCanvasEventService.fire_1(::MyCanvasEvent().jinit_MyCanvasEvent_1(::MyCanvasEventSource().jinit_MyCanvasEventSource_2(::MyCanvasEventService.staticGet_DELETE(), node)));
    }
    

    function remove_1(treePath) {
        local node = this.getNode_1(treePath);
        if ((node != null)) {
            if (::jinstanceof(node.getUserObject_0(), "CanvasTreeLabel")) {
                this.removeCanvas_1(node);
            } else {
                this.removeGraphicItem_1(node);
            }
        }
        local parent = node.getParent_0();
        parent.remove_1(node);
    }
    

    function copy_0() {
        local treePath = this.workAreaJTree.getSelectionPath_0();
        this.copy_1(treePath);
        this.updateTree_0();
        this.expand_0();
        this.repaint_0();
    }
    

    function copy_1(treePath) {
        local node = this.getNode_1(treePath);
        if ((node != null)) {
            if (::jinstanceof(node.getUserObject_0(), "CanvasTreeLabel")) {
                ::MyCanvasEventService.fire_1(::MyCanvasEvent().jinit_MyCanvasEvent_1(::MyCanvasEventSource().jinit_MyCanvasEventSource_2(::MyCanvasEventService.staticGet_DUPLICATE(), node)));
            } else {
                ::MyGraphicItemEventService.fire_1(::MyGraphicItemEvent().jinit_MyGraphicItemEvent_1(::MyGraphicItemEventSource().jinit_MyGraphicItemEventSource_2(::MyGraphicItemEventService.staticGet_DUPLICATE(), node)));
            }
        }
    }
    

    function rotate_2(treePath, angle) {
        local node = this.getNode_1(treePath);
        if ((node != null)) {
            if (::jinstanceof(node.getUserObject_0(), "CanvasTreeLabel")) {
                ::MyCanvasEventService.fire_1(::MyCanvasEvent().jinit_MyCanvasEvent_1(::MyCanvasEventSource().jinit_MyCanvasEventSource_3(::MyCanvasEventService.staticGet_ROTATE(), angle, node)));
            } else {
                ::MyGraphicItemEventService.fire_1(::MyGraphicItemEvent().jinit_MyGraphicItemEvent_1(::MyGraphicItemEventSource().jinit_MyGraphicItemEventSource_3(::MyGraphicItemEventService.staticGet_ROTATE(), angle, node)));
            }
        }
    }
    

    function getRootTreeNode_0() {
        return this.rootTreeNode;
    }
    

    function expand_0() {
        this.workAreaJTree.expandRow_1(0);
        this.workAreaJTree.expandRow_1(1);
    }
    

    function expand_1(treePath) {
        this.workAreaJTree.expandPath_1(treePath);
    }
    

    function initComponents_0() {
        this.itemJPopupMenu = ::JPopupMenu().jinit_JPopupMenu_0();
        this.deleteJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.copyJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.rotateJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.itemJScrollPane1 = ::JScrollPane().jinit_JScrollPane_0();
        this.workAreaPropertiesJPanel = ::JPanel().jinit_JPanel_0();
        this.itemJPopupMenu.addPopupMenuListener_1(::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1_1(this));
        this.deleteJMenuItem.setText_1("Delete");
        this.deleteJMenuItem.addMouseListener_1(::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2_1(this));
        this.itemJPopupMenu.add_1(this.deleteJMenuItem);
        this.copyJMenuItem.setText_1("Copy");
        this.copyJMenuItem.addMouseListener_1(::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3_1(this));
        this.itemJPopupMenu.add_1(this.copyJMenuItem);
        this.rotateJMenuItem.setText_1("Rotate 45*");
        this.rotateJMenuItem.addMouseListener_1(::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4_1(this));
        this.itemJPopupMenu.add_1(this.rotateJMenuItem);
        this.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 1));
        this.workAreaPropertiesJPanel.addMouseListener_1(::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5().jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5_1(this));
        this.workAreaPropertiesJPanel.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 0));
        this.itemJScrollPane1.setViewportView_1(this.workAreaPropertiesJPanel);
        this.add_1(this.itemJScrollPane1);
    }
    

    function rotateJMenuItemMousePressed_1(evt) {
        try {
            local treePath = this.workAreaJTree.getSelectionPath_0();
            this.rotate_2(treePath, 45);
            this.updateTree_0();
            this.expand_0();
            this.repaint_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "rotateJMenuItemMousePressed", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function workAreaJTreeMousePressed_1(evt) {
        try {
            local selectedTreePathArray = this.workAreaJTree.getSelectionPaths_0();
            local list = this.getNode_1(selectedTreePathArray);
            if ((list.size_0() > 0)) {
                if ((((evt.getModifiers_0() & evt.BUTTON3_MASK)) == evt.BUTTON3_MASK)) {
                    for (local index = 0; (index < selectedTreePathArray.len()); index++) {
                        local defaultMutableTreeNode = list.get_1(index);
                        if (::jinstanceof(defaultMutableTreeNode.getUserObject_0(), "CanvasTreeLabel")) {
                            this.itemJPopupMenu.show_3(this, evt.getX_0(), evt.getY_0());
                        } else {
                            this.itemJPopupMenu.show_3(this, evt.getX_0(), evt.getY_0());
                        }
                    }
                }
                if ((((evt.getModifiers_0() & evt.BUTTON1_MASK)) == evt.BUTTON1_MASK)) {
                    this.deselectAll_0();
                    for (local index = 0; (index < selectedTreePathArray.len()); index++) {
                        local defaultMutableTreeNode = list.get_1(index);
                        if (::jinstanceof(defaultMutableTreeNode.getUserObject_0(), "CanvasTreeLabel")) {
                            ::MyCanvasEventService.fire_1(::MyCanvasEvent().jinit_MyCanvasEvent_1(::MyCanvasEventSource().jinit_MyCanvasEventSource_2(::MyCanvasEventService.staticGet_SELECT(), defaultMutableTreeNode)));
                        } else {
                            this.selectGraphicItem_1(defaultMutableTreeNode);
                        }
                    }
                }
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "workAreaJTreeMousePressed", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function itemJPopupMenuPopupMenuWillBecomeInvisible_1(evt) {
    }
    

    function itemJPopupMenuPopupMenuWillBecomeVisible_1(evt) {
    }
    

    function copyJMenuItemMousePressed_1(evt) {
        try {
            this.copy_0();
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "copyJMenuItemMousePressed", e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function deleteJMenuItemMousePressed_1(evt) {
        try {
            local selectedTreePathArray = this.workAreaJTree.getSelectionPaths_0();
            for (local index = 0; (index < selectedTreePathArray.len()); index++) {
                local treePath = selectedTreePathArray[index];
                this.remove_1(treePath);
                this.updateTree_0();
                this.expand_0();
                this.repaint_0();
            }
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "deleteJMenuItemMousePressed", e);
            } else {
                throw jcaught3;
            }
        }
    }
    

    function workAreaPropertiesJPanelMousePressed_1(evt) {
    }
}

::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1 <- class(::MouseAdapter) {
    static jclassname = "WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1";
    static jpackage = "org.allbinary.graphics.j2me.workarea";
    static jinterfaces = " ";
    jouter = null;

    function initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1() {
            ;
    }
        

        function jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1_1(jouter) {
            ::MouseAdapter.jinit_MouseAdapter_0.call(this);
            this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_updateTree_1();
            this.jouter = jouter;
            return this;
        }
        

        function mousePressed_1(evt) {
            this.jouter.workAreaJTreeMousePressed_1(evt);
        }
}

::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.graphics.j2me.workarea";
    static jinterfaces = " PopupMenuListener ";
    jouter = null;

    function initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function popupMenuCanceled_1(evt) {
        }
        

        function popupMenuWillBecomeInvisible_1(evt) {
            this.jouter.itemJPopupMenuPopupMenuWillBecomeInvisible_1(evt);
        }
        

        function popupMenuWillBecomeVisible_1(evt) {
            this.jouter.itemJPopupMenuPopupMenuWillBecomeVisible_1(evt);
        }
}

::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2 <- class(::MouseAdapter) {
    static jclassname = "WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2";
    static jpackage = "org.allbinary.graphics.j2me.workarea";
    static jinterfaces = " ";
    jouter = null;

    function initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2() {
            ;
    }
        

        function jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2_1(jouter) {
            ::MouseAdapter.jinit_MouseAdapter_0.call(this);
            this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_2();
            this.jouter = jouter;
            return this;
        }
        

        function mousePressed_1(evt) {
            this.jouter.deleteJMenuItemMousePressed_1(evt);
        }
}

::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3 <- class(::MouseAdapter) {
    static jclassname = "WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3";
    static jpackage = "org.allbinary.graphics.j2me.workarea";
    static jinterfaces = " ";
    jouter = null;

    function initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3() {
            ;
    }
        

        function jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3_1(jouter) {
            ::MouseAdapter.jinit_MouseAdapter_0.call(this);
            this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_3();
            this.jouter = jouter;
            return this;
        }
        

        function mousePressed_1(evt) {
            this.jouter.copyJMenuItemMousePressed_1(evt);
        }
}

::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4 <- class(::MouseAdapter) {
    static jclassname = "WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4";
    static jpackage = "org.allbinary.graphics.j2me.workarea";
    static jinterfaces = " ";
    jouter = null;

    function initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4() {
            ;
    }
        

        function jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4_1(jouter) {
            ::MouseAdapter.jinit_MouseAdapter_0.call(this);
            this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_4();
            this.jouter = jouter;
            return this;
        }
        

        function mousePressed_1(evt) {
            this.jouter.rotateJMenuItemMousePressed_1(evt);
        }
}

::WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5 <- class(::MouseAdapter) {
    static jclassname = "WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5";
    static jpackage = "org.allbinary.graphics.j2me.workarea";
    static jinterfaces = " ";
    jouter = null;

    function initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5() {
            ;
    }
        

        function jinit_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5_1(jouter) {
            ::MouseAdapter.jinit_MouseAdapter_0.call(this);
            this.initFields_WorkAreaJTreeJPanel_WorkAreaJTreeJPanel_Anon_initComponents_5();
            this.jouter = jouter;
            return this;
        }
        

        function mousePressed_1(evt) {
            this.jouter.workAreaPropertiesJPanelMousePressed_1(evt);
        }
}


