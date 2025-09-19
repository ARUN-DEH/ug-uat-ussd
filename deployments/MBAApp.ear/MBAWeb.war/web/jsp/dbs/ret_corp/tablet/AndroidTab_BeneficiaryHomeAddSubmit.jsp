<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BeneficiaryHomeAddSubmit" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcOpdet_PNL_Workflow" >
				
					<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
						<mba:Help/>
					</Panel>
					
					<!-- <mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set> -->

					<Panel id="BNF_PNL_BeneficiaryDetails" styleclass="BEN_PNL_bgclor" >
						<Label id="BNF_LBL_BeneficiaryDetails" styleclass="BEN_LBL_bgclorLBL"   ><mba:message key="BeneficiaryHomeAddSubmit.BeneficiaryDetails"/></Label>
						
					</Panel>	
					
					<Panel id="BNF_PNL_BeneficiaryName" styleclass="TwoColumn_LBL_generic"  >
						<Label id="BNF_LBL_BeneficiaryName" styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeAddSubmit.BeneficiaryName"/></Label>
						<Label  id="BEN_INP_HomeAddsubmit1" styleclass="ACop_LBL_accDetright"   ><mba:out name="BNF_NAME" object="cache"/></Label>
					</Panel>
					
					<Panel id="BEN_PNL_NickName" styleclass="TwoColumn_LBL_generic"  >
						<Label id="BEN_LBL_NickName" styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeAddSubmit.NickName"/></Label>
						<Label id="BEN_INP_HomeAddsubmit2"  styleclass="ACop_LBL_accDetright"   ><mba:out name="BNF_NICK_NAME" object="cache"/></Label>
					</Panel>
					
					
					
					<Panel id="BEN_PNL_AccNumber" styleclass="TwoColumn_LBL_generic" >
						<Label id="BEN_LBL_AccNumber" styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeAddSubmit.AccountNumber"/></Label>
						<Label id="BEN_INP_HomeAddsubmit3" styleclass="ACop_LBL_accDetright"   ><mba:out name="BNF_ACCT_NUMBER" object="cache" entity="ACCOUNTID"/></Label>
					</Panel>
					
					<mba:if test="${USERTYPE eq '2'}">
						<Panel id="BEN_PNL_AccessType" styleclass="TwoColumn_LBL_generic" >
							<Label id="BEN_LBL_AccessType" styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeAdd.AccessType"/></Label>
							<Label id="BEN_INP_HomeAddsubmit4" styleclass="ACop_LBL_accDetright"   ><mba:out name="ACCESS_TYPE" object="cache"/></Label>
						</Panel>	
					</mba:if>
					
					<Panel id="BEN_PNL_BranchIdentifier" styleclass="TwoColumn_LBL_generic" >

						<Label id="BEN_LBL_BranchIdentifier" styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeAddSubmit.BranchIdentifier"/></Label>

						<Label id="BEN_INP_BranchIdentifier" styleclass="ACop_LBL_accDetright"   ><mba:out name="Routing_Num" object="cache" /></Label>

					</Panel>
					
					<Panel id="BEN_PNL_ConfirmationDetailsVia" styleclass="BEN_PNL_bgclor" >
						<Label id="BEN_LBL_ConfirmationDetailsVia" styleclass="BEN_LBL_bgclorLBL"   ><mba:message key="BeneficiaryHomeAddSubmit.ConfirmationDetailsVia"/></Label>
						
					</Panel>	
					
					<mba:forEach items="${ValueObject8}" var="notificationDetails" varStatus="rowCounter">
					
						<Panel id="BEN_PNL_notificationChannel" styleclass="TwoColumn_LBL_generic" >
							<Label id="BEN_LBL_notificationChannel" styleclass="ACop_LBL_accDetleft"   >${notificationDetails.notificationChannel}</Label>
							<Label id="BEN_INP_HomeAddsubmit5" styleclass="ACop_LBL_accDetright"   >${notificationDetails.notificationAddress}</Label>
						</Panel>
					
					</mba:forEach>
					
					
					<Panel id="line" styleclass="Transfers_Panel_Components">
			       		<Image id="IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
					</Panel>
					
				 <mba:authorization/>			
					
							
					<Panel  id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

						<Button id="BeneficaryHomeAddCancelRq" name="BeneficaryHomeAddCancelRq" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_ManageBeneHome" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="BeneficiaryHomeAddSubmit.Button.Modify"/>
							
							<Events>
								<Event type="click" action="onbackkeypressed"/>
							</Events>
							
						</Button>
						
						<Button id="SubmitRq" name="SubmitRq" type="submit" value="SubmitRq" bgimagesrc="primary_action_blue.png"  styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="BeneficiaryHomeAddSubmit.Button.Submit"/>
						</Button>
					
					</Panel>
						
						<Input type="text" id="BNF_ACCESS_TYPE" name="BNF_ACCESS_TYPE" value="<mba:out name="BNF_ACCESS_TYPE" object="cache"/>" hidden="1" />
						<Input type="text" id="BNF_NAME" name="BNF_NAME" value="<mba:out name="BNF_NAME" object="cache"/>" hidden="1" />
			            <Input type="text" id="BNF_NICK_NAME" name="BNF_NICK_NAME" value="<mba:out name="BNF_NICK_NAME" object="cache"/>" hidden="1" />
			            <Input type="text" id="BNF_ACCT_NUMBER" name="BNF_ACCT_NUMBER" value="<mba:out name="BNF_ACCT_NUMBER" object="cache"/>" hidden="1" />
			            <Input type="text" id="Routing_Num" name="Routing_Num" value="<mba:out name="Routing_Num" object="cache"/>" hidden="1" />
			            <Input type="text" id="NOTIFICATION_CHANNEL1" name="NOTIFICATION_CHANNEL1"  value="<mba:out name="NOTIFICATION_CHANNEL1" object="cache"/>" hidden="1" />
			            <Input type="text" id="NOTIFICATION_CHANNEL2" name="NOTIFICATION_CHANNEL2" value="<mba:out name="NOTIFICATION_CHANNEL2" object="cache"/>" hidden="1" />
			            <Input type="text" id="NOTIFICATION_CHANNEL3" name="NOTIFICATION_CHANNEL3" value="<mba:out name="NOTIFICATION_CHANNEL3" object="cache"/>" hidden="1" />
			            <Input type="text" id="NOTIFICATION_CHANNEL4" name="NOTIFICATION_CHANNEL4" value="<mba:out name="NOTIFICATION_CHANNEL4" object="cache"/>" hidden="1" />
			            <Input type="text" id="NOTIFICATION_CHANNEL5" name="NOTIFICATION_CHANNEL5" value="<mba:out name="NOTIFICATION_CHANNEL5" object="cache"/>" hidden="1" />
			            <Input type="text" id="NOTIFICATION_CHANNEL6" name="NOTIFICATION_CHANNEL6" value="<mba:out name="NOTIFICATION_CHANNEL6" object="cache"/>" hidden="1" />
			
			            <Input type="text" id="NOTIFICATION_ADDRESS1" name="NOTIFICATION_ADDRESS1" value="<mba:out name="NOTIFICATION_ADDRESS1" object="cache"/>" hidden="1" />
						<Input type="text" id="NOTIFICATION_ADDRESS2" name="NOTIFICATION_ADDRESS2" value="<mba:out name="NOTIFICATION_ADDRESS2" object="cache"/>" hidden="1" />
			            <Input type="text" id="NOTIFICATION_ADDRESS3" name="NOTIFICATION_ADDRESS3" value="<mba:out name="NOTIFICATION_ADDRESS3" object="cache"/>" hidden="1" />
			            <Input type="text" id="NOTIFICATION_ADDRESS4" name="NOTIFICATION_ADDRESS4" value="<mba:out name="NOTIFICATION_ADDRESS4" object="cache"/>" hidden="1" />
						<Input type="text" id="NOTIFICATION_ADDRESS5" name="NOTIFICATION_ADDRESS5" value="<mba:out name="NOTIFICATION_ADDRESS5" object="cache"/>" hidden="1" />
			            <Input type="text" id="NOTIFICATION_ADDRESS6" name="NOTIFICATION_ADDRESS6" value="<mba:out name="NOTIFICATION_ADDRESS6" object="cache"/>" hidden="1" />
			
			
				</Panel>
				
		
			            
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
</Viewcontainer>


	
	
