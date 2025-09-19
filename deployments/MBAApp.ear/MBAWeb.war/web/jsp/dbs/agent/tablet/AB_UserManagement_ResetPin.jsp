<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserManagement_ResetPin" layout="vertical" stylesheet="AB_android_tablet_styles">
	<Panel id="MainPanel" layout="vertical" styleclass="MainPanelStyle">

		<mba:set var="title"><fmt:message key="User.Management"/></mba:set>
		<jsp:include page="AB_Header.jsp" >
	           <jsp:param name="title" value="${title}"/>
		</jsp:include>	
	
		<Panel layout="horizontal" styleclass="SubHeaderPanelStyle1111">
			<Label fontcolor="#2A4756" fontsize="18" id="HeaderLabel112" left="1%" valign="middle">
					<fmt:message key="UserMgmt.ResetPin"/>
		    </Label>
		</Panel>
	 		
		<Panel halign="center" id="LoginPanel" layout="vertical" sepspacing="2" styleclass="TransactionPanelStyle">
			<Panel bgcolor="#686F78" halign="center" id="LPanel" layout="horizontal" styleclass="TransactionPanelStyle_user_mgmt">
					<Label id="HeaderLabel112" fontcolor="#FFFFFF" fontsize="17" fontstyle="normal" left="5%"  valign="middle">
					<fmt:message key="UserManagement.Searchusers"/>
	               </Label>
			</Panel>
	
			<%@ include file="AB_UserMgmt_Search.jsp"%>
	
			<Panel halign="center" layout="Vertical" styleclass="UsrMgmt_PanelStyle2" height="20%" top="55%" width="100%">
				<Panel  styleclass="search_result_panel" layout="horizontal">
					<Label id="HeaderLabel112" valign="middle" styleclass="UsrMgmt_Lbl" fontstyle="bold" left="5%" top="10%">
						<fmt:message key="UserManagement.User.List"/>
					</Label>
				</Panel>
			</Panel>
	
			<Panel halign="center" layout="Vertical" styleclass="UsrMgmt_PanelStyle1" height="20%" top="60%" width="100%">
				<Panel  styleclass="search_result_panel" layout="horizontal">
					<Label id="HeaderLabel112" valign="middle" styleclass="UsrMgmt_HeadingLbl" fontcolor="#000000" fontstyle="bold" left="5%" top="10%">
						<fmt:message key="UserManagement.UserID"/>
					</Label>
					<Label id="HeaderLabel112" valign="middle" styleclass="UsrMgmt_HeadingLbl" fontcolor="#000000" fontstyle="bold" left="22%" top="10%">
						<fmt:message key="UserManagement.FirstName"/>
					</Label>
					<Label id="HeaderLabel112" valign="middle" styleclass="UsrMgmt_HeadingLbl" fontcolor="#000000" fontstyle="bold" left="39%" top="10%">
						<fmt:message key="UserManagement.LastName"/>
					</Label>
					<Label id="HeaderLabel112" valign="middle" styleclass="UsrMgmt_HeadingLbl" fontcolor="#000000" fontstyle="bold" left="54%" top="10%">
						<fmt:message key="UserManagement.MobileNo"/>
					</Label>
					<Label id="HeaderLabel112" valign="middle" styleclass="UsrMgmt_HeadingLbl" fontcolor="#000000" fontstyle="bold" left="72%" top="10%">
						<fmt:message key="UserManagement.Role"/>
					</Label>
				</Panel>
			</Panel>
	
			<Panel halign="center" layout="Vertical" vscrollable="true" styleclass="UsrMgmt_PanelStyle3" top="65%" width="99%">
				<mba:set var="classStr" value="0"/> 
	
				<mba:forEach items="${ValueObject1}" var="users">
					<mba:if test= '${classStr % 2 == 0 }'>
						<mba:set var="bgcolor" value="#2D2D2D"/>		
					</mba:if>
					<mba:if test= '${classStr % 2 == 1}'>
						<mba:set var="bgcolor" value="#878787"/>		
					</mba:if>
	
					<Panel layout="horizontal" styleclass="UsrMgmt_PanelStyle4" bgcolor="${bgcolor}" width="100%">
		        			<Label id="HeaderLabel112" valign="middle"  styleclass="UsrMgmt_Lbl4" left="5%">
								<mba:out value="${users.userId}"/>
				            </Label>
				       		<Label id="HeaderLabel112" valign="middle"  styleclass="UsrMgmt_Lbl4" left="23%">
								<mba:out value="${users.firstName}"/>
				            </Label>
				            <Label id="HeaderLabel112" valign="middle"  styleclass="UsrMgmt_Lbl4" left="40%">
								<mba:out value="${users.lastName}"/>
							</Label>
							<Label id="HeaderLabel112" valign="middle"  styleclass="UsrMgmt_Lbl4" left="55%">
								<mba:out value="${users.mobile}"/>
							</Label>
							<Label id="HeaderLabel112" valign="middle"  styleclass="UsrMgmt_Lbl4" left="70%">
								<mba:out value="${users.role}"/>
							</Label>
							<Panel halign="center" height="7%" layout="horizontal" sepspacing="15" width="100%" >
								<Button value="CancelRq"  id="HeaderLabel112" left="84%" styleclass="UsrMgmt_ButtonCancel"  width="15%" type="submit">
									<fmt:message key="UserManagement.ResetPin"/>
								</Button>
							</Panel>
					</Panel>
				  	<mba:set var="classStr" value="${classStr+1}" />     
				</mba:forEach>	
			 </Panel>
	
			<Panel halign="center" height="7%" layout="horizontal" sepspacing="35" width="100%" >
				<Button value="CancelRq"  id="HeaderLabel112" left="42%" styleclass="UsrMgmt_ButtonCancel"  width="15%" type="submit">
					<fmt:message key="Button.Cancel"/>
				</Button>
			</Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>	
</Viewcontainer>