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

::ResizeImageJPanel <- class(::JPanel) {
    static jclassname = "ResizeImageJPanel";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ImageProcessorInputCompositeInterface ";
    logUtil = null;
    commonStrings = null;
    imageProcessorInput = null;
    aboveJButton = null;
    adjustFor16AboveJButton = null;
    adjustFor16BelowJButton = null;
    floatPercentJTextField = null;
    jComboBox1 = null;
    jLabel1 = null;
    jLabel2 = null;
    jLabel3 = null;
    jTextField1 = null;
    jTextField2 = null;
    updateJButton = null;

    function initFields_ResizeImageJPanel() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        this.aboveJButton = null;
        this.adjustFor16AboveJButton = null;
        this.adjustFor16BelowJButton = null;
        this.floatPercentJTextField = null;
        this.jComboBox1 = null;
        this.jLabel1 = null;
        this.jLabel2 = null;
        this.jLabel3 = null;
        this.jTextField1 = null;
        this.jTextField2 = null;
        this.updateJButton = null;
    }
    

    function jinit_ResizeImageJPanel_1(imageProcessorInput) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_ResizeImageJPanel();
        this.initComponents_0();
        this.imageProcessorInput = imageProcessorInput;
        local numberStringArray = ::jnewarray(101, null);
        numberStringArray[0] = ::Integer.toString_1(::jint(-1));
        for (local index = 1; (index < 100); index++) {
            numberStringArray[index] = ::Integer.toString_1(index);
        }
        this.jComboBox1.setModel_1(::DefaultComboBoxModel().jinit_DefaultComboBoxModel_1(numberStringArray));
        local araster = this.imageProcessorInput.getBufferedImageArray_0()[0].getAlphaRaster_0();
        if ((araster == null)) {
            ::System.staticGet_out().println_1("there is no Alpha channel!!!!!!!!!");
        } else {
            ::System.staticGet_out().println_1("Alpha channel found !");
        }
        return this;
    }
    

    function process_0() {
        (class(::Thread) {
            

            function run_0() {
                local logUtil = ::LogUtil.getInstance_0();
                try {
                    local imageUtil = ::ImageUtil.getInstance_0();
                    local percent = ::Integer.valueOf_1(this.jComboBox1.getSelectedItem_0());
                    local percentAsFloat = ::Float.parseFloat_1(this.floatPercentJTextField.getText_0());
                    local imageProcessorInput = this.getImageProcessorInput_0();
                    local files = imageProcessorInput.getFiles_0();
                    local generatedBufferedImageArray = null;
                    if ((::jcall(percentAsFloat, "intValue_0") != ::jint(-1))) {
                        generatedBufferedImageArray = imageUtil.createBufferedImage2_3(imageProcessorInput.getBufferedImageArray_0(), percentAsFloat, true);
                    } else if ((::jcall(percent, "intValue_0") != ::jint(-1))) {
                        generatedBufferedImageArray = imageUtil.createBufferedImageForResize_3(imageProcessorInput.getBufferedImageArray_0(), percent, true);
                    } else {
                        local width = ::Integer.valueOf_1(this.jTextField1.getText_0());
                        local height = ::Integer.valueOf_1(this.jTextField2.getText_0());
                        generatedBufferedImageArray = imageUtil.createBufferedImage3_4(imageProcessorInput.getBufferedImageArray_0(), width, height, true);
                    }
                    local araster = generatedBufferedImageArray[0].getAlphaRaster_0();
                    if ((araster == null)) {
                        ::System.staticGet_out().println_1("No Alpha Channel In Result");
                    } else {
                        ::System.staticGet_out().println_1("Found Alpha Channel In Result");
                    }
                    local imagePersistanceUtil = ::ImagePersistanceUtil.getInstance_0();
                    for (local index = 0; (index < generatedBufferedImageArray.len()); index++) {
                        imagePersistanceUtil.saveWithBatik_2(::FileWrapperUtil.wrapFile_1(files[index]), generatedBufferedImageArray[index]);
                    }
                    this.getParent_0().repaint_0();
                } catch (jcaught0v) {
                    local jcaught0 = ::jcatch(jcaught0v);
                    if (::jinstanceof(jcaught0, "Exception")) {
                        local e = jcaught0;
                    logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
                    } else {
                        throw jcaught0;
                    }
                }
            }
        })().jinit_Thread_0().start_0();
    }
    

    function update_0() {
        (class(::Thread) {
            

            function run_0() {
                local logUtil = ::LogUtil.getInstance_0();
                try {
                    local imageProcessorInput = this.getImageProcessorInput_0();
                    local size = imageProcessorInput.getBufferedImageArray_0().len();
                    local bufferedImageArray = imageProcessorInput.getBufferedImageArray_0();
                    local bufferedImage = null;
                    for (local index = 0; (index < size); index++) {
                        bufferedImage = bufferedImageArray[0];
                        this.jTextField1.setText_1(::Integer.toString_1(bufferedImage.getWidth_0()));
                        this.jTextField2.setText_1(::Integer.toString_1(bufferedImage.getHeight_0()));
                    }
                    this.getParent_0().repaint_0();
                } catch (jcaught1v) {
                    local jcaught1 = ::jcatch(jcaught1v);
                    if (::jinstanceof(jcaught1, "Exception")) {
                        local e = jcaught1;
                    logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
                    } else {
                        throw jcaught1;
                    }
                }
            }
        })().jinit_Thread_0().start_0();
    }
    

    function updateFor16Above_0() {
        (class(::Thread) {
            

            function run_0() {
                local logUtil = ::LogUtil.getInstance_0();
                try {
                    local imageProcessorInput = this.getImageProcessorInput_0();
                    local size = imageProcessorInput.getBufferedImageArray_0().len();
                    local bufferedImageArray = imageProcessorInput.getBufferedImageArray_0();
                    local bufferedImage = null;
                    for (local index = 0; (index < size); index++) {
                        bufferedImage = bufferedImageArray[0];
                        this.jTextField1.setText_1(::Integer.toString_1(::jint(::jint(bufferedImage.getWidth_0() / 16) * 16)));
                        this.jTextField2.setText_1(::Integer.toString_1(::jint(::jint(bufferedImage.getHeight_0() / 16) * 16)));
                    }
                    this.getParent_0().repaint_0();
                } catch (jcaught2v) {
                    local jcaught2 = ::jcatch(jcaught2v);
                    if (::jinstanceof(jcaught2, "Exception")) {
                        local e = jcaught2;
                    logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
                    } else {
                        throw jcaught2;
                    }
                }
            }
        })().jinit_Thread_0().start_0();
    }
    

    function updateFor16Below_0() {
        (class(::Thread) {
            

            function run_0() {
                local logUtil = ::LogUtil.getInstance_0();
                try {
                    local imageProcessorInput = this.getImageProcessorInput_0();
                    local size = imageProcessorInput.getBufferedImageArray_0().len();
                    local bufferedImageArray = imageProcessorInput.getBufferedImageArray_0();
                    local bufferedImage = null;
                    for (local index = 0; (index < size); index++) {
                        bufferedImage = bufferedImageArray[0];
                        this.jTextField1.setText_1(::Integer.toString_1(::jint((::jint((::jint(bufferedImage.getWidth_0() / 16)) + 1)) * 16)));
                        this.jTextField2.setText_1(::Integer.toString_1(::jint((::jint((::jint(bufferedImage.getHeight_0() / 16)) + 1)) * 16)));
                    }
                    this.getParent_0().repaint_0();
                } catch (jcaught3v) {
                    local jcaught3 = ::jcatch(jcaught3v);
                    if (::jinstanceof(jcaught3, "Exception")) {
                        local e = jcaught3;
                    logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
                    } else {
                        throw jcaught3;
                    }
                }
            }
        })().jinit_Thread_0().start_0();
    }
    

    function getImageProcessorInput_0() {
        return this.imageProcessorInput;
    }
    

    function setImageProcessorInput_1(imageProcessorInput) {
        this.imageProcessorInput = imageProcessorInput;
    }
    

    function initComponents_0() {
        this.jLabel1 = ::JLabel().jinit_JLabel_0();
        this.jComboBox1 = ::JComboBox().jinit_JComboBox_0();
        this.aboveJButton = ::JButton().jinit_JButton_0();
        this.jTextField1 = ::JTextField().jinit_JTextField_0();
        this.jLabel2 = ::JLabel().jinit_JLabel_0();
        this.jLabel3 = ::JLabel().jinit_JLabel_0();
        this.jTextField2 = ::JTextField().jinit_JTextField_0();
        this.updateJButton = ::JButton().jinit_JButton_0();
        this.floatPercentJTextField = ::JTextField().jinit_JTextField_0();
        this.adjustFor16AboveJButton = ::JButton().jinit_JButton_0();
        this.adjustFor16BelowJButton = ::JButton().jinit_JButton_0();
        this.jLabel1.setText_1("Percent:");
        this.jComboBox1.setModel_1(::DefaultComboBoxModel().jinit_DefaultComboBoxModel_1(["Item 1", "Item 2", "Item 3", "Item 4"]));
        this.aboveJButton.setText_1("Process");
        this.aboveJButton.addActionListener_1((class(::ActionListener) {
            

            function actionPerformed_1(evt) {
                this.aboveJButtonActionPerformed_1(evt);
            }
        })().jinit_ActionListener_0());
        this.jLabel2.setText_1("Width:");
        this.jLabel3.setText_1("Height:");
        this.updateJButton.setText_1("Update");
        this.updateJButton.addActionListener_1((class(::ActionListener) {
            

            function actionPerformed_1(evt) {
                this.updateJButtonActionPerformed_1(evt);
            }
        })().jinit_ActionListener_0());
        this.floatPercentJTextField.setText_1("-1.000000");
        this.floatPercentJTextField.setMinimumSize_1(::Dimension().jinit_Dimension_2(120, 22));
        this.adjustFor16AboveJButton.setText_1("Adjust for 16 Above");
        this.adjustFor16AboveJButton.addActionListener_1((class(::ActionListener) {
            

            function actionPerformed_1(evt) {
                this.adjustFor16AboveJButtonActionPerformed_1(evt);
            }
        })().jinit_ActionListener_0());
        this.adjustFor16BelowJButton.setText_1("Adjust for 16 Below");
        this.adjustFor16BelowJButton.addActionListener_1((class(::ActionListener) {
            

            function actionPerformed_1(evt) {
                this.adjustFor16BelowJButtonActionPerformed_1(evt);
            }
        })().jinit_ActionListener_0());
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_1(this.jLabel1).addComponent_1(this.jLabel2).addComponent_1(this.jLabel3)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(layout.createParallelGroup_2(::GroupLayout.staticGet_Alignment().LEADING, false).addComponent_4(this.jComboBox1, 0, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).addComponent_1(this.jTextField1).addComponent_1(this.jTextField2)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().UNRELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_4(this.floatPercentJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.adjustFor16AboveJButton).addComponent_1(this.adjustFor16BelowJButton)).addContainerGap_2(::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE())).addGroup_1(layout.createSequentialGroup_0().addComponent_1(this.updateJButton).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.aboveJButton).addGap_3(0, 250, ::Short.staticGet_MAX_VALUE())));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel1).addComponent_4(this.jComboBox1, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_4(this.floatPercentJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_4(this.jTextField1, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.jLabel2).addComponent_1(this.adjustFor16AboveJButton)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel3).addComponent_4(this.jTextField2, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.adjustFor16BelowJButton)).addGap_3(18, 18, 18).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.aboveJButton).addComponent_1(this.updateJButton)).addContainerGap_2(175, ::Short.staticGet_MAX_VALUE())));
    }
    

    function aboveJButtonActionPerformed_1(evt) {
        this.process_0();
    }
    

    function updateJButtonActionPerformed_1(evt) {
        this.update_0();
    }
    

    function adjustFor16AboveJButtonActionPerformed_1(evt) {
        this.updateFor16Above_0();
    }
    

    function adjustFor16BelowJButtonActionPerformed_1(evt) {
        this.updateFor16Below_0();
    }
}


