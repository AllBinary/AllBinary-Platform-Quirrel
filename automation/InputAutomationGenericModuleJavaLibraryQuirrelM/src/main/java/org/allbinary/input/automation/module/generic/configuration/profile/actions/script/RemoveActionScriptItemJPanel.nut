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

::RemoveActionScriptItemJPanel <- class(::Panel) {
    static jclassname = "RemoveActionScriptItemJPanel";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions.script";
    static jinterfaces = " ";
    logUtil = null;
    genericProfileActionJPanel = null;
    profileActionScriptConditionInterface = null;
    removeJButton = null;

    function initFields_RemoveActionScriptItemJPanel() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_RemoveActionScriptItemJPanel_2(genericProfileActionJPanel, profileActionScriptConditionInterface) {
        ::Panel.jinit_Panel_0.call(this);
        this.initFields_RemoveActionScriptItemJPanel();
        this.initComponents_0();
        this.genericProfileActionJPanel = genericProfileActionJPanel;
        this.profileActionScriptConditionInterface = profileActionScriptConditionInterface;
        return this;
    }
    

    function initComponents_0() {
        this.removeJButton = ::JButton().jinit_JButton_0();
        this.setLayout_1(::GridLayout().jinit_GridLayout_0());
        this.removeJButton.setText_1("Remove");
        this.removeJButton.addActionListener_1(::RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1().jinit_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1_1(this));
        this.add_1(this.removeJButton);
    }
    

    function removeJButtonActionPerformed_1(evt) {
        local genericProfileAction = this.genericProfileActionJPanel.getGenericProfileAction_0();
        if ((genericProfileAction == null)) {
            this.logUtil.putF_3("GenericProfileAction was null", this, "removeJButtonActionPerformed");
            return;
        }
        genericProfileAction.getGenericProfileActionScript_0().removeCondition_1(this.profileActionScriptConditionInterface);
        this.genericProfileActionJPanel.updateProfileActionUI_0();
    }
}

::RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions.script";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_RemoveActionScriptItemJPanel_RemoveActionScriptItemJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.removeJButtonActionPerformed_1(evt);
        }
}


