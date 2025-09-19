<%@ include file="AB_IncludeImports.jsp" %>

	<Panel id="HeaderPanel"  styleclass="HeaderPanelStyle">
    		<Image id="AL_logo_left" imagesrc="finacle_logo.png" valign="middle" umeenabled="false"  />
			
			<Image id="logo_pipe" valign="middle" left="200" imagesrc="pipe.png" styleclass="FinacleLogoStyle_pipe" umeenabled="false" />
			
			<Label id="HeaderLabel112" styleclass="AgencyBankingHeader" valign="middle">
				<fmt:message key="Product.Name"/>
			</Label>						
			
			 <Button anchor="AB_LogOut" id="ML_LOGIN_Button" styleclass="LogoutButtonStyle" bgimagesrc="logout.png" halign="right"  valign="middle"  type="button" value="Login" marginright="10">
			 </Button>		
	</Panel>

	<Panel id="welcomePanel" sepspacing="0" styleclass="SubHeaderPanelStyle">
    	
    	<Label id="HeaderLabel112" styleclass="SubHeaderLabel" valign="middle">
	   		<mba:out value="${param.title}"/>
    	</Label>
    	
           <Panel sepspacing="0" layout="horizontal" styleclass="BalanceStyle" halign="right" marginright="150">
				
				<%@ include file="AB_AvailableBalance.jsp"%>
				
        	</Panel>
    
    	<mba:if test="${param.isSubMenu eq 'Y'}">
			<Panel  styleclass="Migration_homepanel" valign="middle" >
	    		<Button anchor="AB_HomePage" type="button" id="ML_HOME_Button" bgimagesrc="home.png" valign="middle" value="AB_Homepage" styleclass="Migration_home">
	    		</Button>
    		</Panel> 
		</mba:if>
				
	</Panel>


		

