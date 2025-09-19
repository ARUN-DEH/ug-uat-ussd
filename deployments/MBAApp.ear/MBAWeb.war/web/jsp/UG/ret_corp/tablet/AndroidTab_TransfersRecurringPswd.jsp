<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_TransfersRecurringPswd" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">

	<Panel id="AcTransfer_PNL_Workflow" >
	    	
	    	<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
			</Panel>
	    	
<Panel id="debitAcPanel" styleclass="Transfers_Panel_Components">
	     	<Label id ="AcTransfer_LBL_from" styleclass="ACop_LBL_accDetleft" >
				<mba:message key="TransferRecurring.FromLabel"/>
			</Label>
			<Label id ="AcTransfer_LBL_fromvalue"  styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${ValueObject8.accountNumber}" entity="ACCOUNTID"/>
			</Label>
		</Panel>	
			
<Panel id="debitAcPanel" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_to" styleclass="ACop_LBL_accDetleft">
				<mba:message key="TransferRecurring.ToLabel"/>
			</Label>
			<Label id ="AcTransfer_LBL_tovalue" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${ValueObject9.accountNumber}" entity="ACCOUNTID"/>
			</Label>
</Panel>
	
<Panel id="debitAcPanel" styleclass="Transfers_Panel_Components">
	    	<Label id ="AcTransfer_LBL_amt" styleclass="ACop_LBL_accDetleft">
				<mba:message key="TransferRecurring.AmtLabel"/>
			</Label>
			<Label id ="AcTransfer_LBL_mtvalue" styleclass="ACop_LBL_accDetRightTransfer" >
				<mba:out name="ENTRY_AMT" object="cache"/>
			</Label>
</Panel>
			
<Panel id="debitAcPanel" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_date" styleclass="ACop_LBL_accDetleft">
				<mba:message key="TransferRecurring.DateLabel"/>
			</Label>
			<Label id ="AcTransfer_LBL_datevalue" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="TXN_DATE" object="cache"/>
			</Label>
</Panel>
				
<Panel id="debitAcPanel" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_txncurrency" styleclass="ACop_LBL_accDetleft">
				<mba:message key="TransferRecurring.CurrLabel"/>
			</Label>
			<Label id ="AcTransfer_LBL_txncurrencyvalue" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="TXN_CRN" object="cache"/>
			</Label>
</Panel>
			
<Panel id="debitAcPanel" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_Frequency" styleclass="ACop_LBL_accDetleft">
				<mba:message key="TransferRecurring.FreqLabel"/>
			</Label>
			<Label id ="AcTransfer_LBL_Frequencyvalue" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="REC_FREQ_DISPLAY" object="cache" />
			</Label>
</Panel>

			<mba:set var="noOfDays" value="${ValueObject6}"></mba:set>
			<mba:set var="dummyValue" value=""></mba:set>
		<mba:choose>
			<mba:when test="${noOfDays != dummyValue}">			
			<Panel id="debitAcPanel" styleclass="Transfers_Panel_Components">
			
			<Label id ="AcTransfer_LBL_Noofdays" styleclass="ACop_LBL_accDetleft">
				<mba:message key="TransferRecurring.DaysLabel"/>
			</Label>
			<Label id ="AcTransfer_LBL_Noofdaysvalue" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="REC_NDAYS" object="cache" />
			</Label>			
			</Panel>	
		</mba:when>
	</mba:choose>	

<Panel id="debitAcPanel" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_installment" styleclass="ACop_LBL_accDetleft">
				<mba:message key="TransferRecurring.InstLabel"/>
			</Label>
			<Label id ="AcTransfer_LBL_installmentvalue" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="REC_INSTLMNT" object="cache" />
			</Label>
		</Panel>	
			<mba:if test="${not empty(HOL_CRIT_DISPLAY)}">
<Panel id="debitAcPanel" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_onholiday" styleclass="ACop_LBL_accDetleft">
				<mba:message key="TransferRecurring.HolidayLabel"/>
			</Label>
			<Label id ="AcTransfer_LBL_onholidayvalue" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="HOL_CRIT_DISPLAY" object="cache" />
			</Label>
</Panel>
			</mba:if>
			
			<mba:set var="exchangeRate" value="${ValueObject7}"></mba:set>
			<mba:set var="dummyVal" value=""></mba:set>
			<mba:choose>
			<mba:when test="${exchangeRate != dummyVal}">
			<Panel id="debitAcPanel" styleclass="Transfers_Panel_Components">
					<Label id ="AcTransfer_LBL_Exrate" styleclass="ACop_LBL_accDetleft">
						<mba:message key="TransferRecurring.ExRateLabel"/>
					</Label>
					<Label id ="AcTransfer_LBL_Exratevalue" styleclass="ACop_LBL_accDetRightTransfer">
						<mba:out name="EXCHANGE_RATE" object="cache"/>
					</Label>
			</Panel>
				</mba:when>
			</mba:choose>
			
<Panel id="debitAcPanel" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_remarks" styleclass="ACop_LBL_accDetleft">
				<mba:message key="TransferRecurring.RemarksLabel"/>
			</Label>
			<Label id ="AcTransfer_LBL_remarksvalue" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="REMARKS" object="cache" />
			</Label>
			</Panel>
			
			<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id ="AcTransfer_IMG_line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style" />

		</Panel>
			
			
			<mba:authorization/>
	      
		
	<Panel   id="buttons"  styleclass="Transfers_Panel_Components"    sepspacing="0"    layout="horizontal">
		<Button id="Cancel" name="Cancel" type="button" value="Cancel"
				anchor="Android_TransactionMenuUrlRqs" bgimagesrc="secondary_action_grey.png"  styleclass="Button_rightGrey_TransferMain">
				<mba:message key="TransferRecurring.Button.Modify"/>
				<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
				
		</Button>
		<Button id="submitRec" name="submitRec" type="submit" value="TransRq"
			 	 bgimagesrc="primary_action_blue.png"   styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="TransferRecurring.Button.Submit"/>
		</Button>
	</Panel>
	
	
	
	<mba:if test="${not empty (CREDIT_ACCOUNT)}">
		<Input type="text" id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" value="<mba:out name="CREDIT_ACCOUNT" object="cache"/>" hidden="1" />
	</mba:if>
	
	 		<Input type="text" id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" value="<mba:out name="DEBIT_ACCOUNT" object="cache"/>" hidden="1" />
			<Input type="text" id="TXN_DATE" name="TXN_DATE" value="<mba:out name="TXN_DATE" object="cache"/>" hidden="1" />
			<Input type="text" id="TXN_CRN" name="TXN_CRN" value="<mba:out name="TXN_CRN" object="cache"/>" hidden="1" />
			<Input type="text" id="REMARKS" name="REMARKS" value="<mba:out name="REMARKS" object="cache"/>" hidden="1" />
			<Input type="number" id="REC_NDAYS" name="REC_NDAYS" value="<mba:out name="REC_NDAYS" object="cache"/>" hidden="1" />
			<Input type="text" id="REC_INSTLMNT" name="REC_INSTLMNT" value="<mba:out name="REC_INSTLMNT" object="cache"/>" hidden="1" />
			<Input type="text" id="REC_FREQ" name="REC_FREQ" value="<mba:out name="REC_FREQ" object="cache"/>" hidden="1" />
			<Input type="text" id="HOL_CRIT" name="HOL_CRIT" value="<mba:out name="HOL_CRIT" object="cache"/>" hidden="1" />
			<Input type="number" id="ENTRY_AMT" name="ENTRY_AMT" value="<mba:out name="ENTRY_AMT" object="cache"/>" hidden="1" />
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</Viewcontainer>  