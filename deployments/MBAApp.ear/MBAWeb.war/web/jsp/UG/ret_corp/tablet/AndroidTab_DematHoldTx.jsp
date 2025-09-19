<Viewcontainer id="AndroidTab_DematHoldTx" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0">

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
	
	<Panel width="70%" height="82.8%" left="31%"  right="0" top="17.2%" bgcolor="#e8eef7" >
	    
		<mba:Help/>
	    	
	    	<Label styleclass="BP_Label_right_demattxnstatus" left="5%" top="5%">
				ISIN
			</Label>
			<Label styleclass="BP_Label_right_demattxnstatus" left="5%" top="9%">
				Company Name
			</Label>
	    	<Label styleclass="BP_Label_right_demattxnstatus" left="5%" top="13%">
				Scrip Name
			</Label>
	 		<Label styleclass="BP_Label_right_demattxnstatus" left="5%" top="17%">
				Face Value:
			</Label>
			<Label styleclass="BP_Label_right_demattxnstatus" left="5%" top="21%">
				Status:
			</Label>
			<Label styleclass="BP_Label_right_demattxnstatus" left="5%" top="25%">
				Demat Status:
			</Label>
	

			<Label styleclass="BP_Label_right_demattxnstatus" left="27%" top="5%">
				INE811K000111
			</Label>
			<Label styleclass="BP_Label_right_demattxnstatus" left="27%" top="9%">
				NIIT Limited
			</Label>
	    	<Label styleclass="BP_Label_right_demattxnstatus" left="27%" top="13%">
				EQ New PV Rs.3/-
			</Label>
		 	<Label styleclass="BP_Label_right_demattxnstatus" left="27%" top="17%">
				3.0 USD
			</Label>
			<Label styleclass="BP_Label_right_demattxnstatus" left="27%" top="21%">
				ACT
			</Label>
			<Label styleclass="BP_Label_right_demattxnstatus" left="27%" top="25%">
				AVD
			</Label>
			
			<Button id="GetStatus" type="button" value="Login"
				anchor="AndroidTab_SetNewConfirm" left="18%" bgimagesrc="primary_action_blue.png" top="40%" styleclass="Button_rightGrey_Dematok">
				OK
			</Button>
	
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>

</Viewcontainer>
