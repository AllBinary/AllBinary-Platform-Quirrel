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

::InputAutomationTypeJPanel <- class(::JPanel) {
    static jclassname = "InputAutomationTypeJPanel";
    static jpackage = "org.allbinary.input.automation.actions.script.condition.processors.input";
    static jinterfaces = " ";
    inputAutomationTypeJComboBox = null;
    jLabel1 = null;

    function initFields_InputAutomationTypeJPanel() {
        this.inputAutomationTypeJComboBox = null;
        this.jLabel1 = null;
    }
    

    function jinit_InputAutomationTypeJPanel_0() {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_InputAutomationTypeJPanel();
        this.initComponents_0();
        return this;
    }
    

    function getInputAutomationTypeJComboBox_0() {
        return this.inputAutomationTypeJComboBox;
    }
    

    function setInputAutomationTypeJComboBox_1(inputAutomationTypeJComboBox) {
        this.inputAutomationTypeJComboBox = inputAutomationTypeJComboBox;
    }
    

    function initComponents_0() {
        this.inputAutomationTypeJComboBox = ::JComboBox().jinit_JComboBox_0();
        this.jLabel1 = ::JLabel().jinit_JLabel_0();
        this.inputAutomationTypeJComboBox.setModel_1(::DefaultComboBoxModel().jinit_DefaultComboBoxModel_1(["DirectX", "DirectX 8", "Low Level", "Java Robot"]));
        this.jLabel1.setText_1("Input Type:");
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(this.jLabel1).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.inputAutomationTypeJComboBox, 0, 98, ::Short.staticGet_MAX_VALUE())));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel1).addComponent_4(this.inputAutomationTypeJComboBox, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())));
    }
}


