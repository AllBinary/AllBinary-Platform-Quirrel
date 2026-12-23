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

::ColorAtActionScriptConditionJPanel <- class(::JPanel) {
    static jclassname = "ColorAtActionScriptConditionJPanel";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;
    colorAtActionScriptConditionInterface = null;
    blueJLabel = null;
    colorAtActionJButton = null;
    colorAtActionJDialog = null;
    colorAtXJTextField = null;
    colorAtYJTextField = null;
    colorRangeJLabel = null;
    greenJLabel = null;
    jLabel1 = null;
    locationJLabel = null;
    maxBlueJTextField = null;
    maxGreenJTextField = null;
    maxJLabel = null;
    maxRedJTextField = null;
    minBlueJTextField = null;
    minGreenJTextField = null;
    minJLabel = null;
    minRedJTextField = null;
    okJButton = null;
    redJLabel = null;
    titleJLabel = null;
    xJLabel = null;
    yJLabel = null;

    function initFields_ColorAtActionScriptConditionJPanel() {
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
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_ColorAtActionScriptConditionJPanel_1(colorAtActionScriptConditionInterface) {
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_ColorAtActionScriptConditionJPanel();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.initComponents_0();
        this.colorAtActionScriptConditionInterface = colorAtActionScriptConditionInterface;
        this.set_0();
        return this;
    }
    

    function set_0() {
        local colorRangeInterface = this.colorAtActionScriptConditionInterface.getColorRangeInterface_0();
        this.getMinRedJTextField_0().setText_1(::Integer.toString_1(colorRangeInterface.getMinRed_0()));
        this.getMaxRedJTextField_0().setText_1(::Integer.toString_1(colorRangeInterface.getMaxRed_0()));
        this.getMinGreenJTextField_0().setText_1(::Integer.toString_1(colorRangeInterface.getMinGreen_0()));
        this.getMaxGreenJTextField_0().setText_1(::Integer.toString_1(colorRangeInterface.getMaxGreen_0()));
        this.getMinBlueJTextField_0().setText_1(::Integer.toString_1(colorRangeInterface.getMinBlue_0()));
        this.getMaxBlueJTextField_0().setText_1(::Integer.toString_1(colorRangeInterface.getMaxBlue_0()));
        this.getColorAtXJTextField_0().setText_1(::Integer.toString_1(this.colorAtActionScriptConditionInterface.getPoint_0().x));
        this.getColorAtYJTextField_0().setText_1(::Integer.toString_1(this.colorAtActionScriptConditionInterface.getPoint_0().y));
        this.colorAtActionScriptConditionInterface.log_0();
    }
    

    function update_0() {
        local colorRangeInterface = this.colorAtActionScriptConditionInterface.getColorRangeInterface_0();
        colorRangeInterface.setMinRed_1(::jcall(::Integer.valueOf_1(this.getMinRedJTextField_0().getText_0()), "intValue_0"));
        colorRangeInterface.setMaxRed_1(::jcall(::Integer.valueOf_1(this.getMaxRedJTextField_0().getText_0()), "intValue_0"));
        colorRangeInterface.setMinGreen_1(::jcall(::Integer.valueOf_1(this.getMinGreenJTextField_0().getText_0()), "intValue_0"));
        colorRangeInterface.setMaxGreen_1(::jcall(::Integer.valueOf_1(this.getMaxGreenJTextField_0().getText_0()), "intValue_0"));
        colorRangeInterface.setMinBlue_1(::jcall(::Integer.valueOf_1(this.getMinBlueJTextField_0().getText_0()), "intValue_0"));
        colorRangeInterface.setMaxBlue_1(::jcall(::Integer.valueOf_1(this.getMaxBlueJTextField_0().getText_0()), "intValue_0"));
        local xString = this.getColorAtXJTextField_0().getText_0();
        if ((!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", xString) && ::StringValidationUtil.getInstance_0().isNumber_1(xString))) {
            { let jso1 = this.colorAtActionScriptConditionInterface.getPoint_0(); jso1.x = ::Integer.parseInt_1(xString) };
        }
        local yString = this.getColorAtYJTextField_0().getText_0();
        if ((!::jcall(::StringValidationUtil.getInstance_0(), "isEmpty_1", yString) && ::StringValidationUtil.getInstance_0().isNumber_1(yString))) {
            { let jso1 = this.colorAtActionScriptConditionInterface.getPoint_0(); jso1.y = ::Integer.parseInt_1(xString) };
        }
        this.colorAtActionScriptConditionInterface.log_0();
    }
    

    function getColorAtXJTextField_0() {
        return this.colorAtXJTextField;
    }
    

    function setColorAtXJTextField_1(colorAtXJTextField) {
        this.colorAtXJTextField = colorAtXJTextField;
    }
    

    function getColorAtYJTextField_0() {
        return this.colorAtYJTextField;
    }
    

    function setColorAtYJTextField_1(colorAtYJTextField) {
        this.colorAtYJTextField = colorAtYJTextField;
    }
    

    function getMaxBlueJTextField_0() {
        return this.maxBlueJTextField;
    }
    

    function setMaxBlueJTextField_1(maxBlueJTextField) {
        this.maxBlueJTextField = maxBlueJTextField;
    }
    

    function getMaxGreenJTextField_0() {
        return this.maxGreenJTextField;
    }
    

    function setMaxGreenJTextField_1(maxGreenJTextField) {
        this.maxGreenJTextField = maxGreenJTextField;
    }
    

    function getMaxRedJTextField_0() {
        return this.maxRedJTextField;
    }
    

    function setMaxRedJTextField_1(maxRedJTextField) {
        this.maxRedJTextField = maxRedJTextField;
    }
    

    function getMinBlueJTextField_0() {
        return this.minBlueJTextField;
    }
    

    function setMinBlueJTextField_1(minBlueJTextField) {
        this.minBlueJTextField = minBlueJTextField;
    }
    

    function getMinGreenJTextField_0() {
        return this.minGreenJTextField;
    }
    

    function setMinGreenJTextField_1(minGreenJTextField) {
        this.minGreenJTextField = minGreenJTextField;
    }
    

    function getMinRedJTextField_0() {
        return this.minRedJTextField;
    }
    

    function setMinRedJTextField_1(minRedJTextField) {
        this.minRedJTextField = minRedJTextField;
    }
    

    function getYJLabel_0() {
        return this.yJLabel;
    }
    

    function setYJLabel_1(yJLabel) {
        this.yJLabel = yJLabel;
    }
    

    function getColorAtActionJDialog_0() {
        return this.colorAtActionJDialog;
    }
    

    function setColorAtActionJDialog_1(colorAtActionJDialog) {
        this.colorAtActionJDialog = colorAtActionJDialog;
    }
    

    function initComponents_0() {
        this.colorAtActionJDialog = ::JDialog().jinit_JDialog_0();
        this.titleJLabel = ::JLabel().jinit_JLabel_0();
        this.locationJLabel = ::JLabel().jinit_JLabel_0();
        this.colorAtXJTextField = ::JTextField().jinit_JTextField_0();
        this.xJLabel = ::JLabel().jinit_JLabel_0();
        this.yJLabel = ::JLabel().jinit_JLabel_0();
        this.colorAtYJTextField = ::JTextField().jinit_JTextField_0();
        this.colorRangeJLabel = ::JLabel().jinit_JLabel_0();
        this.redJLabel = ::JLabel().jinit_JLabel_0();
        this.minJLabel = ::JLabel().jinit_JLabel_0();
        this.maxJLabel = ::JLabel().jinit_JLabel_0();
        this.greenJLabel = ::JLabel().jinit_JLabel_0();
        this.blueJLabel = ::JLabel().jinit_JLabel_0();
        this.minRedJTextField = ::JTextField().jinit_JTextField_0();
        this.maxRedJTextField = ::JTextField().jinit_JTextField_0();
        this.maxGreenJTextField = ::JTextField().jinit_JTextField_0();
        this.minBlueJTextField = ::JTextField().jinit_JTextField_0();
        this.maxBlueJTextField = ::JTextField().jinit_JTextField_0();
        this.okJButton = ::JButton().jinit_JButton_0();
        this.minGreenJTextField = ::JTextField().jinit_JTextField_0();
        this.colorAtActionJButton = ::JButton().jinit_JButton_0();
        this.jLabel1 = ::JLabel().jinit_JLabel_0();
        this.colorAtActionJDialog.setMinimumSize_1(::Dimension().jinit_Dimension_2(350, 250));
        this.titleJLabel.setText_1("              Color At Action Options            ");
        this.locationJLabel.setText_1("Location:");
        this.xJLabel.setText_1("X:");
        this.yJLabel.setText_1("Y:");
        this.colorRangeJLabel.setText_1("Color Range");
        this.redJLabel.setText_1("Red:");
        this.minJLabel.setText_1("Minimum");
        this.maxJLabel.setText_1("Maximum");
        this.greenJLabel.setText_1("Green:");
        this.blueJLabel.setText_1("Blue:");
        this.okJButton.setText_1("OK");
        this.okJButton.addActionListener_1(::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1().jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1_1(this));
        local colorAtActionJDialogLayout = ::GroupLayout().jinit_GroupLayout_1(this.colorAtActionJDialog.getContentPane_0());
        this.colorAtActionJDialog.getContentPane_0().setLayout_1(colorAtActionJDialogLayout);
        colorAtActionJDialogLayout.setHorizontalGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(colorAtActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(colorAtActionJDialogLayout.createSequentialGroup_0().addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().TRAILING).addComponent_1(this.okJButton).addGroup_1(colorAtActionJDialogLayout.createSequentialGroup_0().addGroup_1(colorAtActionJDialogLayout.createParallelGroup_2(::GroupLayout.staticGet_Alignment().LEADING, false).addGroup_1(colorAtActionJDialogLayout.createSequentialGroup_0().addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_1(this.blueJLabel).addComponent_1(this.greenJLabel).addComponent_1(this.redJLabel).addComponent_1(this.colorRangeJLabel)).addGap_3(29, 29, 29)).addGroup_2(::GroupLayout.staticGet_Alignment().TRAILING, colorAtActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.locationJLabel).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).addComponent_1(this.xJLabel).addGap_3(18, 18, 18))).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_4(this.minBlueJTextField, ::GroupLayout.staticGet_DEFAULT_SIZE(), 40, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.minGreenJTextField, ::GroupLayout.staticGet_DEFAULT_SIZE(), 40, ::Short.staticGet_MAX_VALUE()).addComponent_5(this.minJLabel, ::GroupLayout.staticGet_Alignment().TRAILING, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).addComponent_4(this.minRedJTextField, ::GroupLayout.staticGet_DEFAULT_SIZE(), 40, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.colorAtXJTextField, ::GroupLayout.staticGet_DEFAULT_SIZE(), 40, ::Short.staticGet_MAX_VALUE())).addGap_3(16, 16, 16))).addGap_3(6, 6, 6).addComponent_1(this.yJLabel).addGap_3(24, 24, 24).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().TRAILING).addComponent_5(this.maxJLabel, ::GroupLayout.staticGet_Alignment().LEADING, ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE()).addGroup_2(::GroupLayout.staticGet_Alignment().LEADING, colorAtActionJDialogLayout.createSequentialGroup_0().addGap_3(1, 1, 1).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_2(::GroupLayout.staticGet_Alignment().LEADING, false).addComponent_2(this.maxBlueJTextField, ::GroupLayout.staticGet_Alignment().TRAILING).addComponent_5(this.maxRedJTextField, ::GroupLayout.staticGet_Alignment().TRAILING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 43, ::Short.staticGet_MAX_VALUE()).addComponent_5(this.maxGreenJTextField, ::GroupLayout.staticGet_Alignment().TRAILING, ::GroupLayout.staticGet_PREFERRED_SIZE(), 43, ::GroupLayout.staticGet_PREFERRED_SIZE()))).addComponent_5(this.colorAtYJTextField, ::GroupLayout.staticGet_Alignment().LEADING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 44, ::Short.staticGet_MAX_VALUE())).addGap_3(22, 22, 22)).addGroup_2(::GroupLayout.staticGet_Alignment().TRAILING, colorAtActionJDialogLayout.createSequentialGroup_0().addComponent_1(this.titleJLabel).addGap_3(33, 33, 33)))));
        colorAtActionJDialogLayout.setVerticalGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(colorAtActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.titleJLabel).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(colorAtActionJDialogLayout.createSequentialGroup_0().addGap_3(15, 15, 15).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.xJLabel).addComponent_1(this.locationJLabel).addComponent_4(this.colorAtXJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.yJLabel)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.minJLabel).addComponent_1(this.colorRangeJLabel)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_4(this.minRedJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addComponent_1(this.redJLabel)).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.greenJLabel).addComponent_4(this.minGreenJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.blueJLabel).addComponent_4(this.minBlueJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE())).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, 17, ::Short.staticGet_MAX_VALUE()).addComponent_1(this.okJButton)).addGroup_1(colorAtActionJDialogLayout.createSequentialGroup_0().addGap_3(14, 14, 14).addComponent_4(this.colorAtYJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_1(this.maxJLabel).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.maxRedJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.maxGreenJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).addPreferredGap_1(::LayoutStyle.staticGet_ComponentPlacement().RELATED).addComponent_4(this.maxBlueJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()))).addContainerGap_0()));
        this.setPreferredSize_1(::Dimension().jinit_Dimension_2(100, 0));
        this.colorAtActionJButton.setText_1("Edit");
        this.colorAtActionJButton.addActionListener_1(::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2().jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2_1(this));
        this.jLabel1.setText_1("Color At:");
        local layout = ::GroupLayout().jinit_GroupLayout_1(this);
        this.setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(this.jLabel1).addPreferredGap_3(::LayoutStyle.staticGet_ComponentPlacement().RELATED, 15, ::Short.staticGet_MAX_VALUE()).addComponent_1(this.colorAtActionJButton)));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().BASELINE).addComponent_1(this.jLabel1).addComponent_1(this.colorAtActionJButton)));
    }
    

    function okJButtonActionPerformed_1(evt) {
        this.update_0();
        this.getColorAtActionJDialog_0().setVisible_1(false);
    }
    

    function colorAtActionJButtonActionPerformed_1(evt) {
        this.getColorAtActionJDialog_0().setVisible_1(true);
    }
}

::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1() {
            ;
    }
        

        function jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.okJButtonActionPerformed_1(evt);
        }
}

::ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2 <- class(::JObject) {
    static jclassname = "ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2";
    static jpackage = "org.allbinary.input.automation.actions.script.condition";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2() {
            ;
    }
        

        function jinit_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ColorAtActionScriptConditionJPanel_ColorAtActionScriptConditionJPanel_Anon_initComponents_2();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.colorAtActionJButtonActionPerformed_1(evt);
        }
}


