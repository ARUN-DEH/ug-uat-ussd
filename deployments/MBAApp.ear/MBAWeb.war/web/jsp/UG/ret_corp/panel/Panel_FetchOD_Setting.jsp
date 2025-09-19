<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_FetchOD_Setting" pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="pnl_master" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"
	widget-id="LoggedInHeaderWidget_prathamesh_r"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Label.OverDraftSetting" /></Label>
</Panel>
<Panel id="pnl_fav" styleclass="clsFMBFavPanel">
<mba:favorite />
</Panel>
<Panel id="pnl_help" styleclass="clsFMBHelpPanel">
<mba:Help />
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">

<Panel id="holdingenqdtlspanel" styleclass="clsFMBoverallTablepanel">
<Panel id="pnl_btn1" list="billlist2" styleclass="clsFMBListPanel"  width="100%">
<Panel id="pnl_inagelabel2" styleclass="clsFMBTableHeader33pc"  width="30%" bgcolor="#025b8e" height="65%">
<Label id="lbl_beneficiaryName1" styleclass="clsFMBTableHeaderLabel"  marginleft="1%" width="100%"   height="100%"><mba:message key="DepAcDet.ActNbrLbl" /></Label>
</Panel>

<Panel id="pnl_inagelabel2" styleclass="clsFMBTableHeader33pc"   width="30%" bgcolor="#025b8e" height="65%">
<Label id="lbl_beneficiaryName1" styleclass="clsFMBTableHeaderLabel"  left="5%"  height="100%"><mba:message key="ServiceRequests.DebitCard.ManageOverdraft.OverDraftAmount" /></Label>
</Panel>

<Panel id="pnl_inagelabel2" styleclass="clsFMBTableHeader33pc"  right="10%" width="30%" bgcolor="#025b8e" height="65%">
<Label id="lbl_beneficiaryName1" styleclass="clsFMBTableHeaderLabel"   height="100%"><mba:message key="ServiceRequests.DebitCard.ManageOverdraft.OverdraftStatus" /></Label>
</Panel>

</Panel>



<mba:forEach items="${OVERDRAFTMAP}" var="variable" varStatus="position">

<Panel id="Seg1_Panel" styleclass="clsFMBTable" >

<Panel id="pnl_inagelabel2" styleclass="clsFMBTabledata33pc" >
<Label id="lbl_beneficiaryName1" styleclass="clsFMBTabledataLabel" ><mba:out value="${variable.key}" entity="ACCOUNTID"/></Label>
</Panel>





<Panel id="pnl_inagelabel2" styleclass="clsFMBTabledata33pc" >
<Label id="lbl_beneficiaryName1" styleclass="clsFMBTabledataLabel"  >${cfn:split(variable.value,'|')[0]}</Label>
</Panel>





<Panel id="pnl_inagelabel2" styleclass="clsFMBTabledata33pc" >
<mba:if test="${cfn:split(variable.value,'|')[1] == 'Y'}">
<Input id="TxnType_overdraft${position.index}" name="TxnType_overdraft${position.index}" styleclass="clsFMBCheckbox_OD" type="checkbox" value="Y" width="50%" valign="middle"  checked="1"></Input>
</mba:if>
<mba:if test="${cfn:split(variable.value,'|')[1] == 'N'}">
<Input id="TxnType_overdraft${position.index}" name="TxnType_overdraft${position.index}" styleclass="clsFMBCheckbox_OD" type="checkbox"   width="50%" valign="middle"  ></Input>
</mba:if>
</Panel>



</Panel>
</mba:forEach>
</Panel>
<Panel id="pnl_beneficiarychkbox" styleclass="clsFMBCheckBoxPanel">
<Input  id="CHECK_TERMS" name="CHECK_TERMS" value="Y"
	styleclass="clsFMBCheckbox" type="checkbox"  width="5%" ></Input>
<Label id="lbl_checkbox" styleclass="clsFMBLabel" fontsize="10" width="90%"><mba:message
		key="ServiceRequests.DebitCard.ManageOverdraft.NoteYes" /></Label>

</Panel>


<Panel id="button_panel" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Button anchor="Panel_ServiceRqs" id="ButtonCancel" name="ButtonCancel"	styleclass="clsFMBButtonCancel" type="button">
	<mba:message key="Panel.Button.Cancel" />
</Button>
<Button id="changeODSetting" name="changeODSetting"	styleclass="clsFMBContinueButton" type="submit">
	<mba:message key="Panel.Button.Continue" />
</Button>
</Panel>
</Panel>
</Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" />
</SessKey>
<mba:mbparam />
</Viewcontainer>