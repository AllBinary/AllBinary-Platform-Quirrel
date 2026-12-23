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

::FileJDialog <- class(::JDialog) {
    static jclassname = "FileJDialog";
    static jpackage = "org.allbinary.gui.dialog";
    static jinterfaces = " ";
    logUtil = null;
    finishedListenerInterface = null;
    jFileChooser1 = null;

    function initFields_FileJDialog() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
    }
    

    function jinit_FileJDialog_0() {
        ::JDialog.jinit_JDialog_0.call(this);
        this.initFields_FileJDialog();
        this.initComponents_0();
        this.getJFileChooser1_0().setMultiSelectionEnabled_1(true);
        return this;
    }
    

    function jinit_FileJDialog_2(parent, modal) {
        ::JDialog.jinit_JDialog_2.call(this, parent, modal);
        this.initFields_FileJDialog();
        this.initComponents_0();
        this.getJFileChooser1_0().setMultiSelectionEnabled_1(true);
        return this;
    }
    

    function addFinishedListener_1(finishedListenerInterface) {
        this.finishedListenerInterface = finishedListenerInterface;
    }
    

    function initComponents_0() {
        this.jFileChooser1 = ::JFileChooser().jinit_JFileChooser_0();
        this.setDefaultCloseOperation_1(::WindowConstants.staticGet_DISPOSE_ON_CLOSE());
        this.jFileChooser1.addActionListener_1(::FileJDialog_FileJDialog_Anon_initComponents_1().jinit_FileJDialog_FileJDialog_Anon_initComponents_1_1(this));
        local layout = ::GroupLayout().jinit_GroupLayout_1(this.getContentPane_0());
        this.getContentPane_0().setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_LEADING()).add_2(::GroupLayout.staticGet_TRAILING(), layout.createSequentialGroup_0().addContainerGap_2(::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).add_4(this.jFileChooser1, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addContainerGap_0()));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_LEADING()).add_1(layout.createSequentialGroup_0().addContainerGap_0().add_4(this.jFileChooser1, ::GroupLayout.staticGet_PREFERRED_SIZE(), 357, ::GroupLayout.staticGet_PREFERRED_SIZE()).addContainerGap_2(::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE())));
        this.pack_0();
    }
    

    function jFileChooser1ActionPerformed_1(evt) {
        this.logUtil.putF_3(("Starting Action Command: " + ::jstr(evt.getActionCommand_0())), this, "ActionPerformed");
        local files = this.getJFileChooser1_0().getSelectedFiles_0();
        if ((evt.getActionCommand_0() == this.getJFileChooser1_0().CANCEL_SELECTION)) {
            this.setVisible_1(false);
        }
        if ((evt.getActionCommand_0() == this.getJFileChooser1_0().APPROVE_SELECTION)) {
            if (((files != null) && (files.len() > 0))) {
                this.finishedListenerInterface.onFiles_1(files);
            }
        }
    }
    

    function main_1(args) {
        ::EventQueue.invokeLater_1(::FileJDialog_FileJDialog_Anon_main_1().jinit_FileJDialog_FileJDialog_Anon_main_1_0());
    }
    

    function getJFileChooser1_0() {
        return this.jFileChooser1;
    }
    

    function setJFileChooser1_1(jFileChooser1) {
        this.jFileChooser1 = jFileChooser1;
    }
}

::FileJDialog_FileJDialog_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "FileJDialog_FileJDialog_Anon_initComponents_1";
    static jpackage = "org.allbinary.gui.dialog";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_FileJDialog_FileJDialog_Anon_initComponents_1() {
            ;
    }
        

        function jinit_FileJDialog_FileJDialog_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_FileJDialog_FileJDialog_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.jFileChooser1ActionPerformed_1(evt);
        }
}

::FileJDialog_FileJDialog_Anon_main_1 <- class(::ARunnable) {
    static jclassname = "FileJDialog_FileJDialog_Anon_main_1";
    static jpackage = "org.allbinary.gui.dialog";
    static jinterfaces = " ";

    function initFields_FileJDialog_FileJDialog_Anon_main_1() {
    }
        

        function jinit_FileJDialog_FileJDialog_Anon_main_1_0() {
            ::ARunnable.jinit_ARunnable_0.call(this);
            this.initFields_FileJDialog_FileJDialog_Anon_main_1();
            return this;
        }
        

        function run_0() {
            ::FileJDialog().jinit_FileJDialog_2(::JFrame().jinit_JFrame_0(), true).setVisible_1(true);
        }
}


