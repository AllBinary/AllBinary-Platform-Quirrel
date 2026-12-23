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
// package org.allbinary.graphics.j2me.dialog

::RotateJDialog <- class(::JDialog) {
    static jclassname = "RotateJDialog";
    static jpackage = "org.allbinary.graphics.j2me.dialog";
    static jinterfaces = " ";
    logUtil = null;
    hashMap = null;
    angleIncrementJTextField = null;
    jButton1 = null;
    jLabel1 = null;
    jLabel2 = null;
    jPanel1 = null;
    totalRotationJTextField = null;

    function initFields_RotateJDialog() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.hashMap = ::StdUtil.getInstance_0().createHashMap_0();
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_RotateJDialog_2(parent, modal) {
        ::JDialog.jinit_JDialog_2.call(this, parent, modal);
        this.initFields_RotateJDialog();
        this.initComponents_0();
        return this;
    }
    

    function initComponents_0() {
        this.angleIncrementJTextField = ::JTextField().jinit_JTextField_0();
        this.jLabel1 = ::JLabel().jinit_JLabel_0();
        this.totalRotationJTextField = ::JTextField().jinit_JTextField_0();
        this.jLabel2 = ::JLabel().jinit_JLabel_0();
        this.jPanel1 = ::JPanel().jinit_JPanel_0();
        this.jButton1 = ::JButton().jinit_JButton_0();
        this.setDefaultCloseOperation_1(::WindowConstants.staticGet_DISPOSE_ON_CLOSE());
        this.angleIncrementJTextField.setText_1("36");
        this.jLabel1.setText_1("Angle Increment:");
        this.totalRotationJTextField.setText_1("360");
        this.jLabel2.setText_1("Total Angular Rotation:");
        this.jButton1.setText_1("OK");
        this.jButton1.addActionListener_1(::RotateJDialog_RotateJDialog_Anon_initComponents_1().jinit_RotateJDialog_RotateJDialog_Anon_initComponents_1_1(this));
        local jPanel1Layout = ::GroupLayout().jinit_GroupLayout_1(this.jPanel1);
        this.jPanel1.setLayout_1(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(jPanel1Layout.createSequentialGroup_0().addGap_3(62, 62, 62).addComponent_1(this.jButton1).addContainerGap_2(62, ::Short.staticGet_MAX_VALUE())));
        jPanel1Layout.setVerticalGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_1(this.jButton1));
        local layout = ::GroupLayout().jinit_GroupLayout_1(this.getContentPane_0());
        this.getContentPane_0().setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().TRAILING).addComponent_1(this.jLabel1).addComponent_1(this.jLabel2)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().UNRELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_5(this.totalRotationJTextField, ::GroupLayout.staticGet_Alignment().TRAILING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 31, ::Short.staticGet_MAX_VALUE()).addComponent_5(this.angleIncrementJTextField, ::GroupLayout.staticGet_Alignment().TRAILING, ::GroupLayout.staticGet_PREFERRED_SIZE(), 31, ::GroupLayout.staticGet_PREFERRED_SIZE())).addContainerGap_0()).addComponent_5(this.jPanel1, ::GroupLayout.staticGet_Alignment().TRAILING, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_4(this.angleIncrementJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.jLabel1)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_4(this.totalRotationJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.jLabel2)).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, 16, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.jPanel1, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addContainerGap_0()));
        this.pack_0();
    }
    

    function jButton1ActionPerformed_1(evt) {
        try {
            this.hashMap.put_2(::Integer.valueOf_1(0), ::Integer.valueOf_1(this.angleIncrementJTextField.getText_0()));
            this.hashMap.put_2(::Integer.valueOf_1(1), ::Integer.valueOf_1(this.totalRotationJTextField.getText_0()));
            (this.getParent_0()).onHashMap_1(this.hashMap);
            this.setVisible_1(false);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.putF_3(commonStrings.EXCEPTION, this, "jButton1ActionPerformed");
            } else {
                throw jcaught0;
            }
        }
    }
    

    function main_1(args) {
        ::EventQueue.invokeLater_1(::RotateJDialog_RotateJDialog_Anon_main_1().jinit_RotateJDialog_RotateJDialog_Anon_main_1_0());
    }
}

::RotateJDialog_RotateJDialog_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "RotateJDialog_RotateJDialog_Anon_initComponents_1";
    static jpackage = "org.allbinary.graphics.j2me.dialog";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_RotateJDialog_RotateJDialog_Anon_initComponents_1() {
            ;
    }
        

        function jinit_RotateJDialog_RotateJDialog_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_RotateJDialog_RotateJDialog_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.jButton1ActionPerformed_1(evt);
        }
}

::RotateJDialog_RotateJDialog_Anon_main_1 <- class(::ARunnable) {
    static jclassname = "RotateJDialog_RotateJDialog_Anon_main_1";
    static jpackage = "org.allbinary.graphics.j2me.dialog";
    static jinterfaces = " ";

    function initFields_RotateJDialog_RotateJDialog_Anon_main_1() {
    }
        

        function jinit_RotateJDialog_RotateJDialog_Anon_main_1_0() {
            ::ARunnable.jinit_ARunnable_0.call(this);
            this.initFields_RotateJDialog_RotateJDialog_Anon_main_1();
            return this;
        }
        

        function run_0() {
            local dialog = ::RotateJDialog().jinit_RotateJDialog_2(::JFrame().jinit_JFrame_0(), true);
            dialog.addWindowListener_1(::RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1().jinit_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1_0());
            dialog.setVisible_1(true);
        }
}

::RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1 <- class(::WindowAdapter) {
    static jclassname = "RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1";
    static jpackage = "org.allbinary.graphics.j2me.dialog";
    static jinterfaces = " ";

    function initFields_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1() {
    }
            

            function jinit_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1_0() {
                ::WindowAdapter.jinit_WindowAdapter_0.call(this);
                this.initFields_RotateJDialog_RotateJDialog_Anon_main_1_RotateJDialog_Anon_main_1_Anon_run_1();
                return this;
            }
            

            function windowClosing_1(e) {
                ::System.exit_1(0);
            }
}


