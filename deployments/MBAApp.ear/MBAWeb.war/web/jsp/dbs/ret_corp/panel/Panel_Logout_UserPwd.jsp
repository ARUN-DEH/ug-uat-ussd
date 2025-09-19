<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_LoginRq_UserPwd" pagetype="New"
	styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel">

<Panel id="central_menu_panel" styleclass="clsFMBCentralMenuButtonPanel">
           <Button id="central_menu_button" type="button" bgimagesrc="ic_menu.png"  styleclass="clsFMBButtonLogout"  value="menu" anchor="Panel_Central_NonLoginMenu&amp;AUTHENTICATION_REQUEST=True&amp;__AUTHENTICATE__=1"></Button>
         </Panel>
<Panel id ="logo_panel" styleclass="clsFMBLogoPanel">
<Image id="logo" imagesrc="logo.png" styleclass="clsFMBLogo" umeenabled="true"></Image>
</Panel>
</Panel>
<Panel id="module_label_panel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl_login">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Label.Welcomelabel" /></Label>
</Panel>
<Panel id="module_help_panel" styleclass="clsFMBHelpPanel">
<Button anchor="ContextHelp&amp;helpPage=Panel_LoginRq"
	bgimagesrc="ic_help.png" id="help" name="help"
	styleclass="clsFMBHelpbutton" type="button"></Button>
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
<Panel id="username_panel" styleclass="clsFMBRowStyle"
	widget-id="PUsername_prathamesh_r">
<Panel id="panellabel" styleclass="clsFMBElementStyle1">
<Label id="username_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Username" /></Label>
</Panel>
<Panel id="panelinput" styleclass="clsFMBElementStyle2">
<Input id="CorpId" name="CorpId" styleclass="clsFMBTextbox" type="text"></Input>
</Panel>
</Panel>
<Panel id="password_panel" styleclass="clsFMBRowStyle"
	widget-id="PPassword_prathamesh_r">
<Panel id="panel_label" styleclass="clsFMBElementStyle1">
<Label id="password_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Password" /></Label>
</Panel>
<Panel id="panel_input" styleclass="clsFMBElementStyle2">
<Input id="PassWord" name="PassWord" styleclass="clsFMBPasswordTextbox"
	type="password"></Input>
</Panel>
</Panel>
<Panel id="button_panel" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Input checked="0" id="rememberusername" name="remember_username"
	styleclass="clsFMBCheckbox" type="checkbox"
	value="Remember Username"></Input>
	<Label id="Password" styleclass="clsFMBLabelRememberpswrd"><mba:message
	key="Panel.Label.Rememberusername" /></Label>
<Button id="__AUTHENTICATE__" name="__AUTHENTICATE__"
	styleclass="clsFMBGoButton" type="submit"><mba:message
	key="Panel.Button.Go" /></Button>
</Panel>
<Line id="line1" styleclass="clsFMBLineStyle_login"></Line>
<Panel id="forgot_passwd" styleclass="clsFMBButtonSmallPanel">
<Label id="frgt_passwd_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.ForgotPassword" /></Label>
<Panel id="arrow1_panel" styleclass="clsFMBRightArrowPanel">
<Image id="arrow1" imagesrc="ic_right_arrow.png"
	styleclass="clsFMBRightArrowImage" umeenabled="true"></Image>
</Panel>
<Events>
<Event action="anchor" pageid="Panel_ForgotPwd" type="click"></Event>
</Events>
</Panel>
<Line id="line2" styleclass="clsFMBLineStyle_login"></Line>
<Panel id="inquire_reg_status" styleclass="clsFMBButtonSmallPanel">
<Label id="reg_status" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.InquireRegstatus" /></Label>
<Panel id="arrow_panel" styleclass="clsFMBRightArrowPanel">
<Image id="arrow2" imagesrc="ic_right_arrow.png"
	styleclass="clsFMBRightArrowImage" umeenabled="true"></Image>
</Panel>
<Events>
<Event action="anchor" pageid="" type="click"></Event>
</Events>
</Panel>
<Line id="line3" styleclass="clsFMBLineStyle"></Line>
<Panel id="register_panel" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Button id="register" name="register" styleclass="clsFMBRegisterButton"
	type="button"><mba:message key="Panel.Button.Register" /></Button>
</Panel>
</Panel>
<Panel id="hidden_inputs" styleclass="abc">
<Input hidden="1" id="MBLocale" name="MBLocale" styleclass="abc"
	type="text" value="en">
en
</Input>
<Input hidden="1" id="AUTHENTICATION_REQUEST"
	name="AUTHENTICATION_REQUEST" styleclass="abc" type="text" value="True">
True
</Input>
<Input hidden="1" id="__AUTHENTICATE_" name="__AUTHENTICATE__"
	styleclass="abc" type="text" value="1">
1
</Input>
<Input hidden="1" id="Language" name="Language" styleclass="abc"
	type="text" value="en">
en
</Input>
</Panel>
</Panel>

</Viewcontainer>