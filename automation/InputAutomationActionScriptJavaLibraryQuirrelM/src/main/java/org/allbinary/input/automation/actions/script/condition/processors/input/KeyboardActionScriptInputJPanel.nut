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
// package org.allbinary.input.automation.actions.script.condition.processors.input

::KeyboardActionScriptInputJPanel <- class(::JPanel) {
    static jclassname = "KeyboardActionScriptInputJPanel";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    keyActionScriptInputInterface = null;
    addKeyJLabel = null;
    delayBetweenJLabel = null;
    delayJTextField = null;
    holdTimeJLabel = null;
    inputAutomationTypeJComboBox = null;
    inputTypeJLabel = null;
    jLabel1 = null;
    jPanel1 = null;
    keyActionJButton = null;
    keyActionJDialog = null;
    keyIntegerJComboBox = null;
    keyNameJComboBox = null;
    normalJRadioButton = null;
    okJButton = null;
    pressJRadioButton = null;
    releaseJRadioButton = null;
    sequenceJRadioButton = null;
    simultaneousJRadioButton = null;
    testJLabel = null;
    textJTextField = null;
    timeJTextField = null;
    titleJLabel = null;

    function initFields_KeyboardActionScriptInputJPanel() {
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
        ;
        ;
        ;
        ;
        ;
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
    

    function jinit_KeyboardActionScriptInputJPanel_1(keyActionScriptInputInterface) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_KeyboardActionScriptInputJPanel();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents_0();
        this.keyActionScriptInputInterface = keyActionScriptInputInterface;
        local defaultComboBoxModel = ::DefaultComboBoxModel().jinit_DefaultComboBoxModel_0();
        defaultComboBoxModel.addElement_1(::TempInputRobotNames.staticGet_DX_NAME());
        defaultComboBoxModel.addElement_1(::InputRobot.staticGet_NAME());
        this.inputAutomationTypeJComboBox.setModel_1(defaultComboBoxModel);
        this.keyNameJComboBox.setModel_1(::KeyNameDefaultComboBoxModelFactory.getInstance_0());
        this.keyIntegerJComboBox.setModel_1(::KeyCharDefaultComboBoxModelFactory.getInstance_0());
        if (this.keyActionScriptInputInterface.isNormal_0()) {
            this.normalJRadioButton.setSelected_1(true);
            this.pressJRadioButton.setSelected_1(false);
            this.releaseJRadioButton.setSelected_1(false);
        } else if (this.keyActionScriptInputInterface.isPress_0()) {
            this.normalJRadioButton.setSelected_1(false);
            this.pressJRadioButton.setSelected_1(true);
            this.releaseJRadioButton.setSelected_1(false);
        } else if (this.keyActionScriptInputInterface.isRelease_0()) {
            this.normalJRadioButton.setSelected_1(false);
            this.pressJRadioButton.setSelected_1(false);
            this.releaseJRadioButton.setSelected_1(true);
        }
        this.set_0();
        return this;
    }
    

    function set_0() {
        local inputTypeComboBoxModel = this.inputAutomationTypeJComboBox.getModel_0();
        inputTypeComboBoxModel.setSelectedItem_1(::jcall(this.keyActionScriptInputInterface.getInputRobotInterface_0(), "getName_0"));
        this.textJTextField.setText_1(this.keyActionScriptInputInterface.getText_0());
        this.delayJTextField.setText_1(::Integer.toString_1(this.keyActionScriptInputInterface.getDelayBetweenKeys_0()));
        this.timeJTextField.setText_1(::Integer.toString_1(this.keyActionScriptInputInterface.getTime_0()));
        this.keyActionScriptInputInterface.log_0();
    }
    

    function updateInputType_0() {
        local comboBoxModel = this.inputAutomationTypeJComboBox.getModel_0();
        local selectedItem = comboBoxModel.getSelectedItem_0();
        if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", selectedItem)) {
            this.keyActionScriptInputInterface.setInputRobotInterface_1(::InputRobotFactory.getInstance_0().get_1(selectedItem));
        }
    }
    

    function getSelectedKey_0() {
        local comboBoxModel = this.keyNameJComboBox.getModel_0();
        local selectedItem = comboBoxModel.getSelectedItem_0();
        if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", selectedItem)) {
            return ::KeySingletonFactory.getHashtable_0().get_1(selectedItem);
        }
        return null;
    }
    

    function updateKeys_0() {
        local text = this.textJTextField.getText_0();
        this.keyActionScriptInputInterface.setText_1(text);
    }
    

    function update_0() {
        this.updateInputType_0();
        this.updateKeys_0();
        this.keyActionScriptInputInterface.setTime_1(::jcall(::Integer.valueOf_1(this.timeJTextField.getText_0()), "intValue_0"));
        this.keyActionScriptInputInterface.log_0();
    }
    

    function getKeyActionJDialog_0() {
        return this.keyActionJDialog;
    }
    

    function setKeyActionJDialog_1(keyActionJDialog) {
        this.keyActionJDialog = keyActionJDialog;
    }
    

    function initComponents_0() {
        this.keyActionJDialog = ::JDialog().jinit_JDialog_0();
        this.titleJLabel = ::JLabel().jinit_JLabel_0();
        this.addKeyJLabel = ::JLabel().jinit_JLabel_0();
        this.keyNameJComboBox = ::JComboBox().jinit_JComboBox_0();
        this.timeJTextField = ::JTextField().jinit_JTextField_0();
        this.holdTimeJLabel = ::JLabel().jinit_JLabel_0();
        this.inputAutomationTypeJComboBox = ::JComboBox().jinit_JComboBox_0();
        this.inputTypeJLabel = ::JLabel().jinit_JLabel_0();
        this.delayJTextField = ::JTextField().jinit_JTextField_0();
        this.delayBetweenJLabel = ::JLabel().jinit_JLabel_0();
        this.testJLabel = ::JLabel().jinit_JLabel_0();
        this.textJTextField = ::JTextField().jinit_JTextField_0();
        this.pressJRadioButton = ::JRadioButton().jinit_JRadioButton_0();
        this.releaseJRadioButton = ::JRadioButton().jinit_JRadioButton_0();
        this.normalJRadioButton = ::JRadioButton().jinit_JRadioButton_0();
        this.simultaneousJRadioButton = ::JRadioButton().jinit_JRadioButton_0();
        this.sequenceJRadioButton = ::JRadioButton().jinit_JRadioButton_0();
        this.jPanel1 = ::JPanel().jinit_JPanel_0();
        this.okJButton = ::JButton().jinit_JButton_0();
        this.keyIntegerJComboBox = ::JComboBox().jinit_JComboBox_0();
        this.keyActionJButton = ::JButton().jinit_JButton_0();
        this.jLabel1 = ::JLabel().jinit_JLabel_0();
        this.keyActionJDialog.setMinimumSize_1(::Dimension().jinit_Dimension_2(255, 280));
        this.titleJLabel.setHorizontalAlignment_1(::SwingConstants.staticGet_CENTER());
        this.titleJLabel.setText_1("Keyboard Input Options");
        this.addKeyJLabel.setText_1("Add Key:");
        this.keyNameJComboBox.addActionListener_1(::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1_1(this));
        this.timeJTextField.setText_1(::CommonPhoneStrings.getInstance_0().ZERO);
        this.holdTimeJLabel.setText_1("Hold Time (ms):");
        this.inputTypeJLabel.setText_1("Input Type:");
        this.delayJTextField.setText_1(::CommonPhoneStrings.getInstance_0().ZERO);
        this.delayBetweenJLabel.setText_1("Delay Between Keys (ms):");
        this.testJLabel.setText_1("Text:");
        this.textJTextField.setText_1(::CommonPhoneStrings.getInstance_0().ZERO);
        this.pressJRadioButton.setText_1("Press");
        this.pressJRadioButton.setBorder_1(::BorderFactory.createEmptyBorder_4(0, 0, 0, 0));
        this.pressJRadioButton.setMargin_1(::Insets().jinit_Insets_4(0, 0, 0, 0));
        this.pressJRadioButton.addActionListener_1(::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2_1(this));
        this.releaseJRadioButton.setText_1("Release");
        this.releaseJRadioButton.setBorder_1(::BorderFactory.createEmptyBorder_4(0, 0, 0, 0));
        this.releaseJRadioButton.setMargin_1(::Insets().jinit_Insets_4(0, 0, 0, 0));
        this.releaseJRadioButton.addActionListener_1(::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3_1(this));
        this.normalJRadioButton.setSelected_1(true);
        this.normalJRadioButton.setText_1("Normal");
        this.normalJRadioButton.setBorder_1(::BorderFactory.createEmptyBorder_4(0, 0, 0, 0));
        this.normalJRadioButton.setMargin_1(::Insets().jinit_Insets_4(0, 0, 0, 0));
        this.normalJRadioButton.addActionListener_1(::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4_1(this));
        this.simultaneousJRadioButton.setSelected_1(true);
        this.simultaneousJRadioButton.setText_1("Simultaneous");
        this.simultaneousJRadioButton.setBorder_1(::BorderFactory.createEmptyBorder_4(0, 0, 0, 0));
        this.simultaneousJRadioButton.setMargin_1(::Insets().jinit_Insets_4(0, 0, 0, 0));
        this.simultaneousJRadioButton.addActionListener_1(::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5_1(this));
        this.sequenceJRadioButton.setText_1("Sequence");
        this.sequenceJRadioButton.setBorder_1(::BorderFactory.createEmptyBorder_4(0, 0, 0, 0));
        this.sequenceJRadioButton.setMargin_1(::Insets().jinit_Insets_4(0, 0, 0, 0));
        this.sequenceJRadioButton.addActionListener_1(::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6_1(this));
        this.okJButton.setText_1("OK");
        this.okJButton.setHorizontalTextPosition_1(::SwingConstants.staticGet_CENTER());
        this.okJButton.addActionListener_1(::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7_1(this));
        this.jPanel1.add_1(this.okJButton);
        this.keyIntegerJComboBox.addActionListener_1(::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8_1(this));
        local keyActionJDialogLayout = ::GroupLayout().jinit_GroupLayout_1(this.keyActionJDialog.getContentPane_0());
        this.keyActionJDialog.getContentPane_0().setLayout_1(keyActionJDialogLayout);
        keyActionJDialogLayout.setHorizontalGroup_1(keyActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(keyActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1(keyActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(keyActionJDialogLayout.createSequentialGroup_0().addGroup_1(keyActionJDialogLayout.createParallelGroup_2(::GroupLayout.staticGet_Alignment().LEADING, false).addComponent_4(this.addKeyJLabel, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).addComponent_4(this.inputTypeJLabel, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(keyActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().TRAILING).addComponent_4(this.inputAutomationTypeJComboBox, 0, 148, ::Short.staticGet_MAX_VALUE()).addComponent_5(this.textJTextField, ::GroupLayout.staticGet_Alignment().LEADING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 148, ::Short.staticGet_MAX_VALUE()).addGroup_1(keyActionJDialogLayout.createSequentialGroup_0().addComponent_4(this.keyNameJComboBox, 0, 101, ::Short.staticGet_MAX_VALUE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.keyIntegerJComboBox, ::GroupLayout.staticGet_PREFERRED_SIZE(), 41, ::GroupLayout.staticGet_PREFERRED_SIZE())))).addComponent_4(this.testJLabel, ::GroupLayout.staticGet_PREFERRED_SIZE(), 60, ::GroupLayout.staticGet_PREFERRED_SIZE()).addGroup_1(keyActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.normalJRadioButton).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.pressJRadioButton).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.releaseJRadioButton).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, 48, ::GroupLayout.staticGet_PREFERRED_SIZE())).addGroup_2(::GroupLayout.staticGet_Alignment().TRAILING, keyActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.holdTimeJLabel).addGap_3(22, 22, 22).addComponent_4(this.timeJTextField, ::GroupLayout.staticGet_DEFAULT_SIZE(), 113, ::Short.staticGet_MAX_VALUE())).addGroup_1(keyActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.delayBetweenJLabel).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, 15, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.delayJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 68, ::GroupLayout.staticGet_PREFERRED_SIZE())).addGroup_1(keyActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.simultaneousJRadioButton).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.sequenceJRadioButton))).addContainerGap_0()).addComponent_5(this.titleJLabel, ::GroupLayout.staticGet_Alignment().TRAILING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 229, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.jPanel1, ::GroupLayout.staticGet_DEFAULT_SIZE(), 229, ::Short.staticGet_MAX_VALUE()));
        keyActionJDialogLayout.setVerticalGroup_1(keyActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(keyActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.titleJLabel).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(keyActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.inputTypeJLabel).addComponent_4(this.inputAutomationTypeJComboBox, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(keyActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.addKeyJLabel).addComponent_4(this.keyIntegerJComboBox, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_4(this.keyNameJComboBox, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(keyActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.testJLabel).addComponent_4(this.textJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(keyActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.pressJRadioButton).addComponent_1(this.normalJRadioButton).addComponent_1(this.releaseJRadioButton)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(keyActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.holdTimeJLabel).addComponent_4(this.timeJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(keyActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.delayBetweenJLabel).addComponent_4(this.delayJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(keyActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.simultaneousJRadioButton).addComponent_1(this.sequenceJRadioButton)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.jPanel1, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addContainerGap_0()));
        this.setMinimumSize_1(::Dimension().jinit_Dimension_2(100, 0));
        this.keyActionJButton.setText_1("Edit");
        this.keyActionJButton.addActionListener_1(::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9().jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9_1(this));
        this.jLabel1.setText_1("Key:");
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(this.jLabel1).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, 49, ::Short.staticGet_MAX_VALUE()).addComponent_1(this.keyActionJButton)));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel1).addComponent_1(this.keyActionJButton)));
    }
    

    function prependText_1(integer) {
        if ((integer != null)) {
            local newKey = (("&#" + ::jcall(integer, "toString_0")) + ";");
            this.textJTextField.setText_1((newKey + this.textJTextField.getText_0()));
        }
    }
    

    function keyIntegerJComboBoxActionPerformed_1(evt) {
        this.keyIntegerJComboBox.getSelectedIndex_0();
        this.keyNameJComboBox.setSelectedIndex_1(this.keyIntegerJComboBox.getSelectedIndex_0());
    }
    

    function sequenceJRadioButtonActionPerformed_1(evt) {
        if (this.sequenceJRadioButton.isSelected_0()) {
            this.delayJTextField.setText_1(::CommonPhoneStrings.getInstance_0().ONE);
            this.simultaneousJRadioButton.setSelected_1(false);
        }
    }
    

    function simultaneousJRadioButtonActionPerformed_1(evt) {
        if (this.simultaneousJRadioButton.isSelected_0()) {
            this.delayJTextField.setText_1(::CommonPhoneStrings.getInstance_0().ZERO);
            this.sequenceJRadioButton.setSelected_1(false);
        }
    }
    

    function keyNameJComboBoxActionPerformed_1(evt) {
        local integer = this.getSelectedKey_0();
        this.prependText_1(integer);
        this.keyIntegerJComboBox.setSelectedIndex_1(this.keyNameJComboBox.getSelectedIndex_0());
    }
    

    function okJButtonActionPerformed_1(evt) {
        try {
            this.update_0();
            this.getKeyActionJDialog_0().setVisible_1(false);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "okButtonActionPerformed", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function keyActionJButtonActionPerformed_1(evt) {
        this.getKeyActionJDialog_0().setVisible_1(true);
    }
    

    function normalJRadioButtonActionPerformed_1(evt) {
        if (this.normalJRadioButton.isSelected_0()) {
            this.keyActionScriptInputInterface.setNormal_0();
            this.pressJRadioButton.setSelected_1(false);
            this.releaseJRadioButton.setSelected_1(false);
        }
    }
    

    function releaseJRadioButtonActionPerformed_1(evt) {
        if (this.releaseJRadioButton.isSelected_0()) {
            this.keyActionScriptInputInterface.setRelease_1(true);
            this.keyActionScriptInputInterface.setPress_1(false);
            this.pressJRadioButton.setSelected_1(false);
            this.normalJRadioButton.setSelected_1(false);
        }
    }
    

    function pressJRadioButtonActionPerformed_1(evt) {
        if (this.pressJRadioButton.isSelected_0()) {
            this.keyActionScriptInputInterface.setPress_1(true);
            this.keyActionScriptInputInterface.setRelease_1(false);
            this.releaseJRadioButton.setSelected_1(false);
            this.normalJRadioButton.setSelected_1(false);
        }
    }
}

::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.keyNameJComboBoxActionPerformed_1(evt);
        }
}

::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2 <- class(::JObject) {
    static jclassname = "KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2() {
            ;
    }
        

        function jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_2();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.pressJRadioButtonActionPerformed_1(evt);
        }
}

::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3 <- class(::JObject) {
    static jclassname = "KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3() {
            ;
    }
        

        function jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_3();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.releaseJRadioButtonActionPerformed_1(evt);
        }
}

::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4 <- class(::JObject) {
    static jclassname = "KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4() {
            ;
    }
        

        function jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_4();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.normalJRadioButtonActionPerformed_1(evt);
        }
}

::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5 <- class(::JObject) {
    static jclassname = "KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5() {
            ;
    }
        

        function jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_5();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.simultaneousJRadioButtonActionPerformed_1(evt);
        }
}

::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6 <- class(::JObject) {
    static jclassname = "KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6() {
            ;
    }
        

        function jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_6();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.sequenceJRadioButtonActionPerformed_1(evt);
        }
}

::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7 <- class(::JObject) {
    static jclassname = "KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7() {
            ;
    }
        

        function jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_7();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.okJButtonActionPerformed_1(evt);
        }
}

::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8 <- class(::JObject) {
    static jclassname = "KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8() {
            ;
    }
        

        function jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_8();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.keyIntegerJComboBoxActionPerformed_1(evt);
        }
}

::KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9 <- class(::JObject) {
    static jclassname = "KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9() {
            ;
    }
        

        function jinit_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_KeyboardActionScriptInputJPanel_KeyboardActionScriptInputJPanel_Anon_initComponents_9();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.keyActionJButtonActionPerformed_1(evt);
        }
}


