<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_BillPaymentSummary" layout="vertical"
	bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcTransfer_PNL_Workflow"  sepspacing="0">


		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>


		<Panel id="from" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Bills.Label.From" /></Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="FromAccount" object="cache" entity="ACCOUNTID"/>
			</Label>
		</Panel>
		<Panel id="to" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Bills.Label.To" /></Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="BILLER_NICK_NAME" object="cache" />
			</Label>


		</Panel>

		<Panel id="amount" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Bills.Label.Amount" />
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="BilAmtRq" object="cache" />
			</Label>

		</Panel>


		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Bills.Label.Date" />
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="DUE_DATE" object="cache" />
			</Label>

		</Panel>
		
		<Panel id="txndate" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Bills.Label.TxnDate" />
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="TXN_DATE" object="cache" />
			</Label>

		</Panel>

	<Panel id="remarks" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Bills.Label.Remarks" />
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="TextRemarks" object="cache" />
			</Label>
		</Panel>

		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style" />
		</Panel>

		<mba:authorization/>

		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="24"
			layout="horizontal" >
			<Button id="modifySingle" name="modifySingle" type="button" value="Login"
				 bgimagesrc="secondary_action_grey.png"
				styleclass="Button_rightGrey_TransferMain">
				<mba:message key="Bills.Button.Modify" />
				<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
				
			</Button>
			<Button id="ButtonSubmit" type="submit" value="ButtonSubmit"				 
				styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
				<mba:message key="General.Button.Submit" />
			</Button>
		</Panel>
		
		<Input type="text" id="INITOR_ACCOUNT" name="INITOR_ACCOUNT" value="<mba:out name="INITOR_ACCOUNT" object="cache"/>" hidden="1" />
		<Input type="text" id="TXN_DATE" name="TXN_DATE" value="<mba:out name="TXN_DATE" object="cache"/>" hidden="1" />
		<Input type="text" id="TXN_CRN" name="TXN_CRN" value="<mba:out name="TXN_CRN" object="cache"/>" hidden="1" />
		<Input type="text" id="TextRemarks" name="TextRemarks" value="<mba:out name="TextRemarks" object="cache"/>" hidden="1" />
	
	</Panel>
	
				
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>

</Viewcontainer>
