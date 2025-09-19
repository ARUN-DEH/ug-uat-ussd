<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtReset_Cmpl" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">
	
	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtResetPinCmplPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="HeaderLabel112" sepspacing="0">
			<fmt:message key="User.Management.ResetPin"/>
		</Label>
		
		<Panel  id="DeregisterCmplPanel"   sepspacing="0" styleclass="TransactionPanelStyle"  >
			<Panel id="ResetPin_BreadCrumb_Step2" styleclass="TransactionPanelStyle_UM_nav">
				<Image id="Headerimage1" top="3%" left="28%" halign="left" imagesrc="am_step2_2.png"  umeenabled="false" />
			</Panel>

			<Panel halign="center" id="ResetPinCmplHeaderPanel"  top="120"  sepspacing="0" styleclass="form_details">

				<Panel sepspacing="10" top="8%" left="6%">
					<Image id="Headerimage1" imagesrc="check32.png" umeenabled="false" styleclass="Completion_Panel"/>
				</Panel>

				<Panel sepspacing="10" top="9%" left="15%">
					<Label id="ResetCmplMessageLabel" styleclass="Label_Components_Three">
		   				<mbaParams:value key="TRAN_MESSAGE"/>
					</Label>
				</Panel>

			</Panel>

			<Panel sepspacing="15"  left="45%"  top="85%">
				<Button value="Ok"  id="UM_Reset_Completion_Button" styleclass="Button_Ok"  type="submit">
					<fmt:message key="Button.OK"/>
				</Button>
			</Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>