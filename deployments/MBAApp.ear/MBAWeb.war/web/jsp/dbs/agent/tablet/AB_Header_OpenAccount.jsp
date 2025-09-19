<%@ taglib prefix="mba"  uri="/mba.tld"%>
<Panel height="100%" layout="vertical" left="0" sepSpacing="0" top="0%" width="100%">
	       		<Image id="Headerimage1" imageSrc="background_db.png" styleClass="FinacleLogoStyle_background" umeenable="false" />
             </Panel>
	       	 <Panel id="HeaderPanel" layout="Horizontal" styleClass="HeaderPanelStyle">     
                       <Image id="Headerimage1" imageSrc="naappicon.png" styleClass="FinacleLogoStyle" umeenable="false" valign="middle" />
                       <Label id="HeaderLabel112" styleClass="FinacleHeader" valign="middle">
                          <fmt:message key="Bank.Name"/>
                       </Label>
                       <Image id="Headerimage1" imageSrc="pipe.png" styleClass="FinacleLogoStyle_pipe" umeenable="false" />
                       <Label id="HeaderLabel112" styleClass="AgencyBankingHeader">
				           <fmt:message key="Product.Name"/>
                       </Label>               
                       <Image id="Headerimage1" imageSrc="logout_button.png" styleClass="FinacleLogoStyle_logout" umeenable="false" valign="middle" /> 
                       <Button anchor="AB_Logoff" id="ML_LOGIN_Button" styleClass="LogoutButtonStyle" type="button" valign="middle" value="Login"> 
			           </Button>
                       <Label id="HeaderLabel112" styleClass="logout_label" valign="middle">
				           <fmt:message key="Logout"/>
                       </Label>
                       <Image id="Headerimage1" imageSrc="logout_button.png" styleClass="FinacleLogoStyle_logout" umeenable="false" valign="middle" />
       		</Panel>		
		    <Panel id="HeaderPanel" layout="Horizontal" styleClass="SubHeaderPanelStyle">
			     <Label id="HeaderLabel112" styleClass="SubHeaderLabel" valign="middle">
             		 <fmt:message key="OpenAccount.Account.Opening"/>
                 </Label>            
            	 <Button anchor="AB_shift" id="ML_LOGIN_Button" styleClass="CloseShiftButtonStyle" type="button" valign="middle" value="Home">
				 </Button> 
                 <Label id="HeaderLabel112" styleClass="close_shift_label" valign="middle">
				     <fmt:message key="Shift"/>
                 </Label>
                 <Image id="Headerimage1" imageSrc="close_shift.png" styleClass="FinacleLogoStyle_close_shift" umeenable="false" valign="middle" />
            </Panel>
			<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle111">
	             <Label fontColor="#FFFFFF" fontSize="17" halign="center" id="HeaderLabel112" left="1%" valign="middle">
				   	<fmt:message key="Available.Balance"/> <mba:out value="${AVAILABLE_BALANCE}"/>
		         </Label>
	        </Panel>
			<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
			      <Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
			      </Label>
			</Panel>
