<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_SelfEnrollmentInquireDetailsConfirm" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

  	
			<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>



<Panel id="from" styleclass="Transfers_Panel_Components">
<Label  styleclass="Label_Middle" halign="center">				
							<mba:message key="SelfEnroll.authmsg"/>
						</Label>

</Panel>
			
<Panel id="from" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.reqID"/></Label>

						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							<mba:out value="${REQUEST_ID_OUTPUT}"/>
						</Label>
						


					</Panel>
					<Panel id="from" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.msg.request"/></Label>

						<Label styleclass="ACop_LBL_accDetRightTransfer"> <mba:message key="Msg.Offline"/>
						</Label>
						
					</Panel>


	<Panel id="from" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Msg.date"/></Label>

						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
						<mba:out value="${REQUEST_DATE}"/>
						</Label>
						
					</Panel>
					
					
						<Panel id="from" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Msg.status"/></Label>

						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
						<mba:message key="Selfenroll.msg.Approved"/>
						</Label>
						
					</Panel>
					<Panel id="from" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.name"/></Label>

						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							<mba:out value="${USERDEATILSVO.firstName}"/> <mba:out value="${USERDEATILSVO.middleName}"/> <mba:out value="${USERDEATILSVO.lastName}"/>
						</Label>
						
					</Panel>


	<Panel id="from" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.CIF"/></Label>

						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							<mba:out value="${USERDEATILSVO.customerId}"/>
						</Label>
						
					</Panel>


<Panel id="from" styleclass="SelfEnrollPanel_third">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.acNo"/></Label>

						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							<mba:out value="${USERDEATILSVO.accountId}"/>
						</Label>
						
					</Panel>




<Panel id="from" styleclass="SelfEnrollPanel_third" >

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.gender"/></Label>

						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							<mba:if test="${USERDEATILSVO.gender eq 'M'}">
							<mba:message key="Selfenroll.Male"/>
						</mba:if>
						<mba:if test="${USERDEATILSVO.gender eq 'F'}">
							<mba:message key="Selfenroll.Female"/>
						</mba:if>
						</Label>
						
					</Panel>




<Panel id="from" styleclass="SelfEnrollPanel_third">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.DOB"/></Label>

						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							<mba:out value="${USERDEATILSVO.dob}"/>
						</Label>
						
					</Panel>
					
					
					
<Panel id="from" styleclass="SelfEnrollPanel_third">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.mobileNumber"/></Label>

						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							<mba:out value="${USERDEATILSVO.mobileNumber}"/>
						</Label>
						
					</Panel>
					
					<Panel id="from" styleclass="SelfEnrollPanel_third">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.Email"/></Label>

						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
								<mba:out value="${USERDEATILSVO.emailId}"/>
						</Label>
						
					</Panel>
					
	
					<Panel id="buttons" styleclass="SelfEnrollPanel_third"
						sepspacing="0" layout="horizontal" >
									
   <mba:choose>
		<mba:when test="${BUILD_TYPE eq 'Pwd'}">
						<Button id="CancelButton" name="CancelButton" type="button"  value="Login" bgimagesrc="secondary_action_grey.png"
							anchor="AndroidTab_LoginRqPassword" 
							styleclass="Button_rightGrey_TransferMain">
							<mba:message key="Selfenroll.Cancel.Button"/>
						</Button>
						
						</mba:when>
        <mba:otherwise>
        <Button id="CancelButton" name="CancelButton" type="button"  value="Login" bgimagesrc="secondary_action_grey.png"
							anchor="AndroidTab_LoginRq" 
							styleclass="Button_rightGrey_TransferMain">
							<mba:message key="Selfenroll.Cancel.Button"/>
						</Button>
        </mba:otherwise>  
    	</mba:choose>  
						<Button id="ContinueButton" name="ContinueButton" type="submit" value="Login" 
							bgimagesrc="primary_action_blue.png"							
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="Selfenroll.Continue.Button"/>
						</Button>
					</Panel>				
					<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_SelfEnrollmentInquireDetailsConfirm" hidden="1" />
			<Input type="text" name="CLICKED" id="CLICKED" value="LOGIN" hidden="1" /> 		
						<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
				</Panel>
		

		

	
</Viewcontainer>