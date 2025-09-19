<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtDeRegister_Cmpl" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">
	
	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtDeregisterCmplPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="DeRegisterHeader"  sepspacing="0">
			<fmt:message key="User.Management.De.Register"/>
		</Label>
		
		<Panel id="DeregisterCmplPanel"  sepspacing="0" styleclass="TransactionPanelStyle"  >
			<Panel id="DeReg_BreadCrumb_Step3" styleclass="TransactionPanelStyle_UM_nav">
				<Image id="Headerimage1" styleclass="Migration_U1" halign="left" imagesrc="am_step3_3.png"  umeenabled="false" />
			</Panel>
		
			<Panel halign="center" id="DeregisterCmplHeaderPanel"   sepspacing="0" styleclass="Migration_CR5">

				<Panel sepspacing="10" styleclass="Migration_CR6">
					<Image id="Headerimage1" imagesrc="check32.png" umeenabled="false" styleclass="Completion_Panel"/>
				</Panel>

				<Panel sepspacing="10" styleclass="Migration_CR7">
					<Label id="SuspendCmplMessage" styleclass="Label_Components_Three">
		   				<mbaParams:value key="TRAN_MESSAGE"/>
					</Label>
				</Panel>

			</Panel>

			<!--<Panel  sepspacing="15" halign="center" styleclass="Migration_MP15">
				<Button value="Ok"  id="UM_DeReg_Completion_Button" styleclass="Button_Ok"  type="submit">
					<fmt:message key="Button.OK"/>
				</Button>
			</Panel>

		-->
		<Panel sepspacing="15" left="45%" top="85%">
            	<Button value="Ok" id="UM_DeReg_Completion_Button" styleclass="Button_Ok" type="submit">
            		<fmt:message key="Button.OK"/>
                </Button>
            </Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>