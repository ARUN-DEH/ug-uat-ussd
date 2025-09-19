<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtUnSusp_Cmpl" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">
	
	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtUnSuspendCmplPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="HeaderLabel112" sepspacing="0">
			<fmt:message key="User.Management.Unsuspend"/>
		</Label>
		
		<Panel id="UnSuspendCmplPanel"  sepspacing="0" styleclass="TransactionPanelStyle"  >
			<Panel id="UnSuspend_BreadCrumb_Step3" styleclass="TransactionPanelStyle_UM_nav">
				<Image id="Headerimage1" styleclass="Migration_U1" halign="left" imagesrc="am_step3_3.png"  umeenabled="false" />
			</Panel>
			
			<Panel halign="center" id="UnSuspendCmplHeaderPanel"    sepspacing="0" styleclass="Migration_CR5">

				<Panel sepspacing="10" styleclass="Migration_CR6">
					<Image id="Headerimage1" imagesrc="check32.png" umeenabled="false" styleclass="Completion_Panel"/>
				</Panel>

				<Panel sepspacing="10" styleclass="Migration_CR7">
					<Label id="UnSuspendCmplMessage" styleclass="Label_Components_Three">
		   				<mbaParams:value key="TRAN_MESSAGE"/>
					</Label>
				</Panel>

			</Panel>
			
			<Panel sepspacing="15"  styleclass="Migration_CR9">
				<Button value="Ok"  id="UM_Completion_Button" styleclass="Button_Ok"  type="submit">
					<fmt:message key="Button.OK"/>
				</Button>
			</Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>