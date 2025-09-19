<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtSuspend_Cmpl" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">
	
	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtSuspendCmplPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="SuspendHeaderLabel2"  sepspacing="0" >
			<fmt:message key="User.Management.Suspend"/>
		</Label>
		
		<Panel  id="SuspendCmplPanel"  sepspacing="0" styleclass="TransactionPanelStyle"  >
			<Panel id="Suspend_BreadCrumb_Step3" styleclass="TransactionPanelStyle_UM_nav">
				<Image id="Headerimage1" top="3%" left="12%" halign="left" imagesrc="am_step3_3.png"  umeenabled="false" />
			</Panel>

			<Panel halign="center" id="SuspendCmplHeaderPanel"  top="120"  sepspacing="0" styleclass="form_details">

				<Panel sepspacing="10" top="8%" left="6%">
					<Image id="Headerimage1" imagesrc="check32.png" umeenabled="false" styleclass="Completion_Panel"/>
				</Panel>

				<Panel sepspacing="10" top="9%" left="15%">
					<Label id="SuspendCmplMessageLabel" styleclass="Label_Components_Three">
		   				<mbaParams:value key="TRAN_MESSAGE"/>
					</Label>
				</Panel>

			</Panel>
			<Panel sepspacing="15"  left="45%"  top="85%">
				<Button value="Ok"  id="UM_Suspend_Completion_Button" styleclass="Button_Ok"  type="submit">
					<fmt:message key="Button.OK"/>
				</Button>
			</Panel>
			
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>