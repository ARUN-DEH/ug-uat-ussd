<%@ include file="CommonInclude.jsp" %>

<mba:cget var="devices" name="DEVICE_LIST" />
<mba:set var="device0" value="${devices[0]}" />
<mba:cget var="R_ACTIVATION" name="R_ACTIVATION" />
<mba:cget var="cdeviceIDX" name="cdeviceIDX" />

<Viewcontainer id="AndroidTab_ManageDevices" layout="vertical"
	bgimagesrc="fb_login_bg.png" >

	<Panel id="AcOpDet_PNL_mastercanvas" layout="vertical"
		styleclass="Page_PNL_mastercanvas" sepspacing="0">

		<!-- Header -->
		<c:choose>
			<c:when test="${R_ACTIVATION != 'Y'}">
				<%@ include file="AndroidTab_Header.jsp" %>
			</c:when>
			<c:otherwise>
				<%@ include file="AndroidTab_HeaderNonLoggedin.jsp" %>
			</c:otherwise>
		</c:choose>
			
		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal"
			sepspacing="0">

			<!-- Quick Links-->
			<c:choose>
				<c:when test="${R_ACTIVATION != 'Y'}">
					<%@ include file="AndroidTab_QuickLinks.jsp" %>
					<%@ include file="AndroidTab_OtherServiceSubmenu.jsp" %>
				</c:when>
				<c:otherwise>
				    <%@ include file="AndroidTab_NonLoggedinQuicklink.jsp" %>
				</c:otherwise>
			</c:choose>
			
					
			<mba:choose><mba:when test="${Page eq 'More'}">
			<%@ include file="AndroidTab_MoreSubMenu.jsp" %>
			</mba:when>
			<mba:otherwise>
			<%@ include file="AndroidTab_ChangePassword_SubMenu.jsp" %>
			</mba:otherwise>
			</mba:choose>

			<!-- Right Panel Top -->
			<Panel id="AcService_PNL_DetailContainer" styleclass="DetailCont_Style"
				layout="vertical" sepspacing="0">
	
				
	
				<!-- no buttons -->
			
				<!-- Right Panel bottom -->
				<Panel id="ManageDevices_PNL_DetailContainer" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" vscrollable="true" >
				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
									<mba:Help/>
				</Panel>
				<Table id="miniStatementTable" styleclass="MD_TBL_MainChq">
				
				<tHeader styleclass="AcopminiStmt_TBL_tHeader" >
					
						<Panel layout="horizontal" sepspacing="0">
						</Panel>
					
						<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst">
							<mba:message key="ManageDevices.Label.DeviceName" />
						</Label>
							
						<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
							<mba:message key="ManageDevices.Label.DeviceID" />
						</Label>
						
						<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl3">
						</Label>
						
				</tHeader>
					
				<mba:forEach items="${devices}" var="device" varStatus="position">
					
					<tRow styleclass="Mails_Table_RowOne">
							
							
							<Input id="deviceIDX" name="deviceIDX" type="radio" value="${position.index}" 
								<mba:if test='${position.index eq "0"}'><mba:out value='checked="1"'/></mba:if>
								styleclass="Transfer_radio_right_date"/>
							
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject" >
								${device[1]}
							</Label>
								
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject" >
								${device[2]}
							</Label>
							
							<Panel id="imgpnl" styleclass="SUMD_imagepanel">
								<c:choose>
									<c:when test="${cdeviceIDX == position.index}">
										<mba:set var="device_icon" value="highlight_device.png" />
									</c:when>
									<c:otherwise>
										<mba:set var="device_icon" value="shade_device.png" />
									</c:otherwise>
								</c:choose>
								<Image imagesrc="${device_icon}" umeenabled="false" styleclass="SUMD_Image" />
							</Panel>
							
					</tRow>
					
				</mba:forEach>
				
				</Table>
				
				<c:choose>
					<c:when test="${R_ACTIVATION != 'Y'}">
						<Panel id="Panel2but" layout="horizontal" sepspacing="0"
							styleclass="Transfers_Panel_Components">
							<Button id="DeacDeviceInit" name="DeacDeviceInit" type="submit" value="DeacDeviceInit"
								styleclass="Button_rightGrey_TransferMain"	bgimagesrc="secondary_action_grey.png">
								<mba:message key="ManageDevices.Button.DeacDevice" />
							</Button>

							<Button id="EditDeviceInit" name="EditDeviceInit" type="submit" value="EditDeviceInit"
								styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png" >
								<mba:message key="ManageDevices.Button.EditDevice" />
							</Button>
						</Panel>
					</c:when>
					<c:otherwise>
						<Panel id="Panel2but" layout="horizontal" sepspacing="0"
							styleclass="Transfers_Panel_Components">
							<Button id="DeacDeviceInit" name="DeacDeviceInit" type="submit" value="DeacDeviceInit"
								styleclass="Button_rightGrey_TransferMain"	bgimagesrc="secondary_action_grey.png">
								<mba:message key="ManageDevices.Button.DeacDevice" />
							</Button>
						</Panel>
					</c:otherwise>
				</c:choose>
				
				</Panel>
			
			</Panel>
		</Panel>

		<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_ManageDevices" hidden="1" />
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam />
		
	</Panel>

</Viewcontainer>
