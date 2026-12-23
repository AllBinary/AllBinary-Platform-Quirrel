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
// package org.allbinary.gui.dialog

::BasicTextJDialog <- class(::JDialog) {
    static jclassname = "BasicTextJDialog";
    static jpackage = "org.allbinary.gui.dialog";
    static jinterfaces = " ";
    closeListenerInterface = null;
    jButton1 = null;
    textJLabel = null;

    function initFields_BasicTextJDialog() {
        ;
        ;
        ;
    }
    

    function jinit_BasicTextJDialog_3(parent, modal, text) {
        ::JDialog.jinit_JDialog_2.call(this, parent, modal);
        this.initFields_BasicTextJDialog();
        this.initComponents_0();
        this.setText_1(text);
        return this;
    }
    

    function setText_1(text) {
        this.textJLabel.setText_1(text);
    }
    

    function addCloseListener_1(closeListenerInterface) {
        this.closeListenerInterface = closeListenerInterface;
    }
    

    function jinit_BasicTextJDialog_1(text) {
        ::JDialog.jinit_JDialog_0.call(this);
        this.initFields_BasicTextJDialog();
        this.initComponents_0();
        this.textJLabel.setText_1(text);
        return this;
    }
    

    function initComponents_0() {
        this.jButton1 = ::JButton().jinit_JButton_0();
        this.textJLabel = ::JLabel().jinit_JLabel_0();
        this.setDefaultCloseOperation_1(::WindowConstants.staticGet_DISPOSE_ON_CLOSE());
        this.jButton1.setText_1("OK");
        this.jButton1.addActionListener_1(::BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1().jinit_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1_1(this));
        this.textJLabel.setText_1("No Text Set");
        local layout = ::GroupLayout().jinit_GroupLayout_1(this.getContentPane_0());
        this.getContentPane_0().setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addGap_3(80, 80, 80).addComponent_1(this.jButton1)).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addComponent_4(this.textJLabel, ::GroupLayout.staticGet_DEFAULT_SIZE(), 184, ::Short.staticGet_MAX_VALUE()))).addContainerGap_0()));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addGap_3(20, 20, 20).addComponent_4(this.textJLabel, ::GroupLayout.staticGet_PREFERRED_SIZE(), 20, ::GroupLayout.staticGet_PREFERRED_SIZE()).addGap_3(30, 30, 30).addComponent_1(this.jButton1)));
        this.pack_0();
    }
    

    function jButton1ActionPerformed_1(evt) {
        this.setVisible_1(false);
        if ((this.closeListenerInterface != null)) {
            this.closeListenerInterface.onClose_0();
        }
    }
    

    function main_1(args) {
        ::EventQueue.invokeLater_1(::BasicTextJDialog_BasicTextJDialog_Anon_main_1().jinit_BasicTextJDialog_BasicTextJDialog_Anon_main_1_0());
    }
}

::BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1";
    static jpackage = "org.allbinary.gui.dialog";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1() {
            ;
    }
        

        function jinit_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_BasicTextJDialog_BasicTextJDialog_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.jButton1ActionPerformed_1(evt);
        }
}

::BasicTextJDialog_BasicTextJDialog_Anon_main_1 <- class(::ARunnable) {
    static jclassname = "BasicTextJDialog_BasicTextJDialog_Anon_main_1";
    static jpackage = "org.allbinary.gui.dialog";
    static jinterfaces = " ";

    function initFields_BasicTextJDialog_BasicTextJDialog_Anon_main_1() {
    }
        

        function jinit_BasicTextJDialog_BasicTextJDialog_Anon_main_1_0() {
            ::ARunnable.jinit_ARunnable_0.call(this);
            this.initFields_BasicTextJDialog_BasicTextJDialog_Anon_main_1();
            return this;
        }
        

        function run_0() {
            ::BasicTextJDialog().jinit_BasicTextJDialog_3(::JFrame().jinit_JFrame_0(), true, "Test").setVisible_1(true);
        }
}


