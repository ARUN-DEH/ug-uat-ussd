<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_SelfEnrollmentOnlineDebit" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

      
  <mba:set var="SelfenrollOnlineDetails" value="${USERDEATILSVO}"></mba:set>
			
			<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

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
			
	
					<Panel id="currency" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
								<mba:message key="Msg.debitStatus"/>	
						</Label>

					</Panel>

						<Panel id="AcOpdet_PNL_DateRange" styleclass="SelfEnrollPanel_third" layout="horizontal" sepspacing="5">

						<Label styleclass="selfEnroll_lable_left"><mba:message key="Msg.cardNumber"/></Label>

				<Input id="CardNumber1" name="CardNumber1"   type="Number" maxlength="4" styleclass="selfEnroll_testbox_small" >
				
				</Input>
			
			<Input id="CardNumber2" name="CardNumber2" type="Number" maxlength="4" styleclass="selfEnroll_testbox_small">
			
			</Input>
			
			
			<Input id="CardNumber3" name="CardNumber3" type="Number" maxlength="4" styleclass="selfEnroll_testbox_small">
			
			</Input>
			
			<Input id="CardNumber4" name="CardNumber4" type="Number" maxlength="4" styleclass="selfEnroll_testbox_small">
			
			</Input>
			

					</Panel>


				
					
					
					
						<Panel id="remarks" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Msg.nameonCard"/>
						</Label>
						<Input id="CardName" name="CardName" type="text" size="25" styleclass="BP_Text_right_TransferSmall" />
					</Panel>
					


	<Panel id="remarks" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Msg.PIN"/>
						</Label>
						<Input id="AtmPin" name="AtmPin" type="Password" size="25" maxlength="4" styleclass="BP_Text_right_TransferSmall" />
					</Panel>
					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>




 
					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal" >
						 <mba:choose>
		<mba:when test="${BUILD_TYPE eq 'Pwd'}">
						<Button id="Reset" name="Reset" type="button"  value="Login" bgimagesrc="secondary_action_grey.png"
							anchor="AndroidTab_LoginRqPassword" 
							styleclass="Button_rightGrey_TransferMain">
							<mba:message key="Selfenroll.Cancel.Button"/>
						</Button>
						</mba:when>
						<mba:otherwise>
						<Button id="Reset" name="Reset" type="button"  value="Login" bgimagesrc="secondary_action_grey.png"
							anchor="AndroidTab_LoginRq" 
							styleclass="Button_rightGrey_TransferMain">
						<mba:message key="Selfenroll.Cancel.Button"/>
						</Button>
						</mba:otherwise>
						</mba:choose>
						<Button id="__AUTHENTICATE__" name="__AUTHENTICATE__" type="submit" value="__AUTHENTICATE__" 
							bgimagesrc="primary_action_blue.png"							
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="Selfenroll.Continue.Button"/>
						</Button>
					</Panel>				
						<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_SelfEnrollmentOnlineDebit" hidden="1" />
	<Input type="text" name="CLICKED" id="CLICKED" value="LOGIN" hidden="1" /> 
						<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>

					
				</Panel>
		

	

</Viewcontainer>