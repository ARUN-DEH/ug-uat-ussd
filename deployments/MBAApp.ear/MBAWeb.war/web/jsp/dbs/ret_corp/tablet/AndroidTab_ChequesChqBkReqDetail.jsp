<%@ include file="CommonInclude.jsp" %>	

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<c:set var="ACCT" value="${requestScope['UI_CACHE_MANAGER'].cache['ACCT']}" />

<Viewcontainer id="AndroidTab_ChequesChqBkReqDetail" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">			

				<Panel id="AcTransfer_PNL_Workflow">
			
        			<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>

					<Panel id="from" styleclass="Transfers_Panel_Components">
						<Label id="ACop_LBL_ACCOUNT" styleclass="ACop_LBL_accDetleftAdhoc"><mba:message key="Cheques.ChqBkReq.FromAccLbl"/></Label>						
						<Label id="ACop_LBL_ACCOUNTID" styleclass="ACop_LBL_accDetright"   >
							<mba:out value="${ValueObject1[ACCT].accountNumber}" entity="ACCOUNTID"/>
						</Label>
					</Panel>

					<Panel id="to" styleclass="Transfers_Panel_Components">
						<Label id="ACop_LBL_TotalChqLbl" styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.TotalChqLbl"/>
						</Label>
						
						<Select id="Leaves" name="Leaves" viewmode="picker" placeholder="Select" styleclass="Transfers_Dropdown_ServiceBig">
							<mba:out name="NO_OF_CHEQ_NEW_CHEQ_TABLET" object="cache"/>
						</Select>
					</Panel>

					<Panel id="chargeAccount" name="chargeAccount" styleclass="Transfers_Panel_Components">
						<Label id="ACop_LBL_ChargeAccLbl" styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.ChargeAccLbl"/>
						</Label>

						<Select id="ChargeAccountID" name="ChargeAccountID" viewmode="picker" placeholder="Select" styleclass="Transfers_Dropdown_ServiceBig">
							<mba:out name="FROM_ACCOUNTS_NEW_CHEQ_TABLET" object="cache"/>
						</Select>
					</Panel>

					<Panel id="currency" styleclass="Transfers_Panel_Components">
						<Label id="ACop_LBL_AddNameLbl" styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.AddNameLbl"/>
						</Label>

						<Input id="AddresseeName" name="AddresseeName" type="text" styleclass="BP_Text_right_ServiceBig" />
					</Panel>
		
					<Panel id="frequency" styleclass="Transfers_Panel_Components">
						<Label id="ACop_LBL_Add1Lbl" styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.Add1Lbl"/>
						</Label>
						
						<Input id="Address1" name="Address1" type="text" styleclass="BP_Text_right_ServiceBig" />
					</Panel>
					
					<Panel id="days" styleclass="Transfers_Panel_Components">
						<Label id="ACop_LBL_Add2Lbl" styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.Add2Lbl"/>
						</Label>

						<Input id="Address2" name="Address2" type="text" styleclass="BP_Text_right_ServiceBig" />
					</Panel>
					
					<Panel id="date" styleclass="Transfers_Panel_Components">
						<Label id="ACop_LBL_City" styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.CityLbl"/>
						</Label>

						<Input id="Address3" name="Address3"  type="text" styleclass="BP_Text_right_ServiceBig" />
					</Panel>
					
					<Panel id="state" styleclass="Transfers_Panel_Components">
						<Label id="ACop_LBL_State" styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.StateLbl"/>
						</Label>

						<Input id="Address4" name="Address4" type="text" styleclass="BP_Text_right_ServiceBig" />
					</Panel>
				
					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image id="IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>			
					
					<Panel id="remarks" styleclass="Transfers_Panel_Components">
						<Label id="ACop_LBL_Remarks" styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.TxnRemarksLbl"/>
						</Label>
						
						<Input id="Remarks" name="Remarks" type="text" styleclass="BP_Text_right_ServiceBig" />
					</Panel>

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image id="IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>

				<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
					<Button id="Reset" name="Reset" type="button" value="Reset" bgimagesrc="secondary_action_grey.png" anchor="AndroidTab_ChequesChqBkReqDisplay&amp;TYPE=OPR&amp;menuId=CHQINQ&amp;CLICKED=CHQBKREQ&amp;ACCT=${ACCT}" styleclass="Button_rightGrey_TransferMain">
						<mba:message key="Cheques.ChqBkReq.BtnReset"/>
					</Button>						
					<Button id="SubmitOfflineRq" name="SubmitOfflineRq" type="submit" value="SubmitOfflineRq" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
						<mba:message key="Cheques.ChqBkReq.BtnContinue"/>
					</Button>
				</Panel>
			
			<Input type="text" id="HiddenHead" name="HiddenHead" value="New Chequebook request" hidden="1" />
			<Input type="text" id="REQUESTID" name="REQUESTID" value="CHK" hidden="1" />
			<Input type="text" id="SELECT_ID" name="SELECT_ID" value="${ACCT}" />" hidden="1" />
			<Input type="text" id="ACCT" name="ACCT" value="<mba:out value="${ACCT}" />"  hidden="1" />	
			<Input type="text" id="USERCHOSENACCID" name="USERCHOSENACCID" value="<mba:out value="${ValueObject1[ACCT].accountNumber}" object="USERCHOSENACCID"/>" hidden="1" />			
			<Input type="text" id="AccountID" name="AccountID" value="<mba:out value="${FROM_ACCOUNTS_NEW_FROM_ACCOUNT[ACCT]}" />" hidden="1" />
			
			
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
   	<mba:mbparam/>
	</Panel> 
	
	
   	 
</Viewcontainer>