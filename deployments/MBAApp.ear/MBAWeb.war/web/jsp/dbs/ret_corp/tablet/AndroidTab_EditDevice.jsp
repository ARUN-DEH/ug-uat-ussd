<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devices" name="DEVICE_LIST" />
<mba:cget var="deviceIDX" name="deviceIDX" />
<mba:set var="device0" value="${devices[deviceIDX]}" />
<mba:cget var="R_ACTIVATION" name="R_ACTIVATION" />

<Viewcontainer id="AndroidTab_EditDevice" layout="vertical"
	bgimagesrc="fb_login_bg.png" pagetype="update">
			
			<Panel id="ManageDevices_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">
				<!-- Right Panel Top - buttons -->
				
				<%-- 
				<Panel id="managebuttonsPanel" styleclass="ButtonPaneL_Style">
					<!-- Panel for tabs -->

					<c:if test="${R_ACTIVATION != 'Y'}">
						<Image id="ManageDevices_IMG_SelectedTab" imagesrc="tab_selected_btn.png" umeenabled="false"
							styleclass="ButtonPaneLIMG_Style1" />
						<Button id="EditDevice" anchor="AndroidTab_EditDevice&amp;deviceIDX=${deviceIDX}"
							styleclass="ButtonPaneLBTN_Style1" type="button">
							<mba:message key="ManageDevices.Button.EditDevice" />
						</Button>
					</c:if>

					<Image id="ManageDevices_IMG_UnSelectedTab" imagesrc="tab_unselected.png" umeenabled="false"
						styleclass="ButtonPaneLIMG_Style2" />
					<Button id="DeactivateDevice" styleclass="ButtonPaneLBTN_Style2"
						type="button" anchor="AndroidTab_DeactivateDevice&amp;deviceIDX=${deviceIDX}">
						<mba:message key="ManageDevices.Button.DeacDevice" />
					</Button>

					<Image id="ManageDevices_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
						styleclass="ButtonPaneLBTNSep_Style" />
				</Panel>
 				--%>
 				
				<!-- Right Panel bottom -->
				<c:choose>
					<c:when test="${R_ACTIVATION != 'Y'}">
						<!-- edit -->
						<Panel id="EditDeactivate_PNL_Workflow" layout="vertical"
							vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

							<Panel id="help" styleclass="Transfers_Panel_Components_Help">
								<mba:Help/>
							</Panel>

							<Panel id="amount" styleclass="Transfers_Panel_Components">
								<Label id="ManageDevices_LBL_DeviceName" styleclass="ACop_LBL_accDetleft">
									<mba:message key="ManageDevices.Label.DeviceName" />
								</Label>
								<Input id="deviceName" name="deviceName" maxlength="15" type="number" styleclass="BP_Text_right_TransferSmall"
									value="${device0[1]}" placeholder="" />
							</Panel>

							<Panel id="to" styleclass="Transfers_Panel_Components">

								<Label id="ManageDevices_LBL_DeviceID" styleclass="ACop_LBL_accDetleft">
									<mba:message key="ManageDevices.Label.DeviceID" />
								</Label>
								<Label id="ManageDevices_LBL_DeviceID_VAL"  styleclass="ACop_LBL_accDetRightTransfer" left="35%">
									<mba:out value="${device0[2]}" />
								</Label>
							</Panel>

							<Panel id="buttons" styleclass="Transfers_Panel_Components"
								sepspacing="0" layout="horizontal">
								<Button id="Cancel" name="Cancel" type="button" value="Cancel"
									anchor="AndroidTab_ManageDevices" styleclass="Button_rightGrey_TransferMain"
									bgimagesrc="secondary_action_grey.png">
									<mba:message key="General.Button.Cancel" />
								</Button>
								<Button id="EditConfirm" name="EditConfirm" type="submit" value="EditConfirm"
									anchor="" styleclass="Button_rightGrey_TransferMainRight"
									bgimagesrc="primary_action_blue.png">
									<mba:message key="General.Button.Submit" />
								</Button>
							</Panel>
							
							<Input type="text" name="deviceIDX" id="deviceIDX" value="${deviceIDX}"
								hidden="1" />
								
						</Panel>
						<!-- edit -->
					</c:when>
					<c:otherwise>
						<!-- deactivate device -->
						<Panel id="EditDeactivate_PNL_Workflow" sepspacing="0">

							<Panel id="help" styleclass="Transfers_Panel_Components_Help">
								<mba:Help/>
							</Panel>

							<Panel id="PanelMain" styleclass="Device_Panel_Components"
								sepspacing="0">

								<Label id="successMsg" styleclass="DeviceDeactive_Label">
									<mba:message key="ManageDevices.Label.Device" /> ${device0[1]} <mba:message key="ManageDevices.Label.WilDoDeac" />
								</Label>

							</Panel>

							<Panel id="buttons" styleclass="Device_Panel_Components1"
								sepspacing="24" layout="horizontal">
								<Button id="Cancel" name="Cancel" type="button" value="Cancel"
									anchor="AndroidTab_LoginRq" styleclass="Button_rightGrey_device"
									bgimagesrc="secondary_action_grey.png">
									<mba:message key="General.Button.Cancel" />
								</Button>
								<Button id="DeactivateConfirm" name="DeactivateConfirm" type="submit" value="DeactivateConfirm"
									anchor="" styleclass="Button_rightGrey_DeviceMainRight"
									bgimagesrc="primary_action_blue.png">
									<mba:message key="General.Button.Submit" />
								</Button>
							</Panel>

							<Input type="text" id="deviceIDX" name="deviceIDX" value="${deviceIDX}"
								hidden="1" />

						</Panel>
						<!-- deactivate device! -->
					</c:otherwise>
				</c:choose>

				<!-- Right Panel bottom! -->
				<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_ManageDevices" hidden="1" />
				<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	            <mba:mbparam />
			</Panel>

</Viewcontainer>


