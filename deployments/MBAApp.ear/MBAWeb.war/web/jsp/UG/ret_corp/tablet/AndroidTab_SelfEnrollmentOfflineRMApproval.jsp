<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_SelfEnrollmentOfflineRMApproval" layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true" styleclass="Transfers_Panel_PopupMain" >

	<Panel id="message"  styleclass="Service_SubPanel_Popup" layout="vertical"   sepspacing="0">
					
	<Panel id="PanelMain"  styleclass="Transfers_Label_PanelMain" layout="horizontal"
			sepspacing="24" >
			
			<!--<Panel id="PanelSmall"   styleclass="Transfers_Label_PanelSmall" sepspacing="0" >-->
				
				<Image id="successimage" imagesrc="success_icon.png" umeenabled="false" styleclass="TransfersSuccess_Image" />
						
				<Label id="successMsg"  styleclass="TransfersSuccess_Label">
					<mba:out value="${OFFLINE_SUCCESS}"/>
				</Label>
			<!--</Panel>-->
				 
 		</Panel> 
				
		<Panel id="LinePanel"  sepspacing="0" styleclass="TransfersLine_Panel">
			<Image id="line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="Transfers_BuleSeparator"   />
		</Panel>

		<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
		   <mba:choose>
		<mba:when test="${BUILD_TYPE eq 'Pwd'}">
			<Button id="CancelRq" name="CancelRq" type="button" value="CancelRq" anchor="AndroidTab_LoginRqPassword" bgimagesrc="primary_action_blue.png" styleclass="Transfer_BlueButton_Ok">
			<mba:message key="Self.loginpage"/>
			</Button>
			</mba:when>
			<mba:otherwise>
			<Button id="CancelRq" name="CancelRq" type="button" value="CancelRq" anchor="AndroidTab_LoginRq" bgimagesrc="primary_action_blue.png" styleclass="Transfer_BlueButton_Ok">
			<mba:message key="Self.loginpage"/>
			</Button>
			</mba:otherwise>
			</mba:choose>
			
		</Panel>
	
    		
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_SelfEnrollmentOfflineRMApproval" hidden="1" />
	</Panel>
	
	
	

</Viewcontainer>
