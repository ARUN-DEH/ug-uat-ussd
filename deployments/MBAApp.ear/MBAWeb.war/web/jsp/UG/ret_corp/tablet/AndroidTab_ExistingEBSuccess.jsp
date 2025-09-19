<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ExistingEBSuccess" layout="vertical"
	bgimagesrc="popup_bg.png" presentmodally="true" styleclass="Transfers_Panel_PopupMain">
	<Panel id="message" styleclass="Service_SubPanel_Popup" layout="vertical"
		sepspacing="0">
			<Panel id="AcOpdet_PNL_SubMenus" layout="vertical" styleclass="ACop_PNL_submenuMain"
				sepspacing="0" width="75%" height="50%">
<!-- 		<Panel id="PanelMain" styleclass="Transfers_Label_PanelMain"
			layout="horizontal" sepspacing="24">
-->				<Image id="successimage" imagesrc="success_icon.png"
				umeenabled="false" styleclass="TransfersSuccess_Image" />

 			<mba:forEach var="channel" items="${resultMap}"> 	
				<Label id="successMsg1" styleclass="Login_label_grey_new">
					<mba:out value="${channel.key} ${channel.value}" />
				</Label>
			</mba:forEach>
		</Panel>

		<Panel id="LinePanel" sepspacing="0" styleclass="TransfersLine_Panel">
			<Image id="line" imagesrc="fb_billpay_page_seperator.png"
				umeenabled="false" styleclass="Transfers_BuleSeparator" />
		</Panel>

		<c:set var="buildtype" value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
		<Panel id="ButtonPanel" styleclass="Login_Panel_ActivateButton"
			sepspacing="0">
			<mba:choose>
				<mba:when test="${BUILD_TYPE eq 'Pwd'}">
					<Button id="BtnOK" name="BtnOK" type="button"
						value="BtnOK" bgimagesrc="primary_action_blue.png" anchor="AndroidTab_LoginRqPassword"
						styleclass="Login_BlueButton_Success">
						OK
					</Button>
				</mba:when>
	
				<mba:otherwise>
					<Button id="BtnMPIN" name="BtnMPIN" type="submit"
						value="BtnMPIN" bgimagesrc="primary_action_blue.png" anchor="AndroidTab_LoginRq"
						styleclass="Login_BlueButton_Success">
						Set MPIN
					</Button>
				</mba:otherwise>
			</mba:choose>
		</Panel>
	</Panel>

	<SessKey>
		<mba:out name="SESSION_KEY" object="cache" />
	</SessKey>

	<mba:mbparam />
</Viewcontainer>