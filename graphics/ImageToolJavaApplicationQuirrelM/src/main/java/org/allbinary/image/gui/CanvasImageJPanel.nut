/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.image.gui

::CanvasImageJPanel <- class(::JPanel) {
    static jclassname = "CanvasImageJPanel";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ImageProcessedVisitor ";
    logUtil = null;
    commonStrings = null;
    commonSeps = null;
    imageStrings = null;
    imageProcessorInput = null;
    result = null;
    generateJButton = null;
    heightReductionTextField = null;
    heightReductionTextField1 = null;
    jLabel4 = null;
    jLabel5 = null;
    jLabel6 = null;
    jLabel7 = null;
    jLabel8 = null;
    jPanel1 = null;
    jPanel2 = null;
    widthReductionTextField = null;
    widthReductionTextField1 = null;
    writeOverOriginalJCheckBox = null;

    function initFields_CanvasImageJPanel() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.imageStrings = ::ImageStrings.getInstance_0();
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
    

    function jinit_CanvasImageJPanel_1(imageProcessorInput) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_CanvasImageJPanel();
        this.initComponents_0();
        this.imageProcessorInput = imageProcessorInput;
        return this;
    }
    

    function process_0() {
        ::CanvasImageJPanel_CanvasImageJPanel_Anon_process_1().jinit_CanvasImageJPanel_CanvasImageJPanel_Anon_process_1_1(this).start_0();
    }
    

    function initComponents_0() {
        this.writeOverOriginalJCheckBox = ::JCheckBox().jinit_JCheckBox_0();
        this.jPanel1 = ::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1().jinit_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1_1(this);
        this.generateJButton = ::JButton().jinit_JButton_0();
        this.jLabel4 = ::JLabel().jinit_JLabel_0();
        this.jPanel2 = ::JPanel().jinit_JPanel_0();
        this.jLabel5 = ::JLabel().jinit_JLabel_0();
        this.widthReductionTextField = ::JTextField().jinit_JTextField_0();
        this.jLabel6 = ::JLabel().jinit_JLabel_0();
        this.heightReductionTextField = ::JTextField().jinit_JTextField_0();
        this.widthReductionTextField1 = ::JTextField().jinit_JTextField_0();
        this.jLabel7 = ::JLabel().jinit_JLabel_0();
        this.jLabel8 = ::JLabel().jinit_JLabel_0();
        this.heightReductionTextField1 = ::JTextField().jinit_JTextField_0();
        this.writeOverOriginalJCheckBox.setSelected_1(true);
        this.writeOverOriginalJCheckBox.setText_1("Write Over Original");
        this.writeOverOriginalJCheckBox.addActionListener_1(::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2().jinit_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2_1(this));
        local jPanel1Layout = ::GroupLayout().jinit_GroupLayout_1(this.jPanel1);
        this.jPanel1.setLayout_1(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 0, ::Short.staticGet_MAX_VALUE()));
        jPanel1Layout.setVerticalGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 196, ::Short.staticGet_MAX_VALUE()));
        this.generateJButton.setText_1("Generate");
        this.generateJButton.addActionListener_1(::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3().jinit_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3_1(this));
        this.jLabel4.setText_1("Results:");
        this.jLabel5.setText_1("Right:");
        this.widthReductionTextField.setText_1(::CommonPhoneStrings.getInstance_0().ZERO);
        this.widthReductionTextField.addActionListener_1(::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4().jinit_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4_1(this));
        this.jLabel6.setText_1("Bottom");
        this.heightReductionTextField.setText_1(::CommonPhoneStrings.getInstance_0().ZERO);
        this.widthReductionTextField1.setText_1(::CommonPhoneStrings.getInstance_0().ZERO);
        this.widthReductionTextField1.addActionListener_1(::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5().jinit_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5_1(this));
        this.jLabel7.setText_1("Top");
        this.jLabel8.setText_1("Left:");
        this.heightReductionTextField1.setText_1(::CommonPhoneStrings.getInstance_0().ZERO);
        local jPanel2Layout = ::GroupLayout().jinit_GroupLayout_1(this.jPanel2);
        this.jPanel2.setLayout_1(jPanel2Layout);
        jPanel2Layout.setHorizontalGroup_1(jPanel2Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(jPanel2Layout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.jLabel8).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.widthReductionTextField1, ::GroupLayout.staticGet_PREFERRED_SIZE(), 41, ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jLabel5).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.widthReductionTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 41, ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jLabel7).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.heightReductionTextField1, ::GroupLayout.staticGet_PREFERRED_SIZE(), 46, ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jLabel6).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.heightReductionTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 46, ::GroupLayout.staticGet_PREFERRED_SIZE()).addContainerGap_2(140, ::Short.staticGet_MAX_VALUE())));
        jPanel2Layout.setVerticalGroup_1(jPanel2Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_2(::GroupLayout.staticGet_Alignment().TRAILING, jPanel2Layout.createSequentialGroup_0().addGap_3(0, 16, ::Short.staticGet_MAX_VALUE()).addGroup_1(jPanel2Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(jPanel2Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel6).addComponent_4(this.heightReductionTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addGroup_1(jPanel2Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel8).addComponent_4(this.widthReductionTextField1, ::GroupLayout.staticGet_PREFERRED_SIZE(), 22, ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.jLabel7).addComponent_4(this.heightReductionTextField1, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addGroup_1(jPanel2Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel5).addComponent_4(this.widthReductionTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 22, ::GroupLayout.staticGet_PREFERRED_SIZE())))));
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_4(this.jPanel2, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).addGap_3(78, 78, 78)).addGroup_1(layout.createSequentialGroup_0().addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addComponent_4(this.jPanel1, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE())).addGroup_1(layout.createSequentialGroup_0().addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_1(this.jLabel4).addGroup_1(layout.createSequentialGroup_0().addComponent_1(this.writeOverOriginalJCheckBox).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.generateJButton))).addGap_3(0, 0, ::Short.staticGet_MAX_VALUE()))).addContainerGap_0()));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_4(this.jPanel2, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_1(this.generateJButton).addComponent_1(this.writeOverOriginalJCheckBox)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jLabel4).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.jPanel1, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE())));
    }
    

    function writeOverOriginalJCheckBoxActionPerformed_1(evt) {
    }
    

    function generateJButtonActionPerformed_1(evt) {
        this.process_0();
    }
    

    function widthReductionTextFieldActionPerformed_1(evt) {
    }
    

    function widthReductionTextField1ActionPerformed_1(evt) {
    }
    

    function getImageProcessorInput_0() {
        return this.imageProcessorInput;
    }
    

    function setImageProcessorInput_1(imageProcessorInput) {
        this.imageProcessorInput = imageProcessorInput;
    }
    

    function visit_3(generatedBufferedImage, name, index) {
        this.logUtil.putF_3(this.commonStrings.VISIT, this, this.commonStrings.VISIT);
        this.result = generatedBufferedImage;
        this.getParent_0().repaint_0();
        local file = this.imageProcessorInput.getFiles_0()[index];
        if (!this.writeOverOriginalJCheckBox.isSelected_0()) {
            local filePath = file.getAbsolutePath_0();
            local extensionIndex = ::jcall(filePath, "indexOf_1", this.imageStrings.PNG_EXTENSION);
            filePath = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(filePath, "substring_2", 0, extensionIndex)).append_1(this.commonSeps.UNDERSCORE).append_1(name).append_1(this.imageStrings.PNG_EXTENSION), "toString_0");
            file = ::File().jinit_File_1(filePath);
        }
        local isWritten = ::ImageIO.write_3(this.result, this.imageStrings.PNG, file);
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("File: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", file)).append_1(" Wrote: ").appendboolean_1(isWritten), "toString_0"), this, this.commonStrings.RUN);
    }
}

::CanvasImageJPanel_CanvasImageJPanel_Anon_process_1 <- class(::Thread) {
    static jclassname = "CanvasImageJPanel_CanvasImageJPanel_Anon_process_1";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ";
    jouter = null;

    function initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_process_1() {
            ;
    }
        

        function jinit_CanvasImageJPanel_CanvasImageJPanel_Anon_process_1_1(jouter) {
            ::Thread.jinit_Thread_0.call(this);
            this.initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_process_1();
            this.jouter = jouter;
            return this;
        }
        

        function run_0() {
            local logUtil = ::LogUtil.getInstance_0();
            try {
                local canvasTrimUtil = ::CanvasTrimUtil.getInstance_0();
                local canvasExpandUtil = ::CanvasExpandUtil.getInstance_0();
                local leftReduction = ::Integer.valueOf_1(this.jouter.widthReductionTextField1.getText_0());
                local topReduction = ::Integer.valueOf_1(this.jouter.heightReductionTextField1.getText_0());
                local widthReduction = ::Integer.valueOf_1(this.jouter.widthReductionTextField.getText_0());
                local heightReduction = ::Integer.valueOf_1(this.jouter.heightReductionTextField.getText_0());
                if (((((leftReduction <= 0) || (topReduction <= 0)) || (widthReduction <= 0)) || (heightReduction <= 0))) {
                    canvasTrimUtil.process_6(this.jouter.getImageProcessorInput_0(), ::jint(-leftReduction), ::jint(-topReduction), ::jint(-widthReduction), ::jint(-heightReduction), this.jouter);
                } else {
                    canvasExpandUtil.process_4(this.jouter.getImageProcessorInput_0(), leftReduction, topReduction, this.jouter);
                }
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                logUtil.put_4(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.RUN, e);
                } else {
                    throw jcaught0;
                }
            }
        }
}

::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1 <- class(::JPanel) {
    static jclassname = "CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ";
    jouter = null;

    function initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1_1(jouter) {
            ::JPanel.jinit_JPanel_0.call(this);
            this.initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function paint_1(graphics) {
            if ((this.jouter.result != null)) {
                graphics.drawImage_6(this.jouter.result, 0, 0, this.jouter.result.getWidth_1(null), this.jouter.result.getHeight_1(null), null);
            }
        }
}

::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2 <- class(::JObject) {
    static jclassname = "CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2() {
            ;
    }
        

        function jinit_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_2();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.writeOverOriginalJCheckBoxActionPerformed_1(evt);
        }
}

::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3 <- class(::JObject) {
    static jclassname = "CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3() {
            ;
    }
        

        function jinit_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_3();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.generateJButtonActionPerformed_1(evt);
        }
}

::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4 <- class(::JObject) {
    static jclassname = "CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4() {
            ;
    }
        

        function jinit_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_4();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.widthReductionTextFieldActionPerformed_1(evt);
        }
}

::CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5 <- class(::JObject) {
    static jclassname = "CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5() {
            ;
    }
        

        function jinit_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_CanvasImageJPanel_CanvasImageJPanel_Anon_initComponents_5();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.widthReductionTextField1ActionPerformed_1(evt);
        }
}


