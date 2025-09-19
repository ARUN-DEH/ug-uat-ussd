<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BeneficiaryOtherBankContinue_Branch" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcOpdet_PNL_Workflow" >
				
					<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
					<mba:Help/>
					</Panel>
					
					<Panel id="BEN_PNL_BankDetails" styleclass="BEN_PNL_bgclor" >
						<Label id="BEN_LBL_BankDetails" styleclass="BEN_LBL_bgclorLBL"   ><mba:message key="BeneficiaryOtherAdd.BeneficiaryBankDetails"/></Label>
						
					</Panel>	
					
					<Panel id="BEN_PNL_Bank" styleclass="TwoColumn_LBL_generic" >
					
						<Label id="BEN_LBL_Bank" styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryOtherAdd.Bank"/></Label>
						<Select id="BankName" name="BankName" styleclass="BLCont_INP_Select" viewmode="picker">
							
							
							<mba:forEach items="${ValueObject4}" var="bank" varStatus="bankIndex" >																			
										<Option value="${bank.institutionNames}"> 										
											<mba:out value="${bank.institutionNames}" />
										</Option>										
							</mba:forEach>
							
						</Select>
					</Panel>	
					
					
					<Panel id="BEN_LBL_BRANCHIDENT" styleclass="TwoColumn_LBL_generic" >

						<Label styleclass="ACop_LBL_accDetleft"   ><mba:message key="BeneficiaryHomeOther.BrackIdentifier"/> </Label>

						<Input id="Routing_Num" name="Routing_Num" type="text"  placeholder="" styleclass="BL_INP_inputTop" />

					</Panel>
					
					<Panel id="BEN_PNL_ConfirmationDetailVia" styleclass="BEN_PNL_bgclor" >
						<Label id="BEN_LBL_ConfirmationDetailVia" styleclass="BEN_LBL_bgclorLBL"   ><mba:message key="BeneficiaryOtherAdd.ConfirmationDetailVia"/></Label>
						
					</Panel>	
					
					
					<Panel id="BEN_PNL_Channel_Address" styleclass="TwoColumn_LBL_generic" >
						<Label id="BEN_LBL_Channel" styleclass="BEN_LBL_accDetleftBold"   ><mba:message key="BeneficiaryOtherAdd.Channel"/></Label>
						<Label id="BEN_LBL_Address" styleclass="BEN_LBL_accDetrightBold"   ><mba:message key="BeneficiaryOtherAdd.Address"/></Label>
					</Panel>
					
					
					
					
					<Panel id="BEN_PNL_NOTIFICATION_CHANNEL1" styleclass="TwoColumn_LBL_generic" >
					
						<Select id="NOTIFICATION_CHANNEL1" name="NOTIFICATION_CHANNEL1" styleclass="BENCont_INP_Select"  viewmode="picker">
							<Option selected="1" value="">Select</Option>
							<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
						</Select>
						<Input id="NOTIFICATION_ADDRESS1" name="NOTIFICATION_ADDRESS1" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
					
					<Panel id="BEN_PNL_NOTIFICATION_CHANNEL2" styleclass="TwoColumn_LBL_generic" >
					
							<Select id="NOTIFICATION_CHANNEL2" name="NOTIFICATION_CHANNEL2" styleclass="BENCont_INP_Select"  viewmode="picker">
								<Option selected="1" value="">Select</Option>
								<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
							</Select>
							<Input id="NOTIFICATION_ADDRESS2" name="NOTIFICATION_ADDRESS2" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
					
					<Panel id="BEN_PNL_CNOTIFICATION_CHANNEL3" styleclass="TwoColumn_LBL_generic" >
					
						<Select id="NOTIFICATION_CHANNEL3" name="NOTIFICATION_CHANNEL3" styleclass="BENCont_INP_Select"  viewmode="picker">
							<Option selected="1" value="">Select</Option>
							<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
						</Select>
						<Input id="NOTIFICATION_ADDRESS3" name="NOTIFICATION_ADDRESS3" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
						</Panel>
					
					<Panel id="BEN_PNL_CNOTIFICATION_CHANNEL4" styleclass="TwoColumn_LBL_generic" >
					
						<Select id="NOTIFICATION_CHANNEL4" name="NOTIFICATION_CHANNEL4" styleclass="BENCont_INP_Select"  viewmode="picker">
							<Option selected="1" value="">Select</Option>
							<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
						</Select>
						<Input id="NOTIFICATION_ADDRESS4" name="NOTIFICATION_ADDRESS4" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
					
					<Panel id="BEN_PNL_CNOTIFICATION_CHANNEL5" styleclass="TwoColumn_LBL_generic" >
					
						<Select id="NOTIFICATION_CHANNEL5" name="NOTIFICATION_CHANNEL5" styleclass="BENCont_INP_Select"  viewmode="picker">
							<Option selected="1" value="">Select</Option>
							<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
						</Select>
						<Input id="NOTIFICATION_ADDRESS5" name="NOTIFICATION_ADDRESS5" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
					
					<Panel id="BEN_PNL_CNOTIFICATION_CHANNEL6" styleclass="TwoColumn_LBL_generic" >
					
						<Select id="NOTIFICATION_CHANNEL6" name="NOTIFICATION_CHANNEL6" styleclass="BENCont_INP_Select"  viewmode="picker">
							<Option selected="1" value="">Select</Option>
							<Option value="SMS">SMS</Option>
							<Option value="Email">Email</Option>
							<Option value="Fax">Fax</Option>
						</Select>
						<Input id="NOTIFICATION_ADDRESS6" name="NOTIFICATION_ADDRESS6" type="text"  placeholder="" styleclass="BL_INP_inputTop" />
					</Panel>
 					
					
					<Panel id="line" styleclass="Transfers_Panel_Components">
			       		<Image id="IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
					</Panel> 
					
						
					<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

						<Button id="CancelRq" name="CancelRq" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_ManageBeneOther" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="BeneficiaryOtherAdd.Button.Reset"/>
						</Button>
						
						<Button id="ContinueRq" name="ContinueRq" type="submit" value="Login" bgimagesrc="primary_action_blue.png"  styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="BeneficiaryOtherAdd.Button.Continue"/>
						</Button>
					
					</Panel>
						
						<Input type="text" id="BNF_ACCESS_TYPE" name="BNF_ACCESS_TYPE" value="<mba:out name="BNF_ACCESS_TYPE" object="cache"/>" hidden="1" />
						<Input type="text" id="BNF_NAME" name="BNF_NAME" value="<mba:out name="BNF_NAME" object="cache"/>" hidden="1" />
			            <Input type="text" id="BNF_NICK_NAME" name="BNF_NICK_NAME" value="<mba:out name="BNF_NICK_NAME" object="cache"/>" hidden="1" />
			            <Input type="text" id="BNF_ACCT_NUMBER" name="BNF_ACCT_NUMBER" value="<mba:out name="BNF_ACCT_NUMBER" object="cache"/>" hidden="1" />
						<Input type="text" id="BNF_ACCOUNT_TYPE" name="BNF_ACCOUNT_TYPE" value="<mba:out name="BNF_ACCOUNT_TYPE" object="cache"/>" hidden="1" />
			            <Input type="text" id="BNF_ACCT_CRN" name="BNF_ACCT_CRN" value="<mba:out name="BNF_ACCT_CRN" object="cache"/>" hidden="1" />
			            <Input type="text"  id="BNF_NETWORK_TYPE" name="BNF_NETWORK_TYPE" value="<mba:out name="BNF_NETWORK_TYPE" object="cache"/>" hidden="1" />

						
			            
					<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
					<mba:mbparam/>
					
				</Panel>
	
</Viewcontainer>


	
	

