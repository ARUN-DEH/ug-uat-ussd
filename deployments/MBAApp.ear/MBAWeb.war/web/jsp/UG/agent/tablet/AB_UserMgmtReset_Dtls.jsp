<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtReset_Dtls" layout="vertical" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtResetPinDetailPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="ManagementResetPinLabel1"  sepspacing="0">
			<fmt:message key="User.Management.ResetPin"/>
		</Label>

		<Panel id="ResetPinUserDetailPanel"  sepspacing="0" styleclass="TransactionPanelStyle"  >

			<Panel id="ResetPin_BreadCrumb_Step1" styleclass="TransactionPanelStyle_UM_nav">
				<Image id="Headerimage1" top="3%" left="28%" halign="left" imagesrc="am_step2_1.png"  umeenabled="false" />
			</Panel>
			
			<%@ include file="AB_Error.jsp"%>

			<Panel halign="center" id="ResetPinHeaderPanel"  height="100%" vscrollable="true" showscrollbar="true" sepspacing="0" top="21%" left="5%" styleclass="form_details_useragent">
				<%@ include file="AB_UserMgmt_Dtls.jsp"%>
			</Panel>

			<Panel layout="horizontal" id="Button_Panel" left="28%" top="85%"  sepspacing="12"  >
				<Button value="Back"   styleclass="Button_All"  id="HeaderLabel112"  type="submit">
					<fmt:message key="Button.Back"/>
				</Button>
				<Button value="Continue"  id="HeaderLabel112" styleclass="Button_All"   type="submit">
					<fmt:message key="Button.ResetPin"/>
				</Button>
				<Button value="Cancel"  id="HeaderLabel112" styleclass="Button_Cancel"  type="submit">
					<fmt:message key="Button.Cancel"/>
				</Button>         
			</Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>