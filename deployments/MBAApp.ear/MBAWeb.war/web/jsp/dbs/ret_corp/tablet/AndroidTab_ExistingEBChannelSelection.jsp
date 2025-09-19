<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ExistingEBChannelSelection"
	layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
	<Panel id="AcTransfer_PNL_Workflow" layout="vertical"
		vscrollable="true" styleclass="RightMainPaneL_Style">
		<Panel id="from" styleclass="Transfers_Panel_Components_Help">
			<Label halign="right" styleclass="labelHeading">
				<mba:message key="SelfEnroll.ChannelSelection" />
			</Label>

			<mba:Help />
		</Panel>
	
		<Panel id="Main" bgimagesrc="popup_bg.png" layout="vertical" halign="center" valign="middle"
			height="80%" width="80%">
			<Panel id="from" styleclass="Table_Panel">
				<Label styleclass="SelfEnr_label_Question">
					<mba:message key="SelfEnroll.msg" />
				</Label>
			</Panel>

			<Table id="miniStatementTable" styleclass="Channel_List">
				<tHeader styleclass="AcopminiStmt_TBL_tHeader">
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
					</Label>
			
<!-- 					<Input id="Rem_User_CheckBox" name="Rem_User_CheckBox"
						type="checkbox" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1" />
 -->
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="SelfEnroll.msg1" />
					</Label>
				</tHeader>
			
				<mba:forEach items="${CHANNAL_ARRAY}" var="channel"
					varStatus="counter">
					<tRow styleclass="AcopminiStmt_TBL_tRow1" rowheight="35dp"
						valign="middle">
						<mba:choose> 
				            <mba:when test="${channel.channal_code eq 'G'}">
								<Input id="MyData" name="MyData" type="checkbox"
									value="${channel.channal_code}" checked="1"
									styleclass="AcopminiStmt_LBL_TableLblChq" />
							</mba:when>
							<mba:otherwise> 
								<Input id="MyData" name="MyData" type="checkbox"
									value="${channel.channal_code}" checked="${channel.channal_Selection_Status}"
									styleclass="AcopminiStmt_LBL_TableLblChq" />
							</mba:otherwise> 
						</mba:choose> 
				
						<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubjectnew">
							<mba:out value="${channel.channal_Name}" />
						</Label>
					</tRow>
				</mba:forEach>
			</Table>	

			<!-- Forline -->
			<Panel id="Line" sepspacing="0" styleclass="Login_line">
			    <Image id="Line" imagesrc="fb_billpay_page_seperator.png"
			        styleclass="Login_BuleSeparator" umeenabled="false" />
			</Panel>
			
			<c:set var="buildtype" value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
			<Panel id="buttons" styleclass="Login_Panel2"
				sepspacing="0" layout="horizontal">
				<mba:choose>
					<mba:when test="${buildtype eq 'Pwd'}">
						<Button id="BtnCancel" name="BtnCancel" type="button" value="BtnCancel"
							bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMain"
							 anchor="AndroidTab_LoginRqPassword">
							<mba:message key="Selfenroll.Cancel.Button" />
						</Button>
					</mba:when>
					<mba:otherwise>
						<Button id="BtnCancel" name="BtnCancel" type="button" value="BtnCancel"
							bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMain"
							 anchor="AndroidTab_LoginRq">
							<mba:message key="Selfenroll.Cancel.Button" />
						</Button>
					</mba:otherwise>
				</mba:choose>
	
				<Button id="BtnContinue" name="BtnContinue" type="submit" value="BtnContinue"
					bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="Selfenroll.Continue.Button" />
				</Button>
			</Panel>
		</Panel>

		<SessKey>
			<mba:out name="SESSION_KEY" object="cache" />
		</SessKey>
		<mba:mbparam />

		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"
			value="AndroidTab_ExistingEBChannelSelection" hidden="1" />
	</Panel>
</Viewcontainer>