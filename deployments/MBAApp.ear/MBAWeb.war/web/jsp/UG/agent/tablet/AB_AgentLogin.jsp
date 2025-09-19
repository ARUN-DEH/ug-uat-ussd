<Viewcontainer id="AB_AgentLogin" bgimagesrc="login_bg.png" height="100%" width="100%" stylesheet="AB_android_tablet_styles">
   		<Panel id="AL_Containerpanel"  layout="vertical"  sepspacing="10"	top="25%" width="60%" height="75%" halign="center">
		    
			<Panel id="AL_logo_panel"  height="50" halign="center" width="70%">
			    <Image id="AL_logo_left" imagesrc="finacle_logo.png" left="20" valign="middle" umeenabled="false"  />
				<Image id="AL_logo_pipe" left="160"  valign="middle"  imagesrc="pipe.png" styleclass="FinacleLogoStyle_pipe" umeenabled="false" />
				<Label id="AL_HeaderLabel112"  left="180" top="25%" valign="middle" styleclass="AgencyBankingHeader">Agency Banking</Label>
			</Panel>	
			
			<%@ include file="AB_Error.jsp"%>
			
		  <Panel bgcolor="#F0F0F0" border="1" bordercolor="#FFFFFF" borderradius="10" id="AL_LoginPanel" layout="vertical"   width="95%" height="170">
			<Panel bgcolor="#F0F0F0" bordercolor="#000000"  id="AL_UNPanel" layout="horizontal" sepspacing="5" width="95%" height="70">
				<Label fontcolor="#000000" fontsize="20" halign="left" id="AL_UNLabel" valign="middle" width="25%" height="50" paddingtop="15">
					Username
                </Label>
				<Input action="reset" value="<mbaParams:value key="AID"/>" halign="right" height="50" id="AID" type="text" valign="middle" width="70%" maxlength="10" />
				<Input type="text" id="USER_TYPE" value="5" hidden="1" />
				<Input type="text" id="MBLocale" value="en" hidden="1" />
				<Input type="text" id="AUTHENTICATION_REQUEST" value="True"	hidden="1" />
				<Input type="text" id="__AUTHENTICATE__" value="True" hidden="1" />
			</Panel>
			
			<Line id="AL_line1" linestyle="Solid" linecolor="#000000"  sepspacing="0" height="1" width="100%" />
			
			<Panel bgcolor="#F0F0F0" id="AL_PWPanel" layout="horizontal" sepspacing="5" width="95%" height="70">
				<Label fontcolor="#000000" fontsize="20" halign="left" id="AL_PWLabel" valign="middle" width="25%" height="50"  paddingtop="15">
					Password
                </Label>
				<Input action="reset" bordercolor="#FFFFFF" halign="right" height="50" id="PIN" type="password" valign="middle" width="70%" maxlength="5"/>
			</Panel>
		</Panel>
		
		<Panel id="AL_Navigation" width="95%" height="150" sepspacing="0">		    
			<Panel id="AL_Submit"  width="100%" height="60" >			   
				<Button borderradius="4" fontcolor="#808080" halign="center" id="LOGIN_Button" height="60" imageposition="center" styleclass="button_login" type="submit" value="__AUTHENTICATE__" width="100%">
		        Logon
				</Button>
				<Image id="AL_logo_left" imagesrc="logon.png" left="38%" umeenabled="false"  />
			</Panel>			
			<!-- <Panel id="AL_Cannotaccess" height="50" width="100%" top="22%" left="45%">							 
				<Hyperlink fontcolor="#5A5AFA" fontsize="14" fontstyle="underline" width="100%" textalignment="center" id="mconnectlabel" halign="middle" valign="bottom" href="AB_AgentLogin" >Cannot Access ?</Hyperlink>		     	  
			</Panel> -->			
		</Panel> 
</Panel>		
		<!-- <Image id="Headerimage1" imagesrc="help.png" left="95%" top="93%"	umeenabled="false" /> -->
</Viewcontainer>
 

