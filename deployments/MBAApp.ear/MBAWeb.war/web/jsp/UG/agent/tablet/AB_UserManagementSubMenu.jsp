<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserManagementSubMenu" layout="vertical" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png" >

	<mba:set var="title"><fmt:message key="HomePage.Agent.Management"/></mba:set>
		<jsp:include page="AB_Header.jsp" >
            <jsp:param name="title" value="${title}"/>
            <jsp:param name="isSubMenu" value="Y" />
		</jsp:include>
		
		<%@ include file="AB_Error.jsp"%>
		<Panel id="LoginPanel" halign="center" styleclass="Migration_Agentmgmt">

				<mba:set var="checkMenu"><mbaParams:menuIdValue menuid="UM-REG"/></mba:set>
	            <mba:set var="checkMenu1"><mbaParams:menuIdValue menuid="UM-View"/></mba:set>
	            <mba:set var="checkMenu2"><mbaParams:menuIdValue menuid="UM-EDIT"/></mba:set>
	            <mba:set var="checkMenu3"><mbaParams:menuIdValue menuid="UM-SUSP"/></mba:set>
	            <mba:set var="checkMenu4"><mbaParams:menuIdValue menuid="UM-UNLOCK"/></mba:set>
	            <mba:set var="checkMenu5"><mbaParams:menuIdValue menuid="UM-UNSUSP"/></mba:set>
	            <mba:set var="checkMenu6"><mbaParams:menuIdValue menuid="UM-DEREG"/></mba:set>
	            <mba:set var="checkMenu7"><mbaParams:menuIdValue menuid="UM-RESPIN"/></mba:set>
	            				
				<mba:set var="leftPos" value="0"></mba:set>
	            <mba:set var="topPos" value="0"></mba:set>
	            <mba:set var="topCount" value="0"></mba:set>
				
				<mba:if test='${checkMenu eq "1"}'>
					<mba:menuAccess menuid="UM-REG">
						<mba:if test='${topCount eq "4"}'>
	                   		<mba:set var="topCount" value="0"></mba:set>
	                   		<mba:set var="topPos" value="${topPos+152}"></mba:set>
	                   		<mba:set var="leftPos" value="0"></mba:set>
	                   </mba:if>
						<Panel sepspacing="0" width="302" styleclass="PanelStyle_1" top="${topPos}" left="${leftPos}">
							<Button anchor="AB_UserManagement_Register" id="ML_LOGIN_Button" styleclass="BlockButtonStyle_agentmgmt" type="button" value="register"> </Button>
							<Label id="HeaderLabel112" styleclass="PanelLabel">
								<fmt:message key="User.Management.Register"/>
							</Label>
							<Label id="HeaderLabel112" styleclass="PanelLabel_1">
								<fmt:message key="User.Management.Register.Sub"/>
							</Label>
							<Image id="Headerimage1" imagesrc="agent_mgmt_register.png" umeenabled="false"  styleclass="Panel_logo"/>
						</Panel>
						<mba:set var="leftPos" value="${leftPos+306}"></mba:set>
		            	<mba:set var="topCount" value="${topCount+1}"></mba:set>
					</mba:menuAccess>
				</mba:if>
	
				<mba:if test='${checkMenu1 eq "1"}'>
					<mba:menuAccess menuid="UM-View">
						<mba:if test='${topCount eq "4"}'>
							<mba:set var="topCount" value="0"></mba:set>
							<mba:set var="topPos" value="${topPos+152}"></mba:set>
							<mba:set var="leftPos" value="0"></mba:set>
			            </mba:if>
						<Panel sepspacing="0" height="32.5%"  width="302"  styleclass="PanelStyle_2" top="${topPos}" left="${leftPos}">
							<Button anchor="AB_UserMgmtViewUser" id="ML_LOGIN_Button" styleclass="BlockButtonStyle_agentmgmt" type="button" value="view"> </Button>
							<Label id="HeaderLabel112" styleclass="PanelLabel">
								<fmt:message key="User.Management.View"/>
							</Label>
							<Label id="HeaderLabel112" styleclass="PanelLabel_1">
								<fmt:message key="User.Management.View.Sub"/>
							</Label>	        
							<Image id="Headerimage1" imagesrc="agent_mgmt_view.png" umeenabled="false"  styleclass="Panel_logo"/>
						</Panel>
						<mba:set var="leftPos" value="${leftPos+306}"></mba:set>
						<mba:set var="topCount" value="${topCount+1}"></mba:set>
					</mba:menuAccess>
				</mba:if>
					
				<mba:if test='${checkMenu2 eq "1"}'>
					<mba:menuAccess menuid="UM-EDIT">
						<mba:if test='${topCount eq "4"}'>
							<mba:set var="topCount" value="0"></mba:set>
							<mba:set var="topPos" value="${topPos+152}"></mba:set>
							<mba:set var="leftPos" value="0"></mba:set>
				       </mba:if>
						<Panel   width="302" sepspacing="0"  styleclass="PanelStyle_3" top="${topPos}" left="${leftPos}">
							<Button anchor="AB_UserManagement_Modify"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle_agentmgmt" type="button" value="modify"> </Button>
							<Label id="HeaderLabel112" styleclass="PanelLabel">
								<fmt:message key="User.Management.Modify"/>
							</Label>
							<Label id="HeaderLabel112" styleclass="PanelLabel_1">
								<fmt:message key="User.Management.Modify.Sub"/>
							</Label>
							<Image id="Headerimage1" imagesrc="agent_mgmt_modify.png" umeenabled="false"  styleclass="Panel_logo"/> 
						</Panel>
						<mba:set var="leftPos" value="${leftPos+306}"></mba:set>
		              	<mba:set var="topCount" value="${topCount+1}"></mba:set>
					</mba:menuAccess>
				</mba:if>
					
				<mba:if test='${checkMenu3 eq "1"}'>
					<mba:menuAccess menuid="UM-SUSP">
						<mba:if test='${topCount eq "4"}'>
							<mba:set var="topPos" value="${topPos+152}"></mba:set>
							<mba:set var="topCount" value="0"></mba:set>
							<mba:set var="leftPos" value="0"></mba:set>
				      	</mba:if>
						<Panel   width="302" sepspacing="0"  styleclass="PanelStyle_4" top="${topPos}" left="${leftPos}">
							<Button anchor="AB_UserManagement_Suspend"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle_agentmgmt" type="button" value="suspend"> </Button>
							<Label id="HeaderLabel112" styleclass="PanelLabel">
								<fmt:message key="User.Management.Suspend"/>
							</Label>
							<Label id="HeaderLabel112" styleclass="PanelLabel_1">
								<fmt:message key="User.Management.Suspend.Sub"/>
							</Label>
							<Image id="Headerimage1" imagesrc="agent_mgmt_suspend.png" umeenabled="false"  styleclass="Panel_logo"/> 
						</Panel>
						<mba:set var="leftPos" value="${leftPos+306}"></mba:set>
		            	<mba:set var="topCount" value="${topCount+1}"></mba:set>
					</mba:menuAccess>
				</mba:if>
					
	

				
				<mba:if test='${checkMenu4 eq "1"}'>
					<mba:menuAccess menuid="UM-UNLOCK">
						<mba:if test='${topCount eq "4"}'>
							<mba:set var="topPos" value="${topPos+152}"></mba:set>
							<mba:set var="topCount" value="0"></mba:set>
							<mba:set var="leftPos" value="0"></mba:set>
						</mba:if>
						<Panel   width="302"  sepspacing="0" styleclass="PanelStyle_5" top="${topPos}" left="${leftPos}">
							<Button anchor="AB_UserManagement_Unlock"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle_agentmgmt" type="button" value="unlock"> </Button>
							<Label id="HeaderLabel112" styleclass="PanelLabel">
								<fmt:message key="User.Management.Unlock"/>
							</Label>
							<Label id="HeaderLabel112" styleclass="PanelLabel_1">
								<fmt:message key="User.Management.Unlock.Sub"/>
							</Label>	           
							<Image id="Headerimage1" imagesrc="agent_mgmt_unlock.png" umeenabled="false"  styleclass="Panel_logo"/>
						</Panel>
						<mba:set var="leftPos" value="${leftPos+306}"></mba:set>
		              	<mba:set var="topCount" value="${topCount+1}"></mba:set>
					</mba:menuAccess>
				</mba:if>
					
				
				<mba:if test='${checkMenu5 eq "1"}'>
					<mba:menuAccess menuid="UM-UNSUSP">
						<mba:if test='${topCount eq "4"}'>
							<mba:set var="topPos" value="${topPos+152}"></mba:set>
	                		<mba:set var="topCount" value="0"></mba:set>
	                		<mba:set var="leftPos" value="0"></mba:set>
						</mba:if>
						<Panel   sepspacing="0" width="302"  styleclass="PanelStyle_6" top="${topPos}" left="${leftPos}">
							<Button anchor="AB_UnSuspend"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle_agentmgmt" type="button" value="unsuspend"> </Button>
							<Label id="HeaderLabel112" styleclass="PanelLabel">
							<fmt:message key="User.Management.Unsuspend"/>
							</Label>
							<Label id="HeaderLabel112" styleclass="PanelLabel_1">
								<fmt:message key="User.Management.Unsuspend.Sub"/>
							</Label>	        
							<Image id="Headerimage1" imagesrc="agent_mgmt_unsuspend.png" umeenabled="false"  styleclass="Panel_logo"/>
						</Panel>
						<mba:set var="leftPos" value="${leftPos+306}"></mba:set>
						<mba:set var="topCount" value="${topCount+1}"></mba:set>
					</mba:menuAccess>
				</mba:if>
					
				<mba:if test='${checkMenu6 eq "1"}'>
					<mba:menuAccess menuid="UM-DEREG">
						<mba:if test='${topCount eq "4"}'>
							<mba:set var="topPos" value="${topPos+152}"></mba:set>
							<mba:set var="topCount" value="0"></mba:set>
							<mba:set var="leftPos" value="0"></mba:set>
						</mba:if>
						<Panel   sepspacing="0" width="302"  styleclass="PanelStyle_7" top="${topPos}" left="${leftPos}">
							<Button anchor="AB_UserManagement_DeRegister"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle_agentmgmt" type="button" value="deregister"> </Button>
							<Label id="HeaderLabel112" styleclass="PanelLabel">
								<fmt:message key="User.Management.De.Register"/>
							</Label>
							<Label id="HeaderLabel112" styleclass="PanelLabel_1">
								<fmt:message key="User.Management.De.Register.Sub"/>
							</Label>
							<Image id="Headerimage1" imagesrc="agent_mgmt_deregister.png" umeenabled="false"  styleclass="Panel_logo"/> 
						</Panel>
						<mba:set var="leftPos" value="${leftPos+306}"></mba:set>
						<mba:set var="topCount" value="${topCount+1}"></mba:set>
					</mba:menuAccess>
				</mba:if>
					
				<mba:if test='${checkMenu7 eq "1"}'>
					<mba:menuAccess menuid="UM-RESPIN">
						<mba:if test='${topCount eq "4"}'>
							<mba:set var="topPos" value="${topPos+152}"></mba:set>
							<mba:set var="topCount" value="0"></mba:set>
							<mba:set var="leftPos" value="0"></mba:set>
						</mba:if>
						<Panel    sepspacing="0" width="302"  styleclass="PanelStyle_8" top="${topPos}" left="${leftPos}">
							<Button anchor="AB_UserManagement_ResetPin" id="ML_LOGIN_Button" styleclass="BlockButtonStyle_agentmgmt" type="button" value="resetpin"> </Button>
							<Label id="HeaderLabel112" styleclass="PanelLabel">
								<fmt:message key="User.Management.ResetPin"/>
							</Label>
							<Label id="HeaderLabel112" styleclass="PanelLabel_1">
								<fmt:message key="User.Management.ResetPin.Sub"/>
							</Label>
							<Image id="Headerimage1" imagesrc="agent_mgmt_reset_pin.png" umeenabled="false"  styleclass="Panel_logo"/> 
						</Panel>
						<mba:set var="leftPos" value="${leftPos+306}"></mba:set>
						<mba:set var="topCount" value="${topCount+1}"></mba:set>
					</mba:menuAccess>
				</mba:if>
	
		</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>