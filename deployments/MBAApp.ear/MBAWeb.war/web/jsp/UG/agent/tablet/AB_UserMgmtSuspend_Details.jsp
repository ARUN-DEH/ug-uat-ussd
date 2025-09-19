<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtSuspend_Details" layout="vertical" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
		<jsp:param name="isSubMenu" value="N"/>
	</jsp:include>

	<Panel id="UserMgmtSuspendDetailPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="SuspendHeaderLabel2"  sepspacing="0">
			<fmt:message key="User.Management.Suspend"/>
		</Label>

		<Panel id="SuspendUserDetailPanel"  sepspacing="0" styleclass="TransactionPanelStyle"  >
			
			<Panel id="Suspend_BreadCrumb_Step1" styleclass="TransactionPanelStyle_UM_nav">
				<Image id="Headerimage1" styleclass="Migration_U1" halign="left" imagesrc="am_step3_1.png"  umeenabled="false" />
			</Panel>
			
			<%@ include file="AB_Error.jsp"%>

			<Panel halign="center" id="SuspendHeaderPanel"  vscrollable="true" showscrollbar="true" sepspacing="0"  styleclass="Migration_U3">
				<%@ include file="AB_UserMgmt_Dtls.jsp"%>
			</Panel>
			
			<Input type="text" value="SUSPEND"  id="TYPE" hidden="1"/>

			<Panel layout="horizontal" id="Button_Panel" styleclass="Migration_U4" sepspacing="12"  >
				<Button value="Back" styleclass="Button_All" id="SuspendBackButton" type="submit">
					<fmt:message key="Button.Back"/>
				</Button>
				<Button value="Continue" id="SuspendContinueButton" styleclass="Button_All" type="submit">
					<fmt:message key="Button.Continue"/>
				</Button>
				<Button value="Cancel" id="SuspendCancelButton" styleclass="Button_Cancel" type="submit">
					<fmt:message key="Button.Cancel"/>
				</Button>         
			</Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>