<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_BeneficiaryHomeSubmit" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
	
	<Panel id="AcOpdet_PNL_Workflow" >
				
					<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
						<mba:Help/>
					</Panel>
					
					<mba:set var="benfDetail" value="${ValueObject3}"/>	
					
					<Panel id="BEN_PNL_Name" styleclass="TwoColumn_LBL_generic"  >
						<Label id="BEN_LBL_Name" styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeCont.BeneficiaryName"/></Label>
						<Label id="BEN_LBL_Homesubmit1"  styleclass="ACop_LBL_accDetright"   ><mba:out value="${benfDetail.benfName}" /></Label>
					</Panel>
					
					<Panel id="BEN_PNL_NickName" styleclass="TwoColumn_LBL_generic"  >
						<Label id="BEN_LBL_NickName" styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeModify.NickName"/></Label>
						<Label id="BNF_NICK_NAME"  styleclass="ACop_LBL_accDetright"   ><mba:out name="BNF_NICK_NAME" object="cache"/></Label>
					</Panel>
					
					<Panel id="BEN_PNL_Bankname" styleclass="TwoColumn_LBL_generic" >
						<Label id="BEN_LBL_Bankname" styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeCont.Bankname"/></Label>
						<Label id="BEN_LBL_Homesubmit3" styleclass="ACop_LBL_accDetright"   ><mba:out value="${benfDetail.bnfBankName}" /></Label>
					</Panel>
					
					<Panel id="BEN_PNL_AccountNumber" styleclass="TwoColumn_LBL_generic" >
						<Label id="BEN_LBL_AccountNumber" styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeCont.AccountNumber"/></Label>
						<Label id="BEN_LBL_Homesubmit4" styleclass="ACop_LBL_accDetright"   ><mba:out value="${benfDetail.benfAccountNo}" entity="ACCOUNTID"/></Label>
					</Panel>
					
					<mba:if test="${USERTYPE eq '2'}">
						<Panel id="BEN_PNL_AccessType" styleclass="TwoColumn_LBL_generic" >
							<Label id="BEN_LBL_AccessType" styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeCont.AccessType"/></Label>
							<Label id="BEN_INP_HomeAddsubmit4" styleclass="ACop_LBL_accDetright"   ><mba:out name="ACCESS_TYPE" object="cache"/></Label>
						</Panel>	
					</mba:if>
					
					
					
					<Panel id="BEN_PNL_ConfirmationDetailsVia" styleclass="BEN_PNL_bgclor" >
						<Label id="BEN_LBL_ConfirmationDetailsVia" styleclass="BEN_LBL_bgclorLBL"   ><mba:message key="BeneficiaryHomeCont.ConfirmationDetailsVia"/></Label>
						
					</Panel>	
						
					<Panel id="BEN_PNL_Channel_Address" styleclass="TwoColumn_LBL_generic" >
						<Label id="BEN_LBL_Channel" styleclass="BEN_LBL_accDetleftBold"   ><mba:message key="BeneficiaryHomeCont.Channel"/></Label>
						<Label id="BEN_LBL_Address" styleclass="BEN_LBL_accDetrightBold"   ><mba:message key="BeneficiaryHomeCont.Address"/></Label>
					</Panel>
					
					<mba:forEach items="${ValueObject8}" var="notificationDetails" varStatus="rowCounter">
					<Panel id="BEN_PNL_notificationAddress" styleclass="TwoColumn_LBL_generic" >
						<Label id="BEN_LBL_notificationAddress" styleclass="ACop_LBL_accDetleft"   >${notificationDetails.notificationChannel}</Label>
						<Label id="BEN_LBL_Homesubmit5" styleclass="ACop_LBL_accDetright"   >${notificationDetails.notificationAddress}</Label>
					</Panel>
					</mba:forEach>
					
					<Panel id="line" styleclass="Transfers_Panel_Components">
			       		<Image id="IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
					</Panel> 
					
					<mba:authorization/>
							
						
					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

						<Button id="CancelRq" name="CancelRq" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_BeneficaryHomeDetails&amp;position=<mba:out value="0"/>" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="BeneficiaryHomeModify.Button.Modify"/>
						</Button>
						
						<Button id="SubmitModifyRq" name="SubmitModifyRq" type="submit" value="Login" bgimagesrc="primary_action_blue.png"  styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="BeneficiaryHomeCont.Button.Submit"/>
						</Button>
					
					</Panel>
					
						<Input type="text" id="BNF_ACCESS_TYPE" name="BNF_ACCESS_TYPE" value="<mba:out name="BNF_ACCESS_TYPE" object="cache"/>" hidden="1" />
						<Input type="text" id="BEN_LBL_homeModifylbl1" name="BEN_LBL_homeModifylbl1"  value="<mba:out value="${benfDetail.benfName}" />" hidden="1" />
			            <Input type="text" id="BNF_NICK_NAME" name="BNF_NICK_NAME" value="<mba:out name="BNF_NICK_NAME" object="cache"/>" hidden="1" />
			            <Input type="text" id="BEN_LBL_homeModifylbl3" name="BEN_LBL_homeModifylbl3" value="<mba:out value="${benfDetail.benfEntityType}" />" hidden="1" />
						<Input type="text" id="BEN_LBL_homeModifylbl4" name="BEN_LBL_homeModifylbl4" value="<mba:out value="${benfDetail.benfAccountNo}" />" hidden="1" />
			            <Input type="text" id="BEN_LBL_homeModifylbl5" name="BEN_LBL_homeModifylbl5" value="<mba:out value="${benfDetail.bnfBankName}" />" hidden="1" />
			            <Input type="text" id="BEN_LBL_homeModifylbl6" name="BEN_LBL_homeModifylbl6" value="<mba:out value="${benfDetail.bnfOtherBankBranch}" />" hidden="1" />
			            
			            <Input type="text" id="NOTIFICATION_CHANNEL1" name="NOTIFICATION_CHANNEL1" value="<mba:out name="NOTIFICATION_CHANNEL1" object="cache"/>" hidden="1" />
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
						
				<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
				<mba:mbparam/>	
				</Panel>

</Viewcontainer>


	
	
