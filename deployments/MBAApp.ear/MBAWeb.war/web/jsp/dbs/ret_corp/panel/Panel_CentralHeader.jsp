	<Panel id="central_menu_panel" styleclass="clsFMBCentralMenuButtonPanel">
           <Image id="central_menu_button" imagesrc="ic_menu.png" styleclass="clsFMBButtonLogout" umeenabled="true"></Image>
		   <Events>
         <Event type="click" action="onbackkeypressed"></Event>
       </Events>
         </Panel>
<Panel id ="logo_panel" styleclass="clsFMBLogoPanel">
<Image id="logo" imagesrc="logo.png" styleclass="clsFMBLogo" umeenabled="true"></Image>
</Panel>
<Panel id="logoutbutton_panel" styleclass="clsFMBLogoutButtonPanel">
<Button id="logout_button" type="button" bgimagesrc="ic_logout.png" styleclass="clsFMBButtonLogout" value="logout" anchor="#Alert1" ></Button>
		<Alert id="Alert1" message="Do you want to logout?" styleclass="clsFMBAlertStyle" > 
		<Button id="LogoutNo" name="LogoutNo"  styleclass="clsFMBButtonCancel"><mba:message
		key="Panel.Button.No" /></Button> 
		<Button id="LogoutYes" name="LogoutYes" type="button" anchor="Panel_LogOut" styleclass="clsFMBContinueButton">Yes</Button>
		</Alert>
</Panel>