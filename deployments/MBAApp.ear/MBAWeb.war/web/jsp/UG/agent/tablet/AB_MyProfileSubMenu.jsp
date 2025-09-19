<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_MyProfileSubMenu" layout="vertical" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png" >

	<mba:set var="title"><fmt:message key="HomePage.My.Profile"/></mba:set>
		<jsp:include page="AB_Header.jsp" >
            <jsp:param name="title" value="${title}"/>
            <jsp:param name="isSubMenu" value="Y" />
		</jsp:include>
		
		<Panel  id="LoginPanel" top="40%" left="14%"  width="80%" >
		
			<mba:set var="left" value="0"></mba:set>
			<mba:set var="top" value="0"></mba:set>
			<mba:set var="topCount" value="0"></mba:set>
			
				<mba:if test='${topCount eq "3"}'>
					<mba:set var="topCount" value="0"></mba:set>
					<mba:set var="top" value="${topPos+185}"></mba:set>
					<mba:set var="left" value="0"></mba:set>
				</mba:if>
				
					<Panel  sepspacing="0" left="${left}%" top="${top}" width="302" height="180" bgcolor="#E6E6E6">
               			<Button anchor="AB_MyProfileChangeMPin"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle_Myprofile" type="button" value="mypin">
						</Button>
               			<Label id="HeaderLabel112" styleclass="PanelLabelPB">
				 	  		<fmt:message key="MyProfile.Change.My.Pin"/>
               			</Label>
               			<Label id="HeaderLabel112" styleclass="PanelLabel_PB">
			     	   		<fmt:message key="MyProfile.Change.My.Pin.Sub"/>
               			</Label>
               			<Image id="Headerimage1" imagesrc="change_my_pin.png" umeenabled="false"  styleclass="Panel_logo"/>
            		</Panel>
            		<mba:set var="left" value="${left+307}"></mba:set>
		  			<mba:set var="topCount" value="${topCount+1}"></mba:set>
				
			
			

				<mba:if test='${topCount eq "3"}'>
					<mba:set var="topCount" value="0"></mba:set>
					<mba:set var="top" value="${topPos+185}"></mba:set>
					<mba:set var="left" value="0"></mba:set>
				</mba:if>
				
					<Panel sepspacing="0" left="${left}" top="${top}" width="302" height="180" bgcolor="#E6E6E6">
                     	<Button anchor="AB_MyProfile_ViewMyProfile"  id="ML_LOGIN_Button" styleclass="BlockButtonStyle_Myprofile" type="button" value="account">
	          		 	</Button>
                     	<Label id="HeaderLabel112" styleclass="PanelLabelPB">
					       <fmt:message key="MyProfile.View.My.Profile"/>
                      	</Label>
                     	<Label id="HeaderLabel112" styleclass="PanelLabel_PB">
							<fmt:message key="MyProfile.View.My.Profile.Sub"/>
                     	</Label>
                     	<Image id="Headerimage1" imagesrc="agent_mgmt_view.png" umeenabled="false"  styleclass="Panel_logo"/>
            		</Panel>
            		<mba:set var="left" value="${left+307}"></mba:set>
		  			<mba:set var="topCount" value="${topCount+1}"></mba:set>
				
		</Panel>
		
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>
</Viewcontainer>
