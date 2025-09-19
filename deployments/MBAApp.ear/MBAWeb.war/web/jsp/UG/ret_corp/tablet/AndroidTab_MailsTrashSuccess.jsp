<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id=" AndroidTab_MailsTrashSuccess" layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true" styleclass="Transfers_Panel_PopupMain">

	<Panel id="message"  styleclass="Service_SubPanel_Popup" layout="vertical"   sepspacing="0">
					
					 		<Panel id="PanelMain"  styleclass="Transfers_Label_PanelMain" layout="horizontal"
			sepspacing="24" >
			
			<!--<Panel id="PanelSmall"   styleclass="Transfers_Label_PanelSmall" sepspacing="0" > -->
				
				<Image id="successimage" imagesrc="success_icon.png" umeenabled="false" styleclass="TransfersSuccess_Image" />
						
				<Label id="successMsg"  styleclass="TransfersSuccess_Label"   >
					<mba:out name="DELETE_MSG" object="cache"/>
				</Label>
			<!--</Panel> -->
			
 		</Panel> 
				
		<Panel id="LinePanel"  sepspacing="0" styleclass="TransfersLine_Panel">
			<Image id="line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Transfers_BuleSeparator"/>
		</Panel>

		<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
			<Button id="OK" type="button" value="OK" anchor="AndroidTab_MailsTrashURLRq&amp;menuId=MINBOX&amp;CLICKED=MAILTRASH" bgimagesrc="primary_action_blue.png" styleclass="Transfer_BlueButton_Ok">
				                                           
				<mba:message key="Mail.OK"/>
			</Button>
		</Panel>
		
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>

	</Panel>

	

</Viewcontainer>