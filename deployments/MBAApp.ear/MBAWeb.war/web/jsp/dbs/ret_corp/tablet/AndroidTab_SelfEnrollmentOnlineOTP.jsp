<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_SelfEnrollmentOnlineOTP" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
  <mba:set var="SelfenrollOnlineDetails" value="${USERDEATILSVO}"></mba:set>

				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" >

				
					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>
					<Panel id="from" styleclass="Transfers_Panel_Components">
<Label  styleclass="Label_Middle" halign="center">				
							<mba:message key="Selfenroll.status"/><mba:message key="Selfenroll.Centermsg"/>
						</Label>

</Panel>
					
					<Panel id="from" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.name"/></Label>

						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
						<mba:out name="Title" object="cache"/>	<mba:out value="${USERDEATILSVO.firstName}"/> <mba:out value="${USERDEATILSVO.middleName}"/> <mba:out value="${USERDEATILSVO.lastName}"/>
						</Label>
						


					</Panel>

					<Panel id="to" styleclass="SelfEnrollPanel_third">

						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Selfenroll.CIF"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							<mba:out value="${USERDEATILSVO.customerId}"/>
						</Label>

					</Panel>

					<Panel id="amount" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
								<mba:message key="Selfenroll.acNo"/>
						</Label>
		<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
						<mba:out value="${USERDEATILSVO.accountId}"/>
						</Label>

					</Panel>
					
					
					<Panel id="amount" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Selfenroll.gender"/>	
						</Label>
		<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
				<mba:out value="${SelfenrollOnlineDetails.gender}"/>
						</Label>

					</Panel>



	
					<Panel id="amount" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Selfenroll.DOB"/>
						</Label>
		<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
						<mba:out value="${USERDEATILSVO.dob}"/>
						</Label>

					</Panel>
					
							
				
					
					<Panel id="amount" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Selfenroll.mobileNumber"/>
						</Label>
		
		<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
						<mba:out value="${USERDEATILSVO.mobileNumber}"/>
						</Label>
					</Panel>
					
					
					
					<Panel id="amount" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Selfenroll.Email"/>	
						</Label>
		<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
						<mba:out value="${USERDEATILSVO.emailId}"/>
						</Label>

					</Panel>
					
					
					
				
				
					<Panel id="amount"  layout="horizontal" styleclass="SelfEnrollPanel_third"  sepspacing="0" >
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Selfenroll.SMSOTP"/>
						</Label>
		<Input id="OTP" name="OTP" type="password" styleclass="SelfEnr_TXTBox_Small" marginleft="33.5%"/>
		<Button id="BtnGenerateOTP" name="BtnGenerateOTP" type="submit" value="BtnGenerateOTP"  styleclass="Login_BlueButton_Small" bgimagesrc="primary_action_blue.png" anchor="#OTP_dialog">
		<mba:message key="Selfenroll.GenerateOTP"/>
		</Button>

					</Panel>
					

	<Panel id="buttons" styleclass="SelfEnrollPanel_third"
						sepspacing="0" layout="horizontal" >
					<mba:choose>
						<mba:when test="${BUILDTYPE eq 'PWD'}">
          					<Button id="Cancel" name="Cancel" type="button"  anchor="AndroidTab_LoginRqPassword"  bgimagesrc="secondary_action_grey.png"
								styleclass="Button_rightGrey_TransferMain">
								<mba:message key="Selfenroll.Cancel.Button"/>
							</Button>
						</mba:when>
						<mba:otherwise>
							<Button id="Cancel" name="Cancel" type="button"  anchor="AndroidTab_LoginRq" bgimagesrc="secondary_action_grey.png"
								styleclass="Button_rightGrey_TransferMain">
								<mba:message key="Selfenroll.Cancel.Button"/>
							</Button>
						</mba:otherwise>
					</mba:choose>		
						<Button id="BtnContinue" name="BtnContinue" type="submit" value="BtnContinue" bgimagesrc="primary_action_blue.png"
							anchor="TestPage10" 
							 styleclass="Button_rightGrey_TransferMainRight">
								<mba:message key="Selfenroll.Continue.Button"/>
						</Button>
					</Panel>
				<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_SelfEnrollmentOnlineOTP" hidden="1" />
				<Input type="text" name="CLICKED" id="CLICKED" value="LOGIN" hidden="1" />

						<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
    	<mba:mbparam/>


				
				</Panel>

	
	
				

</Viewcontainer>