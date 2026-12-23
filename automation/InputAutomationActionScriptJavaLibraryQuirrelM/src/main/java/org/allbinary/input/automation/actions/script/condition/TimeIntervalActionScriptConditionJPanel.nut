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

::TimeIntervalActionScriptConditionJPanel <- class(::JPanel) {
    static jclassname = "TimeIntervalActionScriptConditionJPanel";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    timeIntervalActionScriptConditionInterface = null;
    jLabel1 = null;
    jLabel2 = null;
    okJButton = null;
    timeIntervalActionJButton = null;
    timeIntervalActionJDialog = null;
    timeIntervalJTextField = null;
    titleJLabel = null;

    function initFields_TimeIntervalActionScriptConditionJPanel() {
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
    

    function jinit_TimeIntervalActionScriptConditionJPanel_1(timeIntervalActionScriptConditionInterface) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_TimeIntervalActionScriptConditionJPanel();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents_0();
        this.timeIntervalActionScriptConditionInterface = timeIntervalActionScriptConditionInterface;
        this.set_0();
        return this;
    }
    

    function set_0() {
        this.getTimeIntervalJTextField_0().setText_1(::Integer.toString_1(this.timeIntervalActionScriptConditionInterface.getTimeDelayHelper_0().delay));
        this.timeIntervalActionScriptConditionInterface.log_0();
    }
    

    function update_0() {
        { let jso1 = this.timeIntervalActionScriptConditionInterface.getTimeDelayHelper_0(); jso1.delay = ::Integer.valueOf_1(this.getTimeIntervalJTextField_0().getText_0()) };
        this.timeIntervalActionScriptConditionInterface.log_0();
    }
    

    function getTimeIntervalJTextField_0() {
        return this.timeIntervalJTextField;
    }
    

    function setTimeIntervalJTextField_1(timeIntervalJTextField) {
        this.timeIntervalJTextField = timeIntervalJTextField;
    }
    

    function getTimeIntervalActionJDialog_0() {
        return this.timeIntervalActionJDialog;
    }
    

    function setTimeIntervalActionJDialog_1(timeIntervalActionJDialog) {
        this.timeIntervalActionJDialog = timeIntervalActionJDialog;
    }
    

    function initComponents_0() {
        this.timeIntervalActionJDialog = ::JDialog().jinit_JDialog_0();
        this.titleJLabel = ::JLabel().jinit_JLabel_0();
        this.okJButton = ::JButton().jinit_JButton_0();
        this.jLabel2 = ::JLabel().jinit_JLabel_0();
        this.timeIntervalJTextField = ::JTextField().jinit_JTextField_0();
        this.timeIntervalActionJButton = ::JButton().jinit_JButton_0();
        this.jLabel1 = ::JLabel().jinit_JLabel_0();
        this.timeIntervalActionJDialog.setMinimumSize_1(::Dimension().jinit_Dimension_2(250, 150));
        this.titleJLabel.setText_1("Time Interval Condition Options");
        this.okJButton.setText_1("OK");
        this.okJButton.addActionListener_1(::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1().jinit_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1_1(this));
        this.jLabel2.setText_1("Time (ms):");
        local timeIntervalActionJDialogLayout = ::GroupLayout().jinit_GroupLayout_1(this.timeIntervalActionJDialog.getContentPane_0());
        this.timeIntervalActionJDialog.getContentPane_0().setLayout_1(timeIntervalActionJDialogLayout);
        timeIntervalActionJDialogLayout.setHorizontalGroup_1(timeIntervalActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(timeIntervalActionJDialogLayout.createSequentialGroup_0().addGroup_1(timeIntervalActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().TRAILING).addGroup_2(::GroupLayout.staticGet_Alignment().LEADING, timeIntervalActionJDialogLayout.createSequentialGroup_0().addGap_3(82, 82, 82).addComponent_1(this.okJButton)).addGroup_2(::GroupLayout.staticGet_Alignment().LEADING, timeIntervalActionJDialogLayout.createSequentialGroup_0().addGap_3(32, 32, 32).addGroup_1(timeIntervalActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(timeIntervalActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.jLabel2).addGap_3(16, 16, 16).addComponent_4(this.timeIntervalJTextField, ::GroupLayout.staticGet_DEFAULT_SIZE(), 85, ::Short.staticGet_MAX_VALUE())).addComponent_1(this.titleJLabel)))).addContainerGap_2(36, ::Short.staticGet_MAX_VALUE())));
        timeIntervalActionJDialogLayout.setVerticalGroup_1(timeIntervalActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(timeIntervalActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.titleJLabel).addGap_3(20, 20, 20).addGroup_1(timeIntervalActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel2).addComponent_4(this.timeIntervalJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addGap_3(15, 15, 15).addComponent_1(this.okJButton).addContainerGap_0()));
        this.setMinimumSize_1(::Dimension().jinit_Dimension_2(100, 0));
        this.timeIntervalActionJButton.setText_1("Edit");
        this.timeIntervalActionJButton.addActionListener_1(::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2().jinit_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2_1(this));
        this.jLabel1.setText_1("Time Interval:");
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(this.jLabel1).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).addComponent_1(this.timeIntervalActionJButton)));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel1).addComponent_1(this.timeIntervalActionJButton)));
    }
    

    function okJButtonActionPerformed_1(evt) {
        this.update_0();
        this.getTimeIntervalActionJDialog_0().setVisible_1(false);
    }
    

    function timeIntervalActionJButtonActionPerformed_1(evt) {
        this.getTimeIntervalActionJDialog_0().setVisible_1(true);
    }
}

::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.okJButtonActionPerformed_1(evt);
        }
}

::TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2 <- class(::JObject) {
    static jclassname = "TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2() {
            ;
    }
        

        function jinit_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_TimeIntervalActionScriptConditionJPanel_TimeIntervalActionScriptConditionJPanel_Anon_initComponents_2();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.timeIntervalActionJButtonActionPerformed_1(evt);
        }
}


