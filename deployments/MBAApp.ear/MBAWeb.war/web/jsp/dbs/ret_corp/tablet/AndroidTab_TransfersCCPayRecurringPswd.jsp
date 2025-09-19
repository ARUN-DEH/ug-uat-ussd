<%@ include file="CommonInclude.jsp" %>



<Viewcontainer id="AndroidTab_TransfersCCPayRecurringPswd" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">



	<Panel id="AcTransfer_PNL_Workflow" >

	    	

	    	<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
			</Panel>
	    
	    	
	<Panel id="from" styleclass="Transfers_Panel_Components">
	     	<Label id ="AcTransfer_LBL_from" styleclass="ACop_LBL_accDetleft">

				<mba:message key="TransferRecurring.FromLabel"/>

			</Label>

			<Label id ="AcTransfer_LBL_fromvalue"  styleclass="ACop_LBL_accDetRightTransfer" >

				<mba:out value="${ValueObject1[DEBIT_ACCOUNT].accountNumber}" entity="ACCOUNTID"/>

			</Label>
	</Panel>
			

			
		<Panel id="to" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_to" styleclass="ACop_LBL_accDetleft">

				<mba:message key="TransferRecurring.ToLabel"/>

			</Label>

			<Label id ="AcTransfer_LBL_tovalue" styleclass="ACop_LBL_accDetRightTransfer" >

				<mba:out value="${ValueObject4[CREDIT_ACCOUNT].cardNo}" entity="CREDITCARDNO"/>

			</Label>
		</Panel>
	

		<Panel id="amount" styleclass="Transfers_Panel_Components">
	    	<Label id ="AcTransfer_LBL_amt" styleclass="ACop_LBL_accDetleft" >

				<mba:message key="TransferRecurring.AmtLabel"/>

			</Label>

			<Label id ="AcTransfer_LBL_mtvalue" styleclass="ACop_LBL_accDetRightTransfer" >

				<mba:out name="ENTRY_AMT" object="cache"/>

			</Label>
			</Panel>

			
		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_date" styleclass="ACop_LBL_accDetleft" >

				<mba:message key="TransferRecurring.DateLabel"/>

			</Label>

			<Label id ="AcTransfer_LBL_datevalue" styleclass="ACop_LBL_accDetRightTransfer" >

				<mba:out name="TXN_DATE" object="cache"/>

			</Label>
			</Panel>

				
		<Panel id="Txncurrency" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_txncurrency" styleclass="ACop_LBL_accDetleft" >

				<mba:message key="TransferRecurring.CurrLabel"/>

			</Label>

			<Label id ="AcTransfer_LBL_txncurrencyvalue" styleclass="ACop_LBL_accDetRightTransfer" >

				<mba:out name="TXN_CRN" object="cache"/>

			</Label>
		</Panel>
			
		<Panel id="freq" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_Frequency" styleclass="ACop_LBL_accDetleft" >

				<mba:message key="TransferRecurring.FreqLabel"/>

			</Label>

			<Label id ="AcTransfer_LBL_Frequencyvalue" styleclass="ACop_LBL_accDetRightTransfer" >

				<mba:out value="${DDMF_MAP[REC_FREQ]}" />

			</Label>
		</Panel>
		
		<Panel id="days" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_Noofdays" styleclass="ACop_LBL_accDetleft" >

				<mba:message key="TransferRecurring.DaysLabel"/>

			</Label>

			<Label id ="AcTransfer_LBL_Noofdaysvalue" styleclass="ACop_LBL_accDetRightTransfer" >

				<mba:out name="FREQ_IN_DAYS" object="cache" />

			</Label>
			</Panel>			

		

			
	<Panel id="inst" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_installment" styleclass="ACop_LBL_accDetleft" >

				<mba:message key="TransferRecurring.InstLabel"/>

			</Label>

			<Label id ="AcTransfer_LBL_installmentvalue" styleclass="ACop_LBL_accDetRightTransfer" >

				<mba:out name="TOT_NO_INST" object="cache" />

			</Label>
		</Panel>
		

	

			
	<Panel id="remarks" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_remarks" styleclass="ACop_LBL_accDetleft" >

				<mba:message key="TransferRecurring.RemarksLabel"/>

			</Label>

			<Label id ="AcTransfer_LBL_remarksvalue" styleclass="ACop_LBL_accDetRightTransfer" >

				<mba:out name="REMARKS" object="cache" />

			</Label>
			</Panel>

		
			<Panel id="line" styleclass="Transfers_Panel_Components">

			<Image id ="AcTransfer_IMG_line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false"

				styleclass="ButtonPaneLBTNSepMid_Style" />

		</Panel>

			<mba:authorization/>
			
			
			<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="24"  layout="horizontal" >

			<Button id="modifySingle" name="modifySingle" type="button" value="Login"

				 bgimagesrc="secondary_action_grey.png"

				styleclass="Button_rightGrey_TransferMain">

				<mba:message key="TransferSingle.Button.Modify"/>

				<Events>

					<Event type="click" action="onbackkeypressed"/>

				</Events>

				

			</Button>

			<Button id="submitRec" name="submitRec" type="submit" value="Login"

				 bgimagesrc="primary_action_blue.png"

				styleclass="Button_rightGrey_TransferMainRight">

				<mba:message key="TransferSingle.Button.Submit"/>

			</Button>
			
		
	 		<Input type="text" id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" value="<mba:out name="DEBIT_ACCOUNT" object="cache"/>" hidden="1" />

			<Input type="text" id="TXN_DATE" name="TXN_DATE" value="<mba:out name="TXN_DATE" object="cache"/>" hidden="1" />

			<Input type="text" id="TXN_CRN" name="TXN_CRN" value="<mba:out name="TXN_CRN" object="cache"/>" hidden="1" />

			<Input type="text" id="REMARKS" name="REMARKS" value="<mba:out name="REMARKS" object="cache"/>" hidden="1" />

			<Input type="text" id="REC_FREQ" name="REC_FREQ" value="<mba:out name="REC_FREQ" object="cache"/>" hidden="1" />

			<Input type="text" id="TOT_NO_INST" name="TOT_NO_INST" value="<mba:out name="TOT_NO_INST" object="cache"/>" hidden="1" />

			<Input type="text" id="FREQ_IN_DAYS" name="FREQ_IN_DAYS" value="<mba:out name="FREQ_IN_DAYS" object="cache"/>" hidden="1" />

			<Input type="text" id="HOLIDAY_CRITERIA" name="HOLIDAY_CRITERIA" value="<mba:out name="HOLIDAY_CRITERIA" object="cache"/>" hidden="1" />

			<Input type="text" id="ENTRY_AMT" name="ENTRY_AMT" value="<mba:out name="ENTRY_AMT" object="cache"/>" hidden="1" />

	</Panel>

	</Panel>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

	<mba:mbparam/>

</Viewcontainer>  