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

::NewWorkAreaJDialog <- class(::JDialog) {
    static jclassname = "NewWorkAreaJDialog";
    static jpackage = "org.allbinary.graphics.j2me.dialog";
    static jinterfaces = " ";
    parent = null;
    dimension = null;
    xSizeJTextField = null;
    ySizeJTextField = null;
    nameJTextField = null;

    function initFields_NewWorkAreaJDialog() {
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_NewWorkAreaJDialog_4(parent, modal, dimension, newName) {
        ::JDialog.jinit_JDialog_2.call(this, parent, modal);
        this.initFields_NewWorkAreaJDialog();
        try {
            this.initComponents_0();
            this.parent = parent;
            this.xSizeJTextField = ::JTextField().jinit_JTextField_1("12");
            this.ySizeJTextField = ::JTextField().jinit_JTextField_1("12");
            this.nameJTextField = ::JTextField().jinit_JTextField_1(newName);
            this.dimension = dimension;
            local submitButton = ::JButton().jinit_JButton_1("Ok");
            submitButton.addActionListener_1(::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1().jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1_1(this));
            this.setSize_2(150, 100);
            this.getContentPane_0().setLayout_1(::GridLayout().jinit_GridLayout_2(5, 2));
            this.getContentPane_0().add_1(::JLabel().jinit_JLabel_1("Please enter"));
            this.getContentPane_0().add_1(::JLabel().jinit_JLabel_1(" the size."));
            this.getContentPane_0().add_1(::JLabel().jinit_JLabel_1("Name:"));
            this.getContentPane_0().add_1(this.nameJTextField);
            this.getContentPane_0().add_1(::JLabel().jinit_JLabel_1("X: "));
            this.getContentPane_0().add_1(this.xSizeJTextField);
            this.getContentPane_0().add_1(::JLabel().jinit_JLabel_1("Y: "));
            this.getContentPane_0().add_1(this.ySizeJTextField);
            this.getContentPane_0().add_1(submitButton);
            this.show_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw e;
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function disposeNewDialog_0() {
        try {
            local canvasWidth = this.xSizeJTextField.getText_0();
            local canvasHeight = this.ySizeJTextField.getText_0();
            local newName = this.nameJTextField.getText_0();
            if ((newName == null)) {
                throw ::GraphicsException().jinit_GraphicsException_3("No Name", this, "disposeNewDialog");
            }
            local workAreaJPanel = ::WorkAreaJPanel().jinit_WorkAreaJPanel_4(newName, this.dimension, ::jcall(canvasWidth, "intValue_0"), ::jcall(canvasHeight, "intValue_0"));
            workAreaJPanel.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 1));
            this.parent.add_1(workAreaJPanel);
            this.dispose_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
    

    function initComponents_0() {
        this.addWindowListener_1(::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1().jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1_1(this));
        this.pack_0();
    }
    

    function closeDialog_1(evt) {
        this.setVisible_1(false);
        this.dispose_0();
    }
    

    function main_1(args) {
        try {
            ::NewWorkAreaJDialog().jinit_NewWorkAreaJDialog_4(::MyFrame().jinit_MyFrame_0(), true, ::Dimension().jinit_Dimension_2(100, 100), "testing").show_0();
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            } else {
                throw jcaught2;
            }
        }
    }
}

::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 <- class(::JObject) {
    static jclassname = "NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1";
    static jpackage = "org.allbinary.graphics.j2me.dialog";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1() {
            ;
    }
        

        function jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            try {
                this.jouter.disposeNewDialog_0();
            } catch (jcaught3v) {
                local jcaught3 = ::jcatch(jcaught3v);
                if (::jinstanceof(jcaught3, "Exception")) {
                    local e = jcaught3;
                } else {
                    throw jcaught3;
                }
            }
        }
}

::NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1 <- class(::WindowAdapter) {
    static jclassname = "NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1";
    static jpackage = "org.allbinary.graphics.j2me.dialog";
    static jinterfaces = " ";
    jouter = null;

    function initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1() {
            ;
    }
        

        function jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1_1(jouter) {
            ::WindowAdapter.jinit_WindowAdapter_0.call(this);
            this.initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function windowClosing_1(evt) {
            this.jouter.closeDialog_1(evt);
        }
}


