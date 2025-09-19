<%@ include file="CommonInclude.jsp"%>
<Viewcontainer id="AndroidTab_RegisterSuccess" layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true" styleclass="Transfers_Panel_PopupMain" >
	
	<Panel id="message"  styleclass="Service_SubPanel_Popup" layout="vertical"   sepspacing="0">

		<Panel id="PanelMain"  styleclass="Transfers_Label_PanelMain" layout="horizontal"
			sepspacing="24" >
			
			<!--<Panel id="PanelSmall"   styleclass="Transfers_Label_PanelSmall" sepspacing="0" >-->
				
				<Image id="successimage" imagesrc="success_icon.png" umeenabled="false" styleclass="TransfersSuccess_Image" />
						
				<Label id="successMsg"  styleclass="TransfersSuccess_Label"   >
					<mba:message key="Msg.success"/> <mba:out name="USER_ID" object="cache"/>
				</Label>
		<!--	</Panel>-->
				 
 		</Panel> 
				

		<Panel id="LinePanel"  sepspacing="0" styleclass="TransfersLine_Panel">
			
			<Image id="line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Transfers_BuleSeparator"   />
		</Panel>


		<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
		<mba:choose>
		 <mba:when test="${BUILD_TYPE eq 'OTP' }">
		
			<Button id="LoginButtonPwd" name="LoginButtonPwd" type="button" value="LoginButtonPwd" bgimagesrc="primary_action_blue.png" anchor="AndroidTab_LoginRq" styleclass="Login_BlueButton_Success">
				<mba:message key="Button.success"/>
			</Button>
			</mba:when>
			<mba:otherwise>
			<Button id="LoginButtonPwd" name="LoginButtonPwd" type="button" value="LoginButtonPwd" bgimagesrc="primary_action_blue.png" anchor="AndroidTab_LoginRqPassword" styleclass="Login_BlueButton_Success">
				<mba:message key="Button.success"/>
			</Button>
			</mba:otherwise>
			</mba:choose>
		</Panel>
		
		
		
		
		

	</Panel>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Viewcontainer>