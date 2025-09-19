<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devices" name="DEVICE_LIST" />
<mba:cget var="deviceIDX" name="deviceIDX" />
<mba:cget var="C_DEACTIVATION" name="C_DEACTIVATION" />
<mba:cget var="R_ACTIVATION" name="R_ACTIVATION" />

<mba:set var="exDev" value="${devices[deviceIDX]}" />

<c:choose>
	<c:when test="${C_DEACTIVATION == 'Y'}">
		<mba:set var="alert"
			value="Current device ${exDev[1]} will be deactivated. You will be logged out." />
	</c:when>
	<c:otherwise>
		<mba:set var="alert" value="Device ${exDev[1]} will be deactivated." />
	</c:otherwise>
</c:choose>

<Viewcontainer id="AndroidTab_DeactivateDevice" layout="vertical"
	bgimagesrc="fb_login_bg.png" pagetype="update">
			<Panel id="ManageDevices_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">
				
				<!-- Right Panel Top - buttons -->
				<%-- 
				<Panel id="managebuttonsPanel" styleclass="ButtonPaneL_Style">
					<!-- Panel for tabs -->

					<c:if test="${R_ACTIVATION != 'Y'}">
						<Image id="IMG_tab_unselected" imagesrc="tab_unselected.png" umeenabled="false"
							styleclass="ButtonPaneLIMG_Style1" />
						<Button id="EditDevice" anchor="AndroidTab_EditDevice&amp;deviceIDX=${deviceIDX}"
							styleclass="ButtonPaneLBTN_Style1" type="button">
							<mba:message key="ManageDevices.Button.EditDevice" />
						</Button>
					</c:if>


					<Image id="IMG_tab_selected" imagesrc="tab_selected_btn.png" umeenabled="false"
						styleclass="ButtonPaneLIMG_Style2" />
					<Button id="DeactivateDevice" styleclass="ButtonPaneLBTN_Style2"
						type="button" anchor="AndroidTab_DeactivateDevice&amp;deviceIDX=${deviceIDX}">
						<mba:message key="ManageDevices.Button.DeacDevice" />
					</Button>

					<Image id="IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
						styleclass="ButtonPaneLBTNSep_Style" />
				</Panel>
				 --%>
		<!-- deactivate device -->
		<!-- <Panel id="EditDeactivate_PNL_Workflow" sepspacing="0"> -->
	
			<Panel id="help" styleclass="Transfers_Panel_Components_Help">
				<mba:Help/>
			</Panel>
	
      		<Panel id="PanelMain" styleclass="Device_Panel_Components"
				sepspacing="0">
	
				<Label id="successMsg" styleclass="DeviceDeactive_Label">
					${alert}
				</Label>
	
			</Panel>
	
			<Panel id="buttons" styleclass="Device_Panel_Components1"
				sepspacing="24" layout="horizontal">
				
				<c:choose>
					<c:when test="${R_ACTIVATION != 'Y'}">
				<Button id="Cancel" type="button" value="Cancel"
							anchor="AndroidTab_ManageDevices" styleclass="Button_rightGrey_device"
					bgimagesrc="secondary_action_grey.png">
					<mba:message key="General.Button.Cancel" />
				</Button>
					</c:when>
 					<c:otherwise>
 						<Button id="Cancel" type="button" value="Cancel"
							anchor="AndroidTab_LoginRq" styleclass="Button_rightGrey_device"
							bgimagesrc="secondary_action_grey.png">
							<mba:message key="General.Button.Cancel" />
						</Button>
 					</c:otherwise>
 				</c:choose>
				
				<Button id="DeactivateConfirm" name="DeactivateConfirm" type="submit" value="DeactivateConfirm"
					anchor="" styleclass="Button_rightGrey_DeviceMainRight"
					bgimagesrc="primary_action_blue.png">
					<mba:message key="General.Button.Submit" />
				</Button>
			</Panel>
	
			<Input type="text" id="deviceIDX" name="deviceIDX" value="${deviceIDX}" hidden="1" />
			
		<!-- </Panel> -->
		<!-- deactivate device! -->

		<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_ManageDevices" hidden="1" />
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	    <mba:mbparam />
	
	</Panel>

</Viewcontainer>
