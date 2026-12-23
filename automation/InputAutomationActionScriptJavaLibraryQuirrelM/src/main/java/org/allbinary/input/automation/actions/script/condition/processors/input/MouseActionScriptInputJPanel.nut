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

::MouseActionScriptInputJPanel <- class(::JPanel) {
    static jclassname = "MouseActionScriptInputJPanel";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    mouseActionScriptInputInterface = null;
    button1JCheckBox = null;
    button2JCheckBox = null;
    inputAutomationTypeJComboBox = null;
    inputTypeJLabel = null;
    jLabel1 = null;
    jLabel2 = null;
    jLabel3 = null;
    jLabel4 = null;
    jLabel5 = null;
    jLabel6 = null;
    mouseActionJButton = null;
    mouseActionJDialog = null;
    mouseDelayJTextField = null;
    mouseXJTextField = null;
    mouseYJTextField = null;
    okJButton = null;
    titleJLabel = null;

    function initFields_MouseActionScriptInputJPanel() {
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
    }
    

    function jinit_MouseActionScriptInputJPanel_1(mouseActionScriptInputInterface) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_MouseActionScriptInputJPanel();
        this.logUtil.putF_3((::CommonLabels.getInstance_0().START + ::jstr(mouseActionScriptInputInterface)), this, this.commonStrings.CONSTRUCTOR);
        this.initComponents_0();
        this.mouseActionScriptInputInterface = mouseActionScriptInputInterface;
        local defaultComboBoxModel = ::DefaultComboBoxModel().jinit_DefaultComboBoxModel_0();
        defaultComboBoxModel.addElement_1(::TempInputRobotNames.staticGet_LOW_NAME());
        defaultComboBoxModel.addElement_1(::TempInputRobotNames.staticGet_SYS_NAME());
        defaultComboBoxModel.addElement_1(::InputRobot.staticGet_NAME());
        this.inputAutomationTypeJComboBox.setModel_1(defaultComboBoxModel);
        this.set_0();
        return this;
    }
    

    function set_0() {
        local inputTypeComboBoxModel = this.inputAutomationTypeJComboBox.getModel_0();
        inputTypeComboBoxModel.setSelectedItem_1(::jcall(this.mouseActionScriptInputInterface.getInputRobotInterface_0(), "getName_0"));
        if ((((this.mouseActionScriptInputInterface.getButtonClicks_0() & ::InputEvent.staticGet_BUTTON1_MASK())) != 0)) {
            this.button1JCheckBox.setSelected_1(true);
        } else {
            this.button1JCheckBox.setSelected_1(false);
        }
        if ((((this.mouseActionScriptInputInterface.getButtonClicks_0() & ::InputEvent.staticGet_BUTTON2_MASK())) != 0)) {
            this.button2JCheckBox.setSelected_1(true);
        } else {
            this.button2JCheckBox.setSelected_1(false);
        }
        this.mouseDelayJTextField.setText_1(::Integer.toString_1(this.mouseActionScriptInputInterface.getTime_0()));
        this.mouseXJTextField.setText_1(::Integer.toString_1(this.mouseActionScriptInputInterface.getPoint_0().x));
        this.mouseYJTextField.setText_1(::Integer.toString_1(this.mouseActionScriptInputInterface.getPoint_0().y));
        this.mouseActionScriptInputInterface.log_0();
    }
    

    function updateInputType_0() {
        local comboBoxModel = this.inputAutomationTypeJComboBox.getModel_0();
        local selectedItem = comboBoxModel.getSelectedItem_0();
        if (!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", selectedItem)) {
            this.mouseActionScriptInputInterface.setInputRobotInterface_1(::InputRobotFactory.getInstance_0().get_1(selectedItem));
        }
    }
    

    function update_0() {
        this.updateInputType_0();
        this.mouseActionScriptInputInterface.setTime_1(::Integer.valueOf_1(this.mouseDelayJTextField.getText_0()));
        this.logUtil.putF_3(("Button State: " + ::jstr(this.mouseActionScriptInputInterface.getButtonClicks_0())), this, "update");
        if (this.button1JCheckBox.isSelected_0()) {
            if ((((this.mouseActionScriptInputInterface.getButtonClicks_0() & ::InputEvent.staticGet_BUTTON1_MASK())) == 0)) {
                this.mouseActionScriptInputInterface.setButtonClicks_1((this.mouseActionScriptInputInterface.getButtonClicks_0() | ::InputEvent.staticGet_BUTTON1_MASK()));
                this.logUtil.putF_3(("Button 1 Selected: " + ::jstr(this.mouseActionScriptInputInterface.getButtonClicks_0())), this, "update");
            }
        } else {
            if ((((this.mouseActionScriptInputInterface.getButtonClicks_0() & ::InputEvent.staticGet_BUTTON1_MASK())) != 0)) {
                this.mouseActionScriptInputInterface.setButtonClicks_1((this.mouseActionScriptInputInterface.getButtonClicks_0() ^ ::InputEvent.staticGet_BUTTON1_MASK()));
                this.logUtil.putF_3(("Button 1 Deselected: " + ::jstr(this.mouseActionScriptInputInterface.getButtonClicks_0())), this, "update");
            }
        }
        if (this.button2JCheckBox.isSelected_0()) {
            if ((((this.mouseActionScriptInputInterface.getButtonClicks_0() & ::InputEvent.staticGet_BUTTON2_MASK())) == 0)) {
                this.mouseActionScriptInputInterface.setButtonClicks_1((this.mouseActionScriptInputInterface.getButtonClicks_0() | ::InputEvent.staticGet_BUTTON2_MASK()));
                this.logUtil.putF_3(("Button 2 Selected: " + ::jstr(this.mouseActionScriptInputInterface.getButtonClicks_0())), this, "update");
            }
        } else {
            if ((((this.mouseActionScriptInputInterface.getButtonClicks_0() & ::InputEvent.staticGet_BUTTON2_MASK())) != 0)) {
                this.mouseActionScriptInputInterface.setButtonClicks_1((this.mouseActionScriptInputInterface.getButtonClicks_0() ^ ::InputEvent.staticGet_BUTTON2_MASK()));
                this.logUtil.putF_3(("Button 2 Deselected: " + ::jstr(this.mouseActionScriptInputInterface.getButtonClicks_0())), this, "update");
            }
        }
        local mouseXString = this.mouseXJTextField.getText_0();
        if ((!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", mouseXString) && ::StringValidationUtil.getInstance_0().isNumber_1(mouseXString))) {
            { let jso1 = this.mouseActionScriptInputInterface.getPoint_0(); jso1.x = ::Integer.parseInt_1(mouseXString) };
        }
        local mouseYString = this.mouseYJTextField.getText_0();
        if ((!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", mouseYString) && ::StringValidationUtil.getInstance_0().isNumber_1(mouseYString))) {
            { let jso1 = this.mouseActionScriptInputInterface.getPoint_0(); jso1.y = ::Integer.parseInt_1(mouseYString) };
        }
        this.mouseActionScriptInputInterface.log_0();
    }
    

    function getMouseActionJDialog_0() {
        return this.mouseActionJDialog;
    }
    

    function setMouseActionJDialog_1(mouseActionJDialog) {
        this.mouseActionJDialog = mouseActionJDialog;
    }
    

    function initComponents_0() {
        this.mouseActionJDialog = ::JDialog().jinit_JDialog_0();
        this.titleJLabel = ::JLabel().jinit_JLabel_0();
        this.okJButton = ::JButton().jinit_JButton_0();
        this.jLabel2 = ::JLabel().jinit_JLabel_0();
        this.jLabel3 = ::JLabel().jinit_JLabel_0();
        this.button1JCheckBox = ::JCheckBox().jinit_JCheckBox_0();
        this.button2JCheckBox = ::JCheckBox().jinit_JCheckBox_0();
        this.jLabel4 = ::JLabel().jinit_JLabel_0();
        this.mouseXJTextField = ::JTextField().jinit_JTextField_0();
        this.jLabel5 = ::JLabel().jinit_JLabel_0();
        this.mouseYJTextField = ::JTextField().jinit_JTextField_0();
        this.inputTypeJLabel = ::JLabel().jinit_JLabel_0();
        this.inputAutomationTypeJComboBox = ::JComboBox().jinit_JComboBox_0();
        this.jLabel6 = ::JLabel().jinit_JLabel_0();
        this.mouseDelayJTextField = ::JTextField().jinit_JTextField_0();
        this.mouseActionJButton = ::JButton().jinit_JButton_0();
        this.jLabel1 = ::JLabel().jinit_JLabel_0();
        this.mouseActionJDialog.setMinimumSize_1(::Dimension().jinit_Dimension_2(275, 185));
        this.titleJLabel.setText_1("Mouse Input Options");
        this.okJButton.setText_1("OK");
        this.okJButton.addActionListener_1(::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1().jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1_1(this));
        this.jLabel2.setText_1("Buttons:");
        this.jLabel3.setText_1("Move To:");
        this.button1JCheckBox.setText_1(::CommonPhoneStrings.getInstance_0().ONE);
        this.button1JCheckBox.setBorder_1(::BorderFactory.createEmptyBorder_4(0, 0, 0, 0));
        this.button1JCheckBox.setMargin_1(::Insets().jinit_Insets_4(0, 0, 0, 0));
        this.button2JCheckBox.setText_1(::CommonPhoneStrings.getInstance_0().TWO);
        this.button2JCheckBox.setBorder_1(::BorderFactory.createEmptyBorder_4(0, 0, 0, 0));
        this.button2JCheckBox.setMargin_1(::Insets().jinit_Insets_4(0, 0, 0, 0));
        this.button2JCheckBox.addActionListener_1(::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2().jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2_1(this));
        this.jLabel4.setText_1("x:");
        this.mouseXJTextField.setText_1(::CommonPhoneStrings.getInstance_0().ZERO);
        this.jLabel5.setText_1("y:");
        this.mouseYJTextField.setText_1(::CommonPhoneStrings.getInstance_0().ZERO);
        this.inputTypeJLabel.setText_1("Input Type:");
        this.jLabel6.setText_1("Delay:");
        this.mouseDelayJTextField.setText_1("100");
        local mouseActionJDialogLayout = ::GroupLayout().jinit_GroupLayout_1(this.mouseActionJDialog.getContentPane_0());
        this.mouseActionJDialog.getContentPane_0().setLayout_1(mouseActionJDialogLayout);
        mouseActionJDialogLayout.setHorizontalGroup_1(mouseActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(mouseActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_1(this.inputTypeJLabel).addGroup_2(::GroupLayout.staticGet_Alignment().TRAILING, mouseActionJDialogLayout.createSequentialGroup_0().addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_2(::GroupLayout.staticGet_Alignment().TRAILING, mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.jLabel2).addGap_3(25, 25, 25)).addGroup_1(mouseActionJDialogLayout.createSequentialGroup_0().addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_1(this.jLabel3).addComponent_1(this.jLabel6)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED))).addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_5(this.mouseDelayJTextField, ::GroupLayout.staticGet_Alignment().TRAILING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 154, ::Short.staticGet_MAX_VALUE()).addGroup_1(mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.titleJLabel).addGap_3(45, 45, 45)).addGroup_2(::GroupLayout.staticGet_Alignment().TRAILING, mouseActionJDialogLayout.createSequentialGroup_0().addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.inputAutomationTypeJComboBox, 0, 154, ::Short.staticGet_MAX_VALUE())).addGroup_1(mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.button1JCheckBox).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.button2JCheckBox)).addGroup_1(mouseActionJDialogLayout.createSequentialGroup_0().addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().TRAILING).addGroup_1(mouseActionJDialogLayout.createSequentialGroup_0().addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.okJButton)).addGroup_1(mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.jLabel4).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, 5, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.mouseXJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 59, ::GroupLayout.staticGet_PREFERRED_SIZE()))).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jLabel5).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.mouseYJTextField, ::GroupLayout.staticGet_DEFAULT_SIZE(), 62, ::Short.staticGet_MAX_VALUE()))))).addContainerGap_0()));
        mouseActionJDialogLayout.setVerticalGroup_1(mouseActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.titleJLabel).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.inputTypeJLabel).addComponent_4(this.inputAutomationTypeJComboBox, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_4(this.jLabel2, ::GroupLayout.staticGet_PREFERRED_SIZE(), 15, ::GroupLayout.staticGet_PREFERRED_SIZE()).addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.button1JCheckBox).addComponent_1(this.button2JCheckBox))).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel6).addComponent_4(this.mouseDelayJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel3).addComponent_1(this.jLabel4).addComponent_1(this.jLabel5).addComponent_4(this.mouseYJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_4(this.mouseXJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).addComponent_1(this.okJButton).addContainerGap_0()));
        this.setMinimumSize_1(::Dimension().jinit_Dimension_2(100, 0));
        this.mouseActionJButton.setText_1("Edit");
        this.mouseActionJButton.addActionListener_1(::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3().jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3_1(this));
        this.jLabel1.setText_1("Mouse:");
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(this.jLabel1).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, 36, ::Short.staticGet_MAX_VALUE()).addComponent_1(this.mouseActionJButton)));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel1).addComponent_1(this.mouseActionJButton)));
    }
    

    function button2JCheckBoxActionPerformed_1(evt) {
    }
    

    function okJButtonActionPerformed_1(evt) {
        try {
            this.update_0();
            this.getMouseActionJDialog_0().setVisible_1(false);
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
    

    function mouseActionJButtonActionPerformed_1(evt) {
        this.getMouseActionJDialog_0().setVisible_1(true);
    }
}

::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.okJButtonActionPerformed_1(evt);
        }
}

::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2 <- class(::JObject) {
    static jclassname = "MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2() {
            ;
    }
        

        function jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_2();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.button2JCheckBoxActionPerformed_1(evt);
        }
}

::MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3 <- class(::JObject) {
    static jclassname = "MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3() {
            ;
    }
        

        function jinit_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MouseActionScriptInputJPanel_MouseActionScriptInputJPanel_Anon_initComponents_3();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.mouseActionJButtonActionPerformed_1(evt);
        }
}


