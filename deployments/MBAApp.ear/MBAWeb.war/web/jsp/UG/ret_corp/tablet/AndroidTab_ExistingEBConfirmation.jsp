<%@ include file="CommonInclude.jsp"%>
<Viewcontainer id="AndroidTab_ExistingEBConfirmation"
	layout="vertical" bgimagesrc="fb_login_bg.png">
	<Panel id="AcOpDet_PNL_mastercanvas" layout="vertical"
		styleclass="Page_PNL_mastercanvas" sepspacing="0">
		<mba:choose>
			<mba:when test="${sessionScope.IS_LOGIN eq 'Y'}">
				<%@include file="AndroidTab_Header.jsp" %>
			</mba:when>
			<mba:otherwise>
				<%@include file="AndroidTab_HeaderNonLoggedin.jsp" %>
			</mba:otherwise>
		</mba:choose>

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal"
			sepspacing="0">
			<mba:choose>
				<mba:when test="${sessionScope.IS_LOGIN eq 'Y'}">
					<%@include file="AndroidTab_QuickLinks.jsp" %>
				</mba:when>
				<mba:otherwise>
					<%@include file="AndroidTab_NonLoggedinQuicklink.jsp" %>
				</mba:otherwise>
			</mba:choose>
	
			<Panel id="AcTransfer_PNL_DetailContainer" styleclass="DetailCont_Style"
				layout="vertical" sepspacing="0">
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"
					vscrollable="true" styleclass="RightMainPaneL_Style">
<%--	 				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help />
					</Panel>
 --%>	
					<Panel id="from" styleclass="Transfers_Panel_Components_Help">
						<Label halign="right" styleclass="labelHeading">
							Welcome to Finacle Mobile Banking
						</Label>
	
						<mba:Help />
					</Panel>
	
					<mba:set var="channels" value="${INDIVIDUAL_IDS}"/>	
					<mba:choose>
						<mba:when  test="${channels.containsKey('G')}">	
							<Panel id="Main" bgimagesrc="popup_bg.png" layout="vertical" halign="center" valign="middle"
								height="75%" width="75%">
								<Panel id="Label" styleclass="Login_Panel2">
									<Label styleclass="SelfEnr_label_Question">
									User is already registered to Mobile Banking channel. Please click below to login with your credentials.
									</Label>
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
											<Button id="BtnNo" name="BtnNo" type="button" value="BtnNo"
												bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMain"
												anchor="AndroidTab_LoginRqPassword">
												Go to Login page
											</Button>
										</mba:when>
										<mba:otherwise>
											<Button id="BtnNo" name="BtnNo" type="button" value="BtnNo"
												bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMain"
												anchor="AndroidTab_LoginRq">
												Go to Login page
											</Button>
										</mba:otherwise>
									</mba:choose>
								</Panel>
							</Panel>
						</mba:when>
				
						<mba:otherwise>
							<Panel id="Main" bgimagesrc="popup_bg.png" layout="vertical" halign="center" valign="middle"
								height="75%" width="75%">
								<Panel id="Label" styleclass="Login_Panel2">
									<Label styleclass="SelfEnr_label_Question">
									You are trying to Enroll for Mobile Banking Channel. Do you want to Continue?
									</Label>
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
											<Button id="BtnNo" name="BtnNo" type="button" value="BtnNo"
												bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMain"
												 anchor="AndroidTab_LoginRqPassword">
												No
											</Button>
										</mba:when>
										<mba:otherwise>
											<Button id="BtnNo" name="BtnNo" type="button" value="BtnNo"
												bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMain"
												 anchor="AndroidTab_LoginRq">
												No
											</Button>
										</mba:otherwise>
									</mba:choose>
						
									<Button id="BtnYes" name="BtnYes" type="submit" value="BtnYes"
										bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
										Yes
									</Button>
								</Panel>
							</Panel>
						</mba:otherwise>
					</mba:choose>
				</Panel>
			</Panel>
		</Panel>
	
		<SessKey>
			<mba:out name="SESSION_KEY" object="cache" />
		</SessKey>
		<mba:mbparam />
	</Panel>

</Viewcontainer>