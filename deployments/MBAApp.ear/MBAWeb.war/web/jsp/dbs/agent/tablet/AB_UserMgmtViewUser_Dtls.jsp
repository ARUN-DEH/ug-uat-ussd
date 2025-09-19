<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_UserMgmtViewUser_Dtls" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="User.Management"/></mba:set>
	<jsp:include page="AB_Header.jsp" >
           <jsp:param name="title" value="${title}"/>
	</jsp:include>

	<Panel id="UserMgmtViewDetailPanel" styleclass="PanelStyle_UM" sepspacing="0" >

		<Label fontcolor="#2A4756" fontsize="18" id="HeaderLabel112"  valign="top" left="12.5%"  width="100%" sepspacing="0" height="50%">
			<fmt:message key="UserMgmt.View"/>
		</Label>

		<Panel halign="center" id="ViewUserDetailPanel"  top="6%"  sepspacing="0" styleclass="TransactionPanelStyle"  >

			<Panel bgcolor="#CD5637" halign="left" id="LPanel" styleclass="TransactionPanelStyle_sec_nav">
				
			</Panel>
			
			<%@ include file="AB_Error.jsp"%>

			<Panel halign="center" height="70%" vscrollable="true" showscrollbar="true" id="ViewHeaderPanel" layout="vertical" left="5%" top="20%"  sepspacing="0" >
				<Panel  height="15%"  layout="horizontal"  sepspacing="10"  width="100%">
					<Label fontcolor="#FFFFFF" fontsize="17" fontstyle="bold" id="HeaderLabel112" width="50%"  valign="middle">
						<fmt:message key="UserMgmtRegister.Basic.Info"/>
					</Label>
				</Panel>

				<Panel  height="15%"  layout="horizontal"  sepspacing="10"  width="100%">
					<Label fontcolor="#FFFFFF" fontsize="15" fontstyle="normal" id="HeaderLabel112"  width="25%"   valign="middle">
						<fmt:message key="UserManagement.UserID"/>
					</Label>
					<Label fontcolor="#FFFFFF" fontsize="15" fontstyle="normal" id="HeaderLabel112"  width="25%"   valign="middle">
						<mba:out value="${ValueObject2.agentUserId}"/>
					</Label>
				</Panel>

				<Panel  height="15%"  layout="horizontal"  sepspacing="10"  width="100%">
					<Label fontcolor="#FFFFFF" fontsize="15" fontstyle="normal" id="HeaderLabel112"  width="25%"   valign="middle">
						<fmt:message key="UserMgmtRegister.First.Name"/>
					</Label>
					<Label fontcolor="#FFFFFF" fontsize="15" fontstyle="normal" id="HeaderLabel112"  width="25%"   valign="middle">
						<mba:out value="${ValueObject2.firstName}"/>
					</Label>
					<Label fontcolor="#FFFFFF" fontsize="15" fontstyle="normal" id="HeaderLabel112"  width="25%"   valign="middle" >
						<fmt:message key="UserMgmtRegister.Last.Name"/>
					</Label>
					<Label fontcolor="#FFFFFF" fontsize="15" fontstyle="normal" id="HeaderLabel112"  width="25%"  valign="middle" >
						<mba:out value="${ValueObject2.lastName}"/>
					</Label>
				</Panel>

				<Panel  height="15%"  layout="horizontal"  sepspacing="10"  width="100%">
					<Label fontcolor="#FFFFFF" fontsize="15" fontstyle="normal" id="HeaderLabel112"  width="25%"   valign="middle">
						<fmt:message key="UserManagement.Mobile.Number"/>
					</Label>
					<Label fontcolor="#FFFFFF" fontsize="15" fontstyle="normal" id="HeaderLabel112"  width="25%"  valign="middle">
						<mba:out value="${ValueObject2.mobile}"/>
					</Label>
					<Label fontcolor="#FFFFFF" fontsize="15" fontstyle="normal" id="HeaderLabel112"  width="25%"  valign="middle">
						<fmt:message key="UserManagement.EmailId"/>
					</Label>
					<Label fontcolor="#FFFFFF" fontsize="15" fontstyle="normal" id="HeaderLabel112"  width="25%"  valign="middle">
						<mba:out value="${ValueObject2.email}"/>
					</Label>
				</Panel>

				<Panel  height="15%"  layout="horizontal"  sepspacing="10"  width="100%">
					<Label fontcolor="#FFFFFF" fontsize="15" fontstyle="normal" id="HeaderLabel112"  width="25%"   valign="middle">
						<fmt:message key="UserManagement.Identity.Type"/>
					</Label>
					<Label fontcolor="#FFFFFF" fontsize="15" fontstyle="normal" id="HeaderLabel112"  width="25%"   valign="middle">
						<mba:out value="${ValueObject2.identityNo}"/>
					</Label>
					<Label fontcolor="#FFFFFF" fontsize="15" fontstyle="normal" id="HeaderLabel112"  width="25%"   valign="middle">
						<fmt:message key="UserManagement.Identity.Number"/>
					</Label>
					<Label fontcolor="#FFFFFF" fontsize="15" fontstyle="normal" id="HeaderLabel112"  width="25%"   valign="middle">
						<mba:out value="${ValueObject2.identityNo}"/>
					</Label>
				</Panel>

				<Panel  height="15%"  layout="horizontal"  sepspacing="10"  width="100%">
					<Label fontcolor="#FFFFFF" fontsize="15" fontstyle="normal" id="HeaderLabel112"  width="25%"  valign="middle">
						<fmt:message key="UserMgmtRegister.Role.User"/>
					</Label>
					<Label fontcolor="#FFFFFF" fontsize="15" fontstyle="normal" id="HeaderLabel112"  width="25%"   valign="middle">
						<mba:out value="${ValueObject2.role}"/>
					</Label>
				</Panel>

			</Panel>
			
			<Panel  sepspacing="15" width="100%" halign="center" height="50%" top="83%">
				<Button value="Back" bgcolor="#BDBDBD" fontcolor="#B9B9B9" fontsize="17" fontstyle="normal"    id="HeaderLabel112"     left="22%" styleclass="Button_all_cancel"  width="15%" type="submit">
      				<fmt:message key="Button.Back"/>
     			 </Button>
				<Button value="Continue" left="42%" id="HeaderLabel112" styleclass="Button_all" width="15%" type="submit">
      				<fmt:message key="Button.Continue"/>
				</Button>
				<Button value="Cancel" bgcolor="#BDBDBD" fontcolor="#B9B9B9" fontsize="17" fontstyle="normal" id="HeaderLabel112" left="62%" styleclass="Button_all_cancel"  width="15%" type="submit">
      				<fmt:message key="Button.Cancel"/>
      			</Button>         
			</Panel>
			
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>