<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ExistingEBChannelConfirmation"
	layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
	<Panel id="AcTransfer_PNL_Workflow" layout="vertical"
		vscrollable="true" styleclass="RightMainPaneL_Style">
		<Panel id="from" styleclass="Transfers_Panel_Components_Help">
			<Label halign="right" styleclass="labelHeading">
				Channel Confirmation
			</Label>

			<mba:Help />
		</Panel>
	
		<Panel id="Main" bgimagesrc="popup_bg.png" layout="vertical" halign="center" valign="middle"
			height="80%" width="80%">
			<Panel id="from" styleclass="Table_Panel">
				<Label styleclass="SelfEnr_label_Question">
					Please confirm the selection
				</Label>
			</Panel>

			<Panel id="AcOpdet_PNL_SubMenus" layout="vertical" styleclass="ACop_PNL_submenuMain"
				sepspacing="0" width="75%" height="50%">
<!-- 			<Panel id="from" styleclass="Login_Panel2">
 -->				<mba:set value="${NEW_REG_FLAVORS}" var="NewRegisteredChannels" />

				<mba:if test="${NewRegisteredChannels.size()!= 0}">
					<Panel id="from" styleclass="Table_Panel">
						<Label styleclass="BEN_LBL_accDetleftBold">
							Registration:
						</Label>
					</Panel>

					<mba:forEach items="${CHANNAL_ARRAY}" var="channel"> 	
						<mba:if test="${NewRegisteredChannels.contains(channel.getChannal_code())}">
							<Panel id="AcOpdet_PNL_TransType" styleclass="Acdem_PNL_DeamtTxn"
								layout="horizontal" sepspacing="0">
								<Label styleclass="security_ques">
									<mba:out value="${channel.channal_Name}" />
								</Label>
							</Panel>
						</mba:if>
					</mba:forEach>
				</mba:if>
			</Panel>
	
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
	
<%-- 				<Button id="CancelRq" name="CancelRq" type="button" value="CancelRq"
					bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMain"
					 anchor="AndroidTab_ExistingEBChannelSelection">
					<mba:message key="Selfenroll.Cancel.Button" />
				</Button>
 --%>
<%-- 				<Button id="CancelButton" name="CancelButton" type="button" bgimagesrc="secondary_action_grey.png" value="CancelRq"
					anchor="AndroidTab_ExistingEBChannelSelection" 
					styleclass="Button_rightGrey_TransferMain">
					 <mba:message key="Selfenroll.Cancel.Button"/>
				</Button>
 --%>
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
			value="AndroidTab_ExistingEBChannelConfirmation" hidden="1" />
	</Panel>
</Viewcontainer>