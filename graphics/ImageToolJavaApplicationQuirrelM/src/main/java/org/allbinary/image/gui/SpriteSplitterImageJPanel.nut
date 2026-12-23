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

::SpriteSplitterImageJPanel <- class(::JPanel) {
    static jclassname = "SpriteSplitterImageJPanel";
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
    increaseHeightTextField = null;
    increaseWidthTextField = null;
    jLabel1 = null;
    jLabel2 = null;
    jLabel3 = null;
    jLabel4 = null;
    jLabel5 = null;
    jLabel6 = null;
    jLabel7 = null;
    jLabel8 = null;
    jPanel1 = null;
    jPanel2 = null;
    spriteTypeJComboBox = null;
    totalAnimationsJComboBox = null;
    totalFramesJComboBox = null;
    widthReductionTextField = null;
    writeOverOriginalJCheckBox = null;

    function initFields_SpriteSplitterImageJPanel() {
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
        ;
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_SpriteSplitterImageJPanel_1(imageProcessorInput) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_SpriteSplitterImageJPanel();
        this.initComponents_0();
        this.imageProcessorInput = imageProcessorInput;
        return this;
    }
    

    function process_0() {
        ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1_1(this).start_0();
    }
    

    function initComponents_0() {
        this.writeOverOriginalJCheckBox = ::JCheckBox().jinit_JCheckBox_0();
        this.widthReductionTextField = ::JTextField().jinit_JTextField_0();
        this.jLabel5 = ::JLabel().jinit_JLabel_0();
        this.jPanel1 = ::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1_1(this);
        this.jLabel4 = ::JLabel().jinit_JLabel_0();
        this.jLabel6 = ::JLabel().jinit_JLabel_0();
        this.heightReductionTextField = ::JTextField().jinit_JTextField_0();
        this.generateJButton = ::JButton().jinit_JButton_0();
        this.jPanel2 = ::JPanel().jinit_JPanel_0();
        this.jLabel1 = ::JLabel().jinit_JLabel_0();
        this.totalFramesJComboBox = ::JComboBox().jinit_JComboBox_0();
        local size = 70;
        local animationStringArray2 = ::jnewarray(::jint(size - 1), null);
        for (local index = 1; (index < size); index++) {
            animationStringArray2[::jint(index - 1)] = ::Integer.toString_1(index);
        }
        this.totalFramesJComboBox.setModel_1(::DefaultComboBoxModel().jinit_DefaultComboBoxModel_1(animationStringArray2));
        this.jLabel2 = ::JLabel().jinit_JLabel_0();
        this.totalAnimationsJComboBox = ::JComboBox().jinit_JComboBox_0();
        local animationStringArray = ::jnewarray(::jint(size - 1), null);
        for (local index = 1; (index < size); index++) {
            animationStringArray[::jint(index - 1)] = ::Integer.toString_1(index);
        }
        this.totalAnimationsJComboBox.setModel_1(::DefaultComboBoxModel().jinit_DefaultComboBoxModel_1(animationStringArray));
        this.jLabel3 = ::JLabel().jinit_JLabel_0();
        this.spriteTypeJComboBox = ::JComboBox().jinit_JComboBox_0();
        this.spriteTypeJComboBox.setModel_1(::DefaultComboBoxModel().jinit_DefaultComboBoxModel_1([::SpriteSplitterUtil.getInstance_0().DIRECTIONAL_ANIMATIONS, ::SpriteSplitterUtil.getInstance_0().HORIZONTAL_ANIMATIONS, ::SpriteSplitterUtil.getInstance_0().HORIZONTAL_SPRITE]));
        this.jLabel7 = ::JLabel().jinit_JLabel_0();
        this.increaseWidthTextField = ::JTextField().jinit_JTextField_0();
        this.jLabel8 = ::JLabel().jinit_JLabel_0();
        this.increaseHeightTextField = ::JTextField().jinit_JTextField_0();
        this.writeOverOriginalJCheckBox.setText_1("Write Over Original");
        this.writeOverOriginalJCheckBox.addActionListener_1(::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2_1(this));
        this.widthReductionTextField.setText_1(::CommonPhoneStrings.getInstance_0().ZERO);
        this.widthReductionTextField.addActionListener_1(::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3_1(this));
        this.jLabel5.setText_1("Less Width:");
        this.jLabel4.setText_1("Results:");
        local jPanel1Layout = ::GroupLayout().jinit_GroupLayout_1(this.jPanel1);
        this.jPanel1.setLayout_1(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(jPanel1Layout.createSequentialGroup_0().addComponent_1(this.jLabel4).addGap_3(0, 0, ::Short.staticGet_MAX_VALUE())));
        jPanel1Layout.setVerticalGroup_1(jPanel1Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(jPanel1Layout.createSequentialGroup_0().addComponent_1(this.jLabel4).addGap_3(0, 184, ::Short.staticGet_MAX_VALUE())));
        this.jLabel6.setText_1("Less Height:");
        this.heightReductionTextField.setText_1(::CommonPhoneStrings.getInstance_0().ZERO);
        this.generateJButton.setText_1("Generate");
        this.generateJButton.addActionListener_1(::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4_1(this));
        this.jLabel1.setText_1("Row Total:");
        this.totalFramesJComboBox.setSelectedIndex_1(1);
        this.totalFramesJComboBox.addActionListener_1(::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5_1(this));
        this.jLabel2.setText_1("Column Total :");
        this.totalAnimationsJComboBox.setSelectedIndex_1(3);
        this.totalAnimationsJComboBox.addActionListener_1(::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6_1(this));
        this.jLabel3.setText_1("Type:");
        this.spriteTypeJComboBox.addActionListener_1(::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7_1(this));
        local jPanel2Layout = ::GroupLayout().jinit_GroupLayout_1(this.jPanel2);
        this.jPanel2.setLayout_1(jPanel2Layout);
        jPanel2Layout.setHorizontalGroup_1(jPanel2Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_2(::GroupLayout.staticGet_Alignment().TRAILING, jPanel2Layout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.jLabel1).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.totalFramesJComboBox, ::GroupLayout.staticGet_PREFERRED_SIZE(), 48, ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jLabel2).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.totalAnimationsJComboBox, ::GroupLayout.staticGet_PREFERRED_SIZE(), 39, ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jLabel3).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.spriteTypeJComboBox, ::GroupLayout.staticGet_PREFERRED_SIZE(), 172, ::GroupLayout.staticGet_PREFERRED_SIZE()).addContainerGap_2(::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE())));
        jPanel2Layout.setVerticalGroup_1(jPanel2Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(jPanel2Layout.createSequentialGroup_0().addContainerGap_2(::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).addGroup_1(jPanel2Layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel1).addComponent_4(this.totalFramesJComboBox, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.jLabel2).addComponent_4(this.totalAnimationsJComboBox, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.jLabel3).addComponent_4(this.spriteTypeJComboBox, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()))));
        this.jLabel7.setText_1("More Width:");
        this.increaseWidthTextField.setText_1(::CommonPhoneStrings.getInstance_0().ZERO);
        this.increaseWidthTextField.addActionListener_1(::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8().jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8_1(this));
        this.jLabel8.setText_1("More Height:");
        this.increaseHeightTextField.setText_1(::CommonPhoneStrings.getInstance_0().ZERO);
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_4(this.jPanel2, ::GroupLayout.staticGet_PREFERRED_SIZE(), 415, ::Short.staticGet_MAX_VALUE()).addGap_3(78, 78, 78)).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_4(this.jPanel1, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).addGroup_1(layout.createSequentialGroup_0().addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(this.writeOverOriginalJCheckBox).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.generateJButton)).addGroup_1(layout.createSequentialGroup_0().addComponent_1(this.jLabel5).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.widthReductionTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 41, ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jLabel6).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.heightReductionTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 46, ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jLabel7).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.increaseWidthTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 41, ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.jLabel8).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.increaseHeightTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 46, ::GroupLayout.staticGet_PREFERRED_SIZE()))).addGap_3(0, 0, ::Short.staticGet_MAX_VALUE()))).addContainerGap_0()));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_4(this.jPanel2, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel7).addComponent_4(this.increaseWidthTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 22, ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.jLabel8).addComponent_4(this.increaseHeightTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel5).addComponent_4(this.widthReductionTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 22, ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.jLabel6).addComponent_4(this.heightReductionTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()))).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.writeOverOriginalJCheckBox).addComponent_1(this.generateJButton)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.jPanel1, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE())));
    }
    

    function writeOverOriginalJCheckBoxActionPerformed_1(evt) {
    }
    

    function generateJButtonActionPerformed_1(evt) {
        this.process_0();
    }
    

    function spriteTypeJComboBoxActionPerformed_1(evt) {
        local spriteSplitterUtil = ::SpriteSplitterUtil.getInstance_0();
        this.jLabel1.setText_1(spriteSplitterUtil.ANIMATIONS_LABELS[this.spriteTypeJComboBox.getSelectedIndex_0()]);
        this.jLabel2.setText_1(spriteSplitterUtil.ANIMATIONS_LABELS[::jint(this.spriteTypeJComboBox.getSelectedIndex_0() + 1)]);
    }
    

    function totalAnimationsJComboBoxActionPerformed_1(evt) {
    }
    

    function totalFramesJComboBoxActionPerformed_1(evt) {
    }
    

    function widthReductionTextFieldActionPerformed_1(evt) {
    }
    

    function increaseWidthTextFieldActionPerformed_1(evt) {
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

::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1 <- class(::Thread) {
    static jclassname = "SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ";
    jouter = null;

    function initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1() {
            ;
    }
        

        function jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1_1(jouter) {
            ::Thread.jinit_Thread_0.call(this);
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_process_1();
            this.jouter = jouter;
            return this;
        }
        

        function run_0() {
            local logUtil = ::LogUtil.getInstance_0();
            try {
                local spriteSplitterUtil = ::SpriteSplitterUtil.getInstance_0();
                local spriteType = this.jouter.spriteTypeJComboBox.getSelectedItem_0();
                local totalFrames = ::Integer.valueOf_1(this.jouter.totalFramesJComboBox.getSelectedItem_0());
                local totalAnimations = ::Integer.valueOf_1(this.jouter.totalAnimationsJComboBox.getSelectedItem_0());
                local widthReduction = ::Integer.valueOf_1(this.jouter.widthReductionTextField.getText_0());
                local heightReduction = ::Integer.valueOf_1(this.jouter.heightReductionTextField.getText_0());
                local increaseWidth = ::Integer.valueOf_1(this.jouter.increaseWidthTextField.getText_0());
                local increaseHeight = ::Integer.valueOf_1(this.jouter.increaseHeightTextField.getText_0());
                spriteSplitterUtil.process_9(this.jouter.getImageProcessorInput_0(), totalFrames, totalAnimations, widthReduction, heightReduction, increaseWidth, increaseHeight, spriteType, this.jouter);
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

::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1 <- class(::JPanel) {
    static jclassname = "SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ";
    jouter = null;

    function initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1_1(jouter) {
            ::JPanel.jinit_JPanel_0.call(this);
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function paint_1(graphics) {
            if ((this.jouter.result != null)) {
                graphics.drawImage_6(this.jouter.result, 0, 0, this.jouter.result.getWidth_1(null), this.jouter.result.getHeight_1(null), null);
            }
        }
}

::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2 <- class(::JObject) {
    static jclassname = "SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2() {
            ;
    }
        

        function jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_2();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.writeOverOriginalJCheckBoxActionPerformed_1(evt);
        }
}

::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3 <- class(::JObject) {
    static jclassname = "SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3() {
            ;
    }
        

        function jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_3();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.widthReductionTextFieldActionPerformed_1(evt);
        }
}

::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4 <- class(::JObject) {
    static jclassname = "SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4() {
            ;
    }
        

        function jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_4();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.generateJButtonActionPerformed_1(evt);
        }
}

::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5 <- class(::JObject) {
    static jclassname = "SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5() {
            ;
    }
        

        function jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_5();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.totalFramesJComboBoxActionPerformed_1(evt);
        }
}

::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6 <- class(::JObject) {
    static jclassname = "SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6() {
            ;
    }
        

        function jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_6();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.totalAnimationsJComboBoxActionPerformed_1(evt);
        }
}

::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7 <- class(::JObject) {
    static jclassname = "SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7() {
            ;
    }
        

        function jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_7();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.spriteTypeJComboBoxActionPerformed_1(evt);
        }
}

::SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8 <- class(::JObject) {
    static jclassname = "SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8() {
            ;
    }
        

        function jinit_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_SpriteSplitterImageJPanel_SpriteSplitterImageJPanel_Anon_initComponents_8();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.increaseWidthTextFieldActionPerformed_1(evt);
        }
}


