<%@ include file="CommonInclude.jsp" %>	

<Viewcontainer id="AndroidTab_ChequesChqBkReqPwd" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcTransfer_PNL_Workflow" >

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<Panel id="from" styleclass="Transfers_Panel_Components">
			<Label id="AcTransfer_LBL_FromAcc" styleclass="ACop_LBL_accDetleftAdhoc"><mba:message key="Cheques.ChqBkReq.FromAccLbl"/></Label>

			<Label id="AcTransfer_LBL_FromAccID" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="USERCHOSENACCID" object="cache" entity="ACCOUNTID" />
			</Label>
		</Panel>
		
		<Panel id="to" styleclass="Transfers_Panel_Components">
			<Label id="AcTransfer_LBL_TotalChq" styleclass="ACop_LBL_accDetleftAdhoc"><mba:message key="Cheques.ChqBkReq.TotalChqLbl"/></Label>

			<Label id="AcTransfer_LBL_Leaves" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="Leaves" object="cache"/>
			</Label>
		</Panel>

		<Panel id="amount" styleclass="Transfers_Panel_Components">
			<Label id="AcTransfer_LBL_ChargeAccLbl" styleclass="ACop_LBL_accDetleftAdhoc">
				<mba:message key="Cheques.ChqBkReq.ChargeAccLbl"/>
			</Label>

			<Label id="AcTransfer_LBL_ACCOUNTID" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="ChargeAccountIDCHK" object="cache" entity="ACCOUNTID"/>
			</Label>
		</Panel>

		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label id="AcTransfer_LBL_AddName" styleclass="ACop_LBL_accDetleftAdhoc">
				<mba:message key="Cheques.ChqBkReq.AddNameLbl"/>
			</Label>

			<Label id="AcTransfer_LBL_AddresseeName" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="AddresseeName" object="cache"/>
			</Label>
		</Panel>
		
		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label id="AcTransfer_LBL_Add1" styleclass="ACop_LBL_accDetleftAdhoc">
				<mba:message key="Cheques.ChqBkReq.Add1Lbl"/>
			</Label>

			<Label id="AcTransfer_LBL_Address1" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="Address1" object="cache"/>
			</Label>
		</Panel>
		
		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label id="AcTransfer_LBL_Add2" styleclass="ACop_LBL_accDetleftAdhoc">
				<mba:message key="Cheques.ChqBkReq.Add2Lbl"/>
			</Label>

			<Label id="AcTransfer_LBL_Address2" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="Address2" object="cache"/>
			</Label>
		</Panel>
		
		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label id="AcTransfer_LBL_City" styleclass="ACop_LBL_accDetleftAdhoc">
				<mba:message key="Cheques.ChqBkReq.CityLbl"/>
			</Label>

			<Label id="AcTransfer_LBL_Address3" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="Address3" object="cache"/>
			</Label>
		</Panel>
		
		
		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label id="AcTransfer_LBL_State" styleclass="ACop_LBL_accDetleftAdhoc">
				<mba:message key="Cheques.ChqBkReq.StateLbl"/>
			</Label>

			<Label id="AcTransfer_LBL_Address4" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="Address4" object="cache"/>
			</Label>
		</Panel>
		
		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
		</Panel>

		<mba:authorization/>		

		<Panel id="buttons" styleclass="Transfers_Panel_Components"	layout="horizontal" >
			<Button id="Modify" name="Modify" type="button" value="Modify" bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMain">
				<mba:message key="Cheques.ChqBkReq.BtnModify"/>
				<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
			</Button>
					
			
			<Button id="TransRq" name="TransRq" type="submit" value="TransRq" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="Cheques.ChqBkReq.BtnSubmit"/>
			</Button>
		</Panel>
		
		<Input type="text" id="MB_TXN_TYPE" name="MB_TXN_TYPE" value="CHK" hidden="1" />	
		<Input type="text" id="AccountID" name="AccountID" value="<mba:out value="${FROM_ACCOUNTS_NEW_FROM_ACCOUNT[ACCT]}" />" hidden="1" />	
		<Input type="text" id="Leaves" name="Leaves" value="<mba:out name="Leaves" object="cache"/>" hidden="1" />
		<Input type="text" id="ChargeAccountID" name="ChargeAccountID" value="<mba:out name="ChargeAccountIDchk_value" object="cache" />" hidden="1" />
		<Input type="text" id="AddresseeName" name="AddresseeName" value="<mba:out name="AddresseeName" object="cache"/>" hidden="1" />
		<Input type="text" id="Address1" name="Address1" value="<mba:out name="Address1" object="cache"/>" hidden="1" />
		<Input type="text" id="Address2" name="Address2" value="<mba:out name="Address2" object="cache"/>" hidden="1" />
		<Input type="text" id="Address3" name="Address3" value="<mba:out name="Address3" object="cache"/>" hidden="1" />
		<Input type="text" id="Address4" name="Address4" value="<mba:out name="Address4" object="cache"/>" hidden="1" />
		<Input type="text" id="Remarks" name="Remarks" value="<mba:out name="Remarks" object="cache"/>" hidden="1" />		
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   	<mba:mbparam/>	
	</Panel> 	
   	 
</Viewcontainer>