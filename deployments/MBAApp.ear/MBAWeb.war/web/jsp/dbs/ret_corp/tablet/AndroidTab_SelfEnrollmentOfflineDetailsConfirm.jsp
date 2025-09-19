<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_SelfEnrollmentOfflineDetailsConfirm" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">


 
	
                  
         



			<!-- Right Panel Top -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" >

				
					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>
					
					<Panel id="from" styleclass="Transfers_Panel_Components">
<Label   halign="center" styleclass="Label_Middle">				
						<mba:message key="Selfenroll.msg.ConfirmationHeading"/>	
						</Label>

</Panel>
					<Panel id="from" styleclass="SelfEnrollPanel_third">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Selfenroll.name"/></Label>

						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
						<mba:out name="Title" object="cache"/>	<mba:out value="${USERDEATILSVO.FirstName}"/>
						<mba:out value="${USERDEATILSVO.MiddleName}"/>
						<mba:out value="${USERDEATILSVO.LastName}"/>
						</Label>
						


					</Panel>

					<Panel id="to" styleclass="SelfEnrollPanel_third">

						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Selfenroll.CIF"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							<mba:out name="CustomerId" object="cache"/>
						</Label>

					</Panel>

					<Panel id="amount" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Selfenroll.acNo"/>
						</Label>
		<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
					<mba:out name="AccountNumber" object="cache"/>
						</Label>

					</Panel>
					
					
					<Panel id="amount" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Selfenroll.gender"/>
						</Label>
		<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
				<mba:out name="Gender" object="cache"/>
						</Label>

					</Panel>



	
					<Panel id="amount" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Selfenroll.DOB"/>
						</Label>
		<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
						<mba:out name="DOB" object="cache"/>
						</Label>

					</Panel>
					
				
					
					<Panel id="amount" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Selfenroll.mobileNumber"/>
						</Label>
		
		<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
						<mba:out name="MobileNumber" object="cache"/>
						</Label>
					</Panel>
					
					
					
					<Panel id="amount" styleclass="SelfEnrollPanel_third">
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="Selfenroll.Email"/>	
						</Label>
		<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
						<mba:out name="EmailId" object="cache"/>
						</Label>

					</Panel>
					

					

	<Panel id="buttons" styleclass="SelfEnrollPanel_third"
						sepspacing="0" layout="horizontal" >
						
 
						<Button id="CancelButton" name="CancelButton" type="button" bgimagesrc="secondary_action_grey.png" value="CancelRq"
							anchor="AndroidTab_SelfEnrollmentOfflineDetails" 
							styleclass="Button_rightGrey_TransferMain">
							 <mba:message key="Selfenroll.Cancel.Button"/>
						</Button>
						<Button id="BtnContinue" name="BtnContinue" type="submit" value="BtnContinue" bgimagesrc="primary_action_blue.png"
							anchor="TestPage10" 
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="Selfenroll.Continue.Button"/>
						</Button>
					</Panel>
				
<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_SelfEnrollmentOfflineDetailsConfirm" hidden="1" />
					
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
    	<mba:mbparam/>
    		

			
				
				</Panel>

		


</Viewcontainer>