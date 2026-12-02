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

::ActionScriptItemJPanel <- class(::JPanel) {
    static jclassname = "ActionScriptItemJPanel";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions.script";
    static jinterfaces = " ";
    childActionScriptConditionJPanel = null;
    newActionScriptConditionJPanel = null;
    newActionScriptInputJPanel = null;
    removeJPanel = null;
    scriptItemJPanel = null;

    function initFields_ActionScriptItemJPanel() {
        this.childActionScriptConditionJPanel = null;
        this.newActionScriptConditionJPanel = null;
        this.newActionScriptInputJPanel = null;
        this.removeJPanel = null;
        this.scriptItemJPanel = null;
    }
    

    function jinit_ActionScriptItemJPanel_0() {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_ActionScriptItemJPanel();
        this.initComponents_0();
        return this;
    }
    

    function getNewActionScriptInputJPanel_0() {
        return this.newActionScriptInputJPanel;
    }
    

    function setNewActionScriptInputJPanel_1(newActionScriptInputJPanel) {
        this.newActionScriptInputJPanel = newActionScriptInputJPanel;
    }
    

    function getRemoveJPanel_0() {
        return this.removeJPanel;
    }
    

    function setRemoveJPanel_1(removeJPanel) {
        this.removeJPanel = removeJPanel;
    }
    

    function getScriptItemJPanel_0() {
        return this.scriptItemJPanel;
    }
    

    function setScriptItemJPanel_1(scriptItemJPanel) {
        this.scriptItemJPanel = scriptItemJPanel;
    }
    

    function getNewActionScriptConditionJPanel_0() {
        return this.newActionScriptConditionJPanel;
    }
    

    function setNewActionScriptConditionJPanel_1(newActionScriptConditionJPanel) {
        this.newActionScriptConditionJPanel = newActionScriptConditionJPanel;
    }
    

    function getChildActionScriptConditionJPanel_0() {
        return this.childActionScriptConditionJPanel;
    }
    

    function setChildActionScriptConditionJPanel_1(childActionScriptConditionJPanel) {
        this.childActionScriptConditionJPanel = childActionScriptConditionJPanel;
    }
    

    function initComponents_0() {
        this.newActionScriptInputJPanel = ::JPanel().jinit_JPanel_0();
        this.childActionScriptConditionJPanel = ::JPanel().jinit_JPanel_0();
        this.newActionScriptConditionJPanel = ::JPanel().jinit_JPanel_0();
        this.scriptItemJPanel = ::JPanel().jinit_JPanel_0();
        this.removeJPanel = ::JPanel().jinit_JPanel_0();
        this.newActionScriptInputJPanel.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 0));
        local childActionScriptConditionJPanelLayout = ::GroupLayout().jinit_GroupLayout_1(this.childActionScriptConditionJPanel);
        this.childActionScriptConditionJPanel.setLayout_1(childActionScriptConditionJPanelLayout);
        childActionScriptConditionJPanelLayout.setHorizontalGroup_1(childActionScriptConditionJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 229, ::Short.staticGet_MAX_VALUE()));
        childActionScriptConditionJPanelLayout.setVerticalGroup_1(childActionScriptConditionJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 8, ::Short.staticGet_MAX_VALUE()));
        this.newActionScriptConditionJPanel.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 0));
        this.scriptItemJPanel.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 1));
        this.removeJPanel.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 1));
        this.removeJPanel.setMinimumSize_1(::Dimension().jinit_Dimension_2(30, 20));
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_4(this.scriptItemJPanel, ::GroupLayout.staticGet_PREFERRED_SIZE(), 167, ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.removeJPanel, ::GroupLayout.staticGet_DEFAULT_SIZE(), 56, ::Short.staticGet_MAX_VALUE())).addComponent_4(this.newActionScriptInputJPanel, ::GroupLayout.staticGet_DEFAULT_SIZE(), 229, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.newActionScriptConditionJPanel, ::GroupLayout.staticGet_DEFAULT_SIZE(), 229, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.childActionScriptConditionJPanel, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_4(this.scriptItemJPanel, ::GroupLayout.staticGet_DEFAULT_SIZE(), 31, ::Short.staticGet_MAX_VALUE()).addComponent_5(this.removeJPanel, ::GroupLayout.staticGet_Alignment().TRAILING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 31, ::Short.staticGet_MAX_VALUE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.childActionScriptConditionJPanel, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.newActionScriptConditionJPanel, ::GroupLayout.staticGet_PREFERRED_SIZE(), 28, ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.newActionScriptInputJPanel, ::GroupLayout.staticGet_PREFERRED_SIZE(), 30, ::GroupLayout.staticGet_PREFERRED_SIZE())));
    }
}


