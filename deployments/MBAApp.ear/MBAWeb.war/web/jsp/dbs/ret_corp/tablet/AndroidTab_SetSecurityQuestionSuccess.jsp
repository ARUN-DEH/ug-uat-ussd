<%@ include file="CommonInclude.jsp" %>
<%@ include file="CommonInclude.jsp" %>
<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
<c:set var="securityQueFlag"  value="${requestScope['UI_CACHE_MANAGER'].cache['SEC_QUE_FLAG']}" />
<Viewcontainer id="AndroidTab_SetSecurityQuestionSuccess" layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true" styleclass="Transfers_Panel_PopupMain" >
	
	<Panel id="message"  styleclass="Service_SubPanel_Popup" layout="vertical"   sepspacing="0">

		<Panel id="PanelMain"  styleclass="Transfers_Label_PanelMain" layout="horizontal"
			sepspacing="24" >
			
			<!--<Panel id="PanelSmall"   styleclass="Transfers_Label_PanelSmall" sepspacing="0" >-->
				
				<Image id="successimage" imagesrc="success_icon.png" umeenabled="false" styleclass="TransfersSuccess_Image" />
						
				<Label id="successMsg"  styleclass="TransfersSuccess_Label"   >
					<mba:message key="SECURITYQuestions.Successmsg"/>
				</Label>
		<!--	</Panel>-->
				 
 		</Panel> 
				

		<Panel id="LinePanel"  sepspacing="0" styleclass="TransfersLine_Panel">
			
			<Image id="line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Transfers_BuleSeparator"   />
		</Panel>

		<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
			<Button id="LoginButtonPwd" name="LoginButtonPwd" type="submit" value="ButtonOK" bgimagesrc="primary_action_blue.png" styleclass="Transfer_BlueButton_Ok">
				<mba:message key="SECURITYQuestions.button.ok"/>
			</Button>
		</Panel>

	</Panel>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Viewcontainer>