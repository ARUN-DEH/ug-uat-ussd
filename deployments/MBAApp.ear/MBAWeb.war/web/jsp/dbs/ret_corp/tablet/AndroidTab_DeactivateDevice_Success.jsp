<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devices" name="DEVICE_LIST" />
<mba:cget var="deviceIDX" name="deviceIDX" />
<mba:cget var="R_ACTIVATION" name="R_ACTIVATION" />

<mba:set var="exDev" value="${devices[deviceIDX]}" />

<c:choose>
    <c:when test="${R_ACTIVATION == 'Y'}" >
    	<mba:set var="alert"
			value="Device ${exDev[1]} successfully deactivated. Proceed with activation." />
	</c:when>
	<c:otherwise>
		<mba:set var="alert" value="Device ${exDev[1]} successfully deactivated." />
	</c:otherwise>
</c:choose>

<Viewcontainer id="AndroidTab_DeactivateDevice_Success"
	layout="vertical" bgimagesrc="popup_bg.png" presentmodally="true"
	styleclass="Transfers_Panel_PopupMain" top="35%">

	<Panel id="message" styleclass="Transfers_SubPanel_Popup" layout="vertical"
		sepspacing="0">
		<!-- Panel for 1st label -->

		<Panel id="PanelMain"  styleclass="Transfers_Label_PanelMain" layout="horizontal"
			sepspacing="24" >
			<!--<Panel id="PanelSmall" styleclass="Transfers_Label_PanelSmall"
				sepspacing="0"> -->
				<Image id="successimage" imagesrc="success_icon.png"
					umeenabled="false" styleclass="TransfersSuccess_Image" />


				<Label id="successMsg" styleclass="TransfersSuccess_Label">
					${alert}
				</Label>
				<!--</Panel> -->

		</Panel>

		<!-- Forline -->
		<Panel id="LinePanel" sepspacing="0" styleclass="TransfersLine_Panel">
			<Image id="line" imagesrc="fb_billpay_page_seperator.png"
				umeenabled="false" styleclass="Transfers_BuleSeparator" />
		</Panel>
		<!-- for last button -->

		<Panel id="ButtonPanel" styleclass="TransfersButton_Panel"
			sepspacing="0">
			<c:choose>
    			<c:when test="${R_ACTIVATION == 'Y'}" >
					<Button id="ConfirmRActivate" name="ConfirmRActivate" type="submit" value="ConfirmRActivate"
						styleclass="Transfer_BlueButton_Ok"
						bgimagesrc="primary_action_blue.png">
						Ok
					</Button>
				</c:when>
				<c:otherwise>
					<Button id="Confirm" type="button" value="Confirm"
						anchor="AndroidTab_ManageDevices" styleclass="Transfer_BlueButton_Ok"
						bgimagesrc="primary_action_blue.png">
						Ok
					</Button>
				</c:otherwise>
			</c:choose>				
		</Panel>

	</Panel>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
	
</Viewcontainer>
