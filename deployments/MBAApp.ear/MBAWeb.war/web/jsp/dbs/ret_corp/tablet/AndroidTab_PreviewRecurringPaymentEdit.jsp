<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_PreviewRecurringPaymentEdit" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcTransfer_PNL_Workflow" >


		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

	<mba:set var="selectedAccount" value="${ValueObject3}"></mba:set>
	<mba:set var="selectedBiller" value="${ValueObject9}"></mba:set>
	
		<Panel id="from" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="ViewRecPmtEdit.Fromlabel"/></Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${selectedAccount.accountNumber}" entity="ACCOUNTID"/>
			</Label>
			 

		</Panel>
		
		<Panel id="to" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="ViewRecPmtEdit.Tolabel"/></Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
					<mba:out value="${selectedBiller.billerNickName}"/>
			</Label>


		</Panel>

		<Panel id="amount" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ViewRecPmtEdit.Amtlabel"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="ENTRY_AMT" object="cache" /> <mba:out name="TXN_CRN" object="cache" />
			</Label>

		</Panel>


		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ViewRecPmtEdit.Datelabel"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${TXN_DATE}"/>
			</Label>

		</Panel>
		
		<Panel id="freq" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ViewRecPmtEdit.FreqLabel"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="ValueObject8" object="cache" />
			</Label>

		</Panel>
		
		<Panel id="inst" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ViewRecPmtEdit.InstLabel"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="REC_INSTLMNT" object="cache" />
			</Label>

		</Panel>
		
		<Panel id="days" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ViewRecPmtEdit.DaysLabel"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="REC_NDAYS" object="cache" />
			</Label>

		</Panel>
		
		<Panel id="hol" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ViewRecPmtEdit.HolidaysLabel"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="HOLIDAY" object="cache" />
			</Label>

		</Panel>
			
		
		<Panel id="remarks" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ViewRecPmtEdit.Remarkslabel"/>
			</Label>
			
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="REMARKS" object="cache" />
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
				<mba:message key="ViewRecPmtEdit.Button.Modify"/>
				<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
			</Button>
			<Button id="submitRecEdit" name="submitRecEdit" type="submit" value="Login"
				bgimagesrc="primary_action_blue.png"							
							 styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="ViewRecPmtEdit.Button.Submit"/>
			</Button>
		</Panel>
		
		<Input type="text" id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" value="<mba:out name="DEBIT_ACCOUNT" object="cache"/>" hidden="1" />
		<Input type="text" id="DEBIT_ACCOUNT" name="CREDIT_ACCOUNT" value="<mba:out name="CREDIT_ACCOUNT" object="cache"/>" hidden="1" />
		<Input type="text" id="TXN_DATE" name="TXN_DATE" value="<mba:out name="TXN_DATE" object="cache"/>" hidden="1" />
		<Input type="text" id="TXN_CRN" name="TXN_CRN" value="<mba:out name="TXN_CRN" object="cache"/>" hidden="1" />
		<Input type="text" id="REMARKS" name="REMARKS" value="<mba:out name="REMARKS" object="cache"/>" hidden="1" />
		<Input type="number" id="REC_NDAYS" name="REC_NDAYS" value="<mba:out name="REC_NDAYS" object="cache"/>" hidden="1" />
		<Input type="text" id="REC_INSTLMNT" name="REC_INSTLMNT" value="<mba:out name="REC_INSTLMNT" object="cache"/>" hidden="1" />
		<Input type="text" id="REC_FREQ" name="REC_FREQ" value="<mba:out name="REC_FREQ" object="cache"/>" hidden="1" />
		<Input type="text" id="HOL_CRIT" name="HOL_CRIT" value="<mba:out name="HOL_CRIT" object="cache"/>" hidden="1" />
		<Input type="number" id="ENTRY_AMT" name="ENTRY_AMT" value="<mba:out name="ENTRY_AMT" object="cache"/>" hidden="1" />
		
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam />
		
	</Panel>
	
</Viewcontainer>
