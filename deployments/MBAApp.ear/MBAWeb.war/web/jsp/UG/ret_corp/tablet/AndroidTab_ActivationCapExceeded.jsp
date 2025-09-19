<%@ include file="CommonInclude.jsp"%>

<mba:cget var="maxActiveDevices" name="MAX_ACTIVE_DEVICES" />

<Viewcontainer id="AndroidTab_ActivationCapExceeded"
	layout="vertical" bgimagesrc="fb_login_bg.png">

	<Panel id="AcOpDet_PNL_mastercanvas" layout="vertical"
		styleclass="Page_PNL_mastercanvas" sepspacing="0">

		<Panel id="AcOpDet_PNL_Header" styleclass="Title_PNL_header"
			sepspacing="0">

			<Image imagesrc="fb_titlebar.png" umeenabled="false"
				styleclass="Title_IMG_titleBack" />
			<Image imagesrc="logo.png" umeenabled="false" styleclass="Title_IMG_Logo" />

			<Panel styleclass="Title_PNL_leftpnl">
				<Button id="Title_leftbtn" type="button" anchor="AndroidTab_LoanAcTransHist"
					styleclass="Title_BTN_leftBtn"></Button>
				<Image styleclass="Title_IMG_leftimg" imagesrc="dashboard_icon.png"
					umeenabled="false" />
			</Panel>

			<Button id="Title_rightBtn" type="button" styleclass="Title_BTN_rightBtn"
				value="Login" anchor="AndroidTab_LoanAcTransHist"></Button>
			<Image styleclass="Title_IMG_rightimg" imagesrc="logout_icon.png"
				umeenabled="false" />

		</Panel>


		<Panel id="Activation_Body" layout="horizontal" width="100%"
			left="0%" sepspacing="0">

			<%@ include file="AndroidTab_NonLoggedinQuicklink.jsp" %>
			
			<!-- Right Panel Top -->
			<Panel id="BodyPanel" bgimagesrc="bg.jpg" sepspacing="0" height="100%">
			
				<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
				</Panel>
			
				<!-- Panel for Welcome text -->

				<Panel id="WelcomeTXT" layout="vertical" styleclass="Login_WelcomePanel"
					sepspacing="0">

					<Label styleclass="Login_BoldLabel1">
						<mba:message key="ActSuccess.WelcomeLabel" />
					</Label>
					<Label styleclass="Login_BoldLabel2">
						<mba:message key="ActSuccess.WelcomeLabel1" />
					</Label>

				</Panel>


				<!-- Popup bottom panel -->
				<Panel id="PopupPanel" layout="vertical" styleclass="Login_PopupBox"
					bgimagesrc="popup_bg.png" sepspacing="0">
					<!-- <Image imagesrc="popup_bg.png" umeenabled="false" width="100%" 
						height="100%"/> -->

					<!-- Panel for 1st label -->

					<Panel id="label1" styleclass="Login_Success_label"
						sepspacing="0">
						<Panel id="label1" styleclass="Login_Success_label1"
							sepspacing="0">
							<Image id="successimage" imagesrc="success_icon.png"
								umeenabled="false" styleclass="LoginSuccess_Image" />


							<Label id="Label1" styleclass="LoginSuccess_Label">
								<mba:message key="ManageDevices.Label.devCapEx1" />${maxActiveDevices}<mba:message key="ManageDevices.Label.devCapEx2" />
							</Label>
						</Panel>

					</Panel>


					<!-- Forline -->
					<Panel id="label4" styleclass="LoginSuccess_Line" sepspacing="0">
						<Image id="line" imagesrc="fb_billpay_page_seperator.png"
							umeenabled="false" styleclass="Login_BuleSeparator" />
					</Panel>

					<Panel id="Panel2but" layout="horizontal" sepspacing="0"
						styleclass="Login_Panel_Buttons_Username">
						<!-- <Panel id="label4" width="100%" height="100%" halign="center" 
							sepspacing="0" bgcolor="#CC0000" margintop="134dp" > -->


						<mba:choose>
							<mba:when test="${USER_TYPE eq '1'}">
								<Button id="Cancel" type="button" value="Cancel" name="Cancel"
									anchor="AndroidTab_LoginRq" styleclass="Login_GreyButton_Small"
									bgimagesrc="secondary_action_grey.png">
									<mba:message key="General.Button.Cancel" />
								</Button>
							</mba:when>
							<mba:otherwise>
								<Button id="Cancel" type="button" value="Cancel" name="Cancel"
									anchor="AndroidTab_CorpLoginRq" styleclass="Login_GreyButton_Small"
									bgimagesrc="secondary_action_grey.png">
									<mba:message key="General.Button.Cancel" />
								</Button>
							</mba:otherwise>
						</mba:choose>

						<Button id="Confirm" type="submit" value="Confirm" name="Confirm"
							styleclass="Login_BlueButton_Small" bgimagesrc="primary_action_blue.png" >
							<mba:message key="General.Button.Proceed" />
						</Button>
					</Panel>
				</Panel>
			</Panel>
		</Panel>
	</Panel>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

</Viewcontainer>
