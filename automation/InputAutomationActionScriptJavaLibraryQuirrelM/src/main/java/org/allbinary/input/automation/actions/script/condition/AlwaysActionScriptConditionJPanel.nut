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
// package org.allbinary.input.automation.actions.script.condition

::AlwaysActionScriptConditionJPanel <- class(::JPanel) {
    static jclassname = "AlwaysActionScriptConditionJPanel";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    alwaysActionScriptConditionInterface = null;
    alwaysActionJButton = null;
    alwaysActionJDialog = null;
    alwaysJComboBox = null;
    jLabel1 = null;
    jLabel2 = null;
    okJButton = null;
    titleJLabel = null;

    function initFields_AlwaysActionScriptConditionJPanel() {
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
    }
    

    function jinit_AlwaysActionScriptConditionJPanel_1(alwaysActionScriptConditionInterface) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_AlwaysActionScriptConditionJPanel();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents_0();
        this.alwaysActionScriptConditionInterface = alwaysActionScriptConditionInterface;
        this.set_0();
        return this;
    }
    

    function set_0() {
        if (this.alwaysActionScriptConditionInterface.isIsOn_0()) {
            this.alwaysJComboBox.setSelectedIndex_1(0);
        } else {
            this.alwaysJComboBox.setSelectedIndex_1(1);
        }
        this.alwaysActionScriptConditionInterface.log_0();
    }
    

    function update_0() {
        if ((this.alwaysJComboBox.getSelectedIndex_0() == 0)) {
            this.alwaysActionScriptConditionInterface.setIsOn_1(true);
        } else {
            this.alwaysActionScriptConditionInterface.setIsOn_1(false);
        }
        this.alwaysActionScriptConditionInterface.log_0();
    }
    

    function getAlwaysActionJDialog_0() {
        return this.alwaysActionJDialog;
    }
    

    function setAlwaysActionJDialog_1(alwaysActionJDialog) {
        this.alwaysActionJDialog = alwaysActionJDialog;
    }
    

    function initComponents_0() {
        this.alwaysActionJDialog = ::JDialog().jinit_JDialog_0();
        this.titleJLabel = ::JLabel().jinit_JLabel_0();
        this.okJButton = ::JButton().jinit_JButton_0();
        this.jLabel2 = ::JLabel().jinit_JLabel_0();
        this.alwaysJComboBox = ::JComboBox().jinit_JComboBox_0();
        this.alwaysActionJButton = ::JButton().jinit_JButton_0();
        this.jLabel1 = ::JLabel().jinit_JLabel_0();
        this.alwaysActionJDialog.setMinimumSize_1(::Dimension().jinit_Dimension_2(250, 150));
        this.titleJLabel.setText_1("Always Condition Options");
        this.okJButton.setText_1("OK");
        this.okJButton.addActionListener_1(::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1().jinit_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1_1(this));
        this.jLabel2.setText_1("On:");
        this.alwaysJComboBox.setModel_1(::DefaultComboBoxModel().jinit_DefaultComboBoxModel_1(["true", "false"]));
        local alwaysActionJDialogLayout = ::GroupLayout().jinit_GroupLayout_1(this.alwaysActionJDialog.getContentPane_0());
        this.alwaysActionJDialog.getContentPane_0().setLayout_1(alwaysActionJDialogLayout);
        alwaysActionJDialogLayout.setHorizontalGroup_1(alwaysActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(alwaysActionJDialogLayout.createSequentialGroup_0().addGroup_1(alwaysActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(alwaysActionJDialogLayout.createSequentialGroup_0().addGap_3(47, 47, 47).addGroup_1(alwaysActionJDialogLayout.createParallelGroup_2(::GroupLayout.staticGet_Alignment().LEADING, false).addGroup_2(::GroupLayout.staticGet_Alignment().TRAILING, alwaysActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.jLabel2).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).addComponent_4(this.alwaysJComboBox, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addComponent_1(this.titleJLabel))).addGroup_1(alwaysActionJDialogLayout.createSequentialGroup_0().addGap_3(79, 79, 79).addComponent_1(this.okJButton))).addContainerGap_2(45, ::Short.staticGet_MAX_VALUE())));
        alwaysActionJDialogLayout.setVerticalGroup_1(alwaysActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(alwaysActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.titleJLabel).addGap_3(20, 20, 20).addGroup_1(alwaysActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_4(this.alwaysJComboBox, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.jLabel2)).addGap_3(15, 15, 15).addComponent_1(this.okJButton).addContainerGap_0()));
        this.setMinimumSize_1(::Dimension().jinit_Dimension_2(100, 0));
        this.alwaysActionJButton.setText_1("Edit");
        this.alwaysActionJButton.addActionListener_1(::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2().jinit_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2_1(this));
        this.jLabel1.setText_1("Always:");
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(this.jLabel1).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, 33, ::Short.staticGet_MAX_VALUE()).addComponent_1(this.alwaysActionJButton)));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel1).addComponent_1(this.alwaysActionJButton)));
    }
    

    function okJButtonActionPerformed_1(evt) {
        this.update_0();
        this.getAlwaysActionJDialog_0().setVisible_1(false);
    }
    

    function alwaysActionJButtonActionPerformed_1(evt) {
        this.getAlwaysActionJDialog_0().setVisible_1(true);
    }
}

::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.okJButtonActionPerformed_1(evt);
        }
}

::AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2 <- class(::JObject) {
    static jclassname = "AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2() {
            ;
    }
        

        function jinit_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_AlwaysActionScriptConditionJPanel_AlwaysActionScriptConditionJPanel_Anon_initComponents_2();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.alwaysActionJButtonActionPerformed_1(evt);
        }
}


