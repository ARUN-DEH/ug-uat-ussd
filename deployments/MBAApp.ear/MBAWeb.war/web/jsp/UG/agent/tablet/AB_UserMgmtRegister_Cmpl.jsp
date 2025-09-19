<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtRegister_Cmpl" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">
	
	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
		<jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtRegisterCmplPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label styleclass="HeaderLabel" id="UM_Reg_cmpl_Label"  sepspacing="0" >
			<fmt:message key="User.Management.Register"/>
		</Label>
		
		<Panel id="RegisterCmplPanel" sepspacing="0" styleclass="TransactionPanelStyle"  >
			<Panel id="Register_BreadCrumb_Step5" styleclass="TransactionPanelStyle_UM_nav">
				<mba:choose>
					<mba:when test="${DEVICE_ENABLED ne 'N'}">
						<Image id="Headerimage1" top="3%" halign="left" imagesrc="am_step5_5.png"  umeenabled="false" />
					</mba:when>
					<mba:otherwise>
						<Image id="Headerimage1" top="3%" left="8%" halign="left" imagesrc="am_step4_4.png"  umeenabled="false" />
					</mba:otherwise>
				</mba:choose>
			</Panel>
			
			<Panel halign="center" id="RegisterCmplHeaderPanel"  top="120"  sepspacing="0" styleclass="form_details">

				<Panel sepspacing="10" top="8%" left="6%">
					<Image id="Headerimage1" imagesrc="check32.png" umeenabled="false" styleclass="Completion_Panel"/>
				</Panel>

				<Panel sepspacing="10" top="9%" left="15%">
					<Label id="CmplMessageLabel" styleclass="Label_Components_Three">
		   				<mbaParams:value key="TRAN_MESSAGE"/>
					</Label>
				</Panel>

			</Panel>
			
			<%-- <Panel halign="center" height="65%" vscrollable="true" showscrollbar="true" id="DeregisterCmplHeaderPanel" layout="vertical" top="23%"  sepspacing="0" >
				<Panel  height="15%"    sepspacing="10" >
					<Label styleclass="Label_Components_UM2" textalignment="left" id="CmplMessageLabel"  width="70%" left="5%">
						<mbaParams:value key="TRAN_MESSAGE"/>
					</Label>          
				</Panel>
			</Panel> --%>

			<Panel sepspacing="15"  left="45%"  top="87%">
				<Button value="Ok"  id="UM_Completion_Button" styleclass="Button_Ok"  type="submit">
					<fmt:message key="Button.OK"/>
				</Button>
			</Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>