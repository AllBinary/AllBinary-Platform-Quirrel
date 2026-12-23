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
// package org.allbinary.input.automation.module.generic.configuration.profile.actions

::GenericProfileActionJPanel <- class(::JPanel) {
    static jclassname = "GenericProfileActionJPanel";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions";
    static jinterfaces = " ";
    logUtil = null;
    genericProfileAction = null;
    genericProfileActionScriptJPanel = null;
    blankProfileActionScriptJPanel = null;
    genericProfileActionScriptJScrollPane = null;
    ifJLabel = null;
    newAlwaysJButton = null;
    newColorAtJButton = null;
    newTimeIntervalJButton = null;

    function initFields_GenericProfileActionJPanel() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_GenericProfileActionJPanel_0() {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_GenericProfileActionJPanel();
        this.initComponents_0();
        return this;
    }
    

    function updateProfileActionUI_0() {
        this.blankProfileActionScriptJPanel.removeAll_0();
        local genericProfileActionScriptJPanel = ::GenericProfileActionScriptJPanel().jinit_GenericProfileActionScriptJPanel_0();
        ::JTreeInterfaceFactory.getInstance_0().set_1(genericProfileActionScriptJPanel);
        this.setGenericProfileActionScriptJPanel_1(genericProfileActionScriptJPanel);
        this.getGenericProfileActionScriptJPanel_0().setGenericProfileActionScript_1(this.getGenericProfileAction_0().getGenericProfileActionScript_0());
        this.getGenericProfileActionScriptJPanel_0().updateJTree_0();
        local layout = this.blankProfileActionScriptJPanel.getLayout_0();
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 395, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.getGenericProfileActionScriptJPanel_0(), ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 256, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.getGenericProfileActionScriptJPanel_0(), ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()));
        this.logUtil.putF_3("Updated UI", this, "updateUI");
    }
    

    function getGenericProfileAction_0() {
        return this.genericProfileAction;
    }
    

    function setGenericProfileAction_1(genericProfileAction) {
        this.genericProfileAction = genericProfileAction;
    }
    

    function getGenericProfileActionScriptJPanel_0() {
        return this.genericProfileActionScriptJPanel;
    }
    

    function setGenericProfileActionScriptJPanel_1(genericProfileActionScriptJPanel) {
        this.genericProfileActionScriptJPanel = genericProfileActionScriptJPanel;
    }
    

    function initComponents_0() {
        this.genericProfileActionScriptJScrollPane = ::JScrollPane().jinit_JScrollPane_0();
        this.blankProfileActionScriptJPanel = ::JPanel().jinit_JPanel_0();
        this.ifJLabel = ::JLabel().jinit_JLabel_0();
        this.newColorAtJButton = ::JButton().jinit_JButton_0();
        this.newTimeIntervalJButton = ::JButton().jinit_JButton_0();
        this.newAlwaysJButton = ::JButton().jinit_JButton_0();
        this.setMinimumSize_1(::Dimension().jinit_Dimension_2(440, 275));
        this.setPreferredSize_1(::Dimension().jinit_Dimension_2(440, 275));
        this.genericProfileActionScriptJScrollPane.setPreferredSize_1(::Dimension().jinit_Dimension_2(474, 270));
        this.blankProfileActionScriptJPanel.setMinimumSize_1(::Dimension().jinit_Dimension_2(400, 200));
        local blankProfileActionScriptJPanelLayout = ::GroupLayout().jinit_GroupLayout_1(this.blankProfileActionScriptJPanel);
        this.blankProfileActionScriptJPanel.setLayout_1(blankProfileActionScriptJPanelLayout);
        blankProfileActionScriptJPanelLayout.setHorizontalGroup_1(blankProfileActionScriptJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 9996, ::Short.staticGet_MAX_VALUE()));
        blankProfileActionScriptJPanelLayout.setVerticalGroup_1(blankProfileActionScriptJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 9967, ::Short.staticGet_MAX_VALUE()));
        this.genericProfileActionScriptJScrollPane.setViewportView_1(this.blankProfileActionScriptJPanel);
        this.ifJLabel.setText_1("Conditions:");
        this.newColorAtJButton.setText_1("Color Range At");
        this.newColorAtJButton.addActionListener_1(::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1().jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1_1(this));
        this.newTimeIntervalJButton.setText_1("Time Interval");
        this.newTimeIntervalJButton.addActionListener_1(::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2().jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2_1(this));
        this.newAlwaysJButton.setText_1("Always On/Off");
        this.newAlwaysJButton.addActionListener_1(::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3().jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3_1(this));
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(this.ifJLabel).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.newColorAtJButton).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.newTimeIntervalJButton).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.newAlwaysJButton).addContainerGap_2(61, ::Short.staticGet_MAX_VALUE())).addComponent_4(this.genericProfileActionScriptJScrollPane, ::GroupLayout.staticGet_DEFAULT_SIZE(), 440, ::Short.staticGet_MAX_VALUE()));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_4(this.ifJLabel, ::GroupLayout.staticGet_PREFERRED_SIZE(), 14, ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.newColorAtJButton).addComponent_1(this.newTimeIntervalJButton).addComponent_1(this.newAlwaysJButton)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.genericProfileActionScriptJScrollPane, ::GroupLayout.staticGet_DEFAULT_SIZE(), 246, ::Short.staticGet_MAX_VALUE())));
    }
    

    function newTimeIntervalJButtonActionPerformed_1(evt) {
        this.logUtil.putF_3("New Time Interval Action Condition", this, "newTimeIntervalJButtonActionPerformed");
        this.getGenericProfileAction_0().getGenericProfileActionScript_0().addCondition_1(::TimeIntervalActionScriptCondition().jinit_TimeIntervalActionScriptCondition_0());
        this.updateProfileActionUI_0();
    }
    

    function newAlwaysJButtonActionPerformed_1(evt) {
        this.logUtil.putF_3("New EveryTime Action Condition", this, "newEveryTimeJButtonActionPerformed");
        this.getGenericProfileAction_0().getGenericProfileActionScript_0().addCondition_1(::AlwaysActionScriptCondition().jinit_AlwaysActionScriptCondition_0());
        this.updateProfileActionUI_0();
    }
    

    function newColorAtJButtonActionPerformed_1(evt) {
        this.logUtil.putF_3("New Color At Action Condition", this, "newColorAtJButtonActionPerformed");
        this.getGenericProfileAction_0().getGenericProfileActionScript_0().addCondition_1(::ColorAtActionScriptCondition().jinit_ColorAtActionScriptCondition_0());
        this.updateProfileActionUI_0();
    }
}

::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.newColorAtJButtonActionPerformed_1(evt);
        }
}

::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2 <- class(::JObject) {
    static jclassname = "GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2() {
            ;
    }
        

        function jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_2();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.newTimeIntervalJButtonActionPerformed_1(evt);
        }
}

::GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3 <- class(::JObject) {
    static jclassname = "GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3";
    static jpackage = "org.allbinary.input.automation.module.generic.configuration.profile.actions";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3() {
            ;
    }
        

        function jinit_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_GenericProfileActionJPanel_GenericProfileActionJPanel_Anon_initComponents_3();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.newAlwaysJButtonActionPerformed_1(evt);
        }
}


