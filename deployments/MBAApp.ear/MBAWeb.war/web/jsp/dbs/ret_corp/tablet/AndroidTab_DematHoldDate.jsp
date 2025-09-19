<Viewcontainer id="AndroidTab_DematHoldDate" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0">

	<Panel  width="100%" height="8.6%" left="0%" top="0">			
			<Image imagesrc="fb_titlebar.png" umeenabled="false" styleclass="HeaderBarStyle" width="100%"/>
			<Button type="button" bgcolor="#00000000" value="activities" halign="left"  valign="middle" anchor="FB_Login"></Button>
			<Image imagesrc="activities.png" umeenabled="false"  left="30"  halign="left" height="50%"/>
			<Image imagesrc="fb_finacle_logo.png" umeenabled="false" halign="center" valign="middle"   styleclass="HeaderLogoStyle"/>
			<Button type="button" bgcolor="#00000000" value="Login" halign="right" valign="middle" anchor="FB_Login"></Button>
		 	<Image imagesrc="search.png" umeenabled="false" valign="middle" halign="right" marginright="10%"  height="40%" />
	</Panel>
	
	<Panel  layout="vertical" width="30%" height="100%"  right="0" top="8.6%" bgcolor="#e8eef7" >
		
	</Panel>
	
	<Panel id="rightPanel" width="70%" height="82.8%" left="31%"  right="0" top="17.2%" bgcolor="#e8eef7" >
	   
		<mba:Help/>
	    
		<Panel  id="rightPanelsmall" width="80%"  height="30%"  left="7%" top="10%" right="0" bgcolor="#a5a5a5" >
	  
	    	<Label styleclass="BP_Label_right_demattxnstatus" left="4.5%" top="10%">
				Total holding as on date 17 June 2013
			</Label>
	
			<Label styleclass="BP_Label_right_demattxnISIN" left="60%"  top="10%">
				74,320 INR
			</Label>
	  
			<Button id="ViewHold" type="button" value="Login"
				anchor="AndroidTab_DematViewDetail" bgimagesrc="primary_action_blue.png"  styleclass="Button_rightGrey_DematHoldView" >
				View Holding Details
			</Button>
		
		</Panel> 
	
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>

</Viewcontainer>
