<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_PaymentSinglePswd" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcTransfer_PNL_Workflow" >


		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>


		<Panel id="from" styleclass="Transfers_Panel_Components">

			<Label id="Payment_LBL_FROM" styleclass="ACop_LBL_accDetleft"><mba:message key="PaymentSingle.FromLabel"/></Label>

			<Label id="Payment_LBL_FROM_ACC" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="FROM_ACCOUNT" object="cache" entity="ACCOUNTID"/>
			</Label>
			 

		</Panel>
		
		<Panel id="to" styleclass="Transfers_Panel_Components">

			<Label id="Payment_LBL_TO" styleclass="ACop_LBL_accDetleft"><mba:message key="PaymentSingle.ToLabel"/></Label>

			<Label id="Payment_LBL_TO_ACC" styleclass="ACop_LBL_accDetRightTransfer">
					<mba:out name="TO_ACCOUNT" object="cache" />
			</Label>


		</Panel>

		<Panel id="amount" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_Amount" styleclass="ACop_LBL_accDetleft">
				<mba:message key="PaymentSingle.AmtLabel"/>
			</Label>

			<Label id="Payment_LBL_AMT_Display" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="AMT_CUR_DISP" object="cache" />
			</Label>

		</Panel>


		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_DATE" styleclass="ACop_LBL_accDetleft">
				<mba:message key="PaymentSingle.DateLabel"/>
			</Label>

			<Label id="Payment_LBL_TXN_DATE" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="TXN_DATE" object="cache" />
			</Label>

		</Panel>


			<Panel id="Txncurrency" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_CURRENCY" styleclass="ACop_LBL_accDetleft">
				<mba:message key="PaymentSingle.CurrLabel"/>
			</Label>

			<Label id="Payment_LBL_TXN_CRN" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="TXN_CRN" object="cache" />
			</Label>
		</Panel>

		
		
		<Panel id="remarks" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_Remarks" styleclass="ACop_LBL_accDetleft">
				<mba:message key="PaymentSingle.RemarksLabel"/>
			</Label>
			
			<Label id="Payment_LBL_Remarks_Val" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="REMARKS" object="cache" />
			</Label>
		</Panel>

		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="Payment_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style" />

		</Panel>

		 <mba:authorization/>



		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="24"
			layout="horizontal" >
			<Button id="modifySingle" name="modifySingle" type="button" value="Login"
				 bgimagesrc="secondary_action_grey.png"
				styleclass="Button_rightGrey_TransferMain">
				<mba:message key="PaymentSingle.Button.Modify"/>
				<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
			</Button>
			<Button id="submitSingle" name="submitSingle" type="submit" value="Login"
				bgimagesrc="primary_action_blue.png"							
							 styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="PaymentSingle.Button.Submit"/>
			</Button>
		</Panel>
		
		<Input type="text" id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" value="<mba:out name="DEBIT_ACCOUNT" object="cache"/>" hidden="1" />
		<Input type="text" id="TXN_DATE" name="TXN_DATE" value="<mba:out name="TXN_DATE" object="cache"/>" hidden="1" />
		<Input type="text" id="TXN_CRN" name="TXN_CRN" value="<mba:out name="TXN_CRN" object="cache"/>" hidden="1" />
		<Input type="text" id="REMARKS" name="REMARKS" value="<mba:out name="REMARKS" object="cache"/>" hidden="1" />
		<Input type="number" id="ENTRY_AMT" name="ENTRY_AMT" value="<mba:out name="ENTRY_AMT" object="cache"/>" hidden="1" />
		
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam />
		
	</Panel>
	
	

</Viewcontainer>
