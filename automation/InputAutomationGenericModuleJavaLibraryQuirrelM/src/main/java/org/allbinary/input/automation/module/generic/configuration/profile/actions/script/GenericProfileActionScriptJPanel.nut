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
// package org.allbinary.input.automation.module.generic.configuration.profile.actions.script

::GenericProfileActionScriptJPanel <- class(::JPanel) {
    static jclassname = "GenericProfileActionScriptJPanel";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions.script";
    static jinterfaces = " JTreeInterface ";
    logUtil = null;
    commonStrings = null;
    defaultMutableTreeNode = null;
    genericProfileActionScript = null;
    actionScriptJTree = null;
    jScrollPane1 = null;

    function initFields_GenericProfileActionScriptJPanel() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.defaultMutableTreeNode = ::DefaultMutableTreeNode().jinit_DefaultMutableTreeNode_1("Root");
        ;
        ;
        ;
    }
    

    function jinit_GenericProfileActionScriptJPanel_0() {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_GenericProfileActionScriptJPanel();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents_0();
        return this;
    }
    

    function updateJTree_0() {
        local defaultTreeModel = ::DefaultTreeModel().jinit_DefaultTreeModel_1(this.getGenericProfileActionScript_0());
        this.getActionScriptJTree_0().setModel_1(defaultTreeModel);
        this.repaint_0();
        this.logUtil.putF_3("Updated UI", this, "updateJTree");
    }
    

    function getGenericProfileActionScript_0() {
        return this.genericProfileActionScript;
    }
    

    function setGenericProfileActionScript_1(genericProfileActionScript) {
        this.genericProfileActionScript = genericProfileActionScript;
    }
    

    function getActionScriptJTree_0() {
        return this.actionScriptJTree;
    }
    

    function setActionScriptJTree_1(actionScriptJTree) {
        this.actionScriptJTree = actionScriptJTree;
    }
    

    function initComponents_0() {
        this.jScrollPane1 = ::JScrollPane().jinit_JScrollPane_0();
        this.actionScriptJTree = ::JTree().jinit_JTree_0();
        this.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 0));
        this.actionScriptJTree.setPreferredSize_1(::Dimension().jinit_Dimension_2(500, 500));
        this.actionScriptJTree.addMouseListener_1(::GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1().jinit_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1_1(this));
        this.jScrollPane1.setViewportView_1(this.actionScriptJTree);
        this.add_1(this.jScrollPane1);
    }
    

    function actionScriptJTreeMouseReleased_1(evt) {
        local button = evt.getButton_0();
        if ((button == ::MouseEvent.staticGet_BUTTON3())) {
            local treePath = this.getActionScriptJTree_0().getSelectionPath_0();
            if ((treePath != null)) {
                local anyType = treePath.getLastPathComponent_0();
                if (::jinstanceof(anyType, "CustomTreeNodeInterface")) {
                    local customTreeNodeInterface = anyType;
                    local jPopupMenu = customTreeNodeInterface.getJPopupMenu_0();
                    jPopupMenu.show_3(evt.getSource_0(), evt.getX_0(), evt.getY_0());
                }
            }
        }
    }
    

    function actionScriptJTreeMouseClicked_1(evt) {
    }
}

::GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1 <- class(::MouseAdapter) {
    static jclassname = "GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions.script";
    static jinterfaces = " ";
    jouter = null;

    function initFields_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1_1(jouter) {
            ::MouseAdapter.jinit_MouseAdapter_0.call(this);
            this.initFields_GenericProfileActionScriptJPanel_GenericProfileActionScriptJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function mouseClicked_1(evt) {
            this.jouter.actionScriptJTreeMouseClicked_1(evt);
        }
        

        function mouseReleased_1(evt) {
            this.jouter.actionScriptJTreeMouseReleased_1(evt);
        }
}


