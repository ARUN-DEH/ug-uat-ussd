<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_PersonalProfile_UpdateNickName_Contd" pagetype="new"
	styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="Moduleheaderpanel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="moduleheaderlabel" styleclass="clsFMBModuleLabel"><mba:message key="UserPersonalization.UpdateDetails.NickNameList.Header" /></Label>
</Panel>
<Panel id="module_fav_panel" styleclass="clsFMBFavPanel">
<mba:favorite />
</Panel>
<Panel id="module_help_panel" styleclass="clsFMBHelpPanel">
<mba:Help />
</Panel>
</Panel>
<Panel id="bodyPanel" styleclass="clsFMBBodyPanel">
<Panel id="pnl_custID" styleclass="clsFMBPayeeFormatLabel" >
<Panel id="pnl_custID" styleclass="clsFMBElementStyle2" >
<Label id="lbl_custID" styleclass="clsFMBLabelMedium"> ${valueObject5[position].concatAccountNickNameAccountNum}  </Label></Panel></Panel>
<Panel id="pnl_Nickname" styleclass="clsFMBRowStyle" >
<Panel id="pnllbl_Nickname" styleclass="clsFMBElementStyle1">
<Label id="lbl_Nickname" styleclass="clsFMBLabel"><mba:message
		key="UserPersonalization.UpdateDetails.NickNameLable" /></Label></Panel>
<Panel id="pnl_nicknameInp" styleclass="clsFMBElementStyle2" >
<Input id="NICKNAME" styleclass="clsFMBTextbox" name="NICKNAME" type="text" value="${valueObject5[position].ACCOUNTNICKNAME}"> </Input></Panel></Panel>
<Panel id="pnl_buttons" styleclass="clsFMBButtonSmallPanel">
<Button id="NicknameChangeRq" name="NicknameChangeRq"
	styleclass="clsFMBSingleButton" type="submit">
	<mba:message key="UserPersonalization.SaveButtonLable" />
</Button>
</Panel></Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>