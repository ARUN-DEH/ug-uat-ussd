<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_PaymentRecurringPswd" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcTransfer_PNL_Workflow" >


		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>


		<Panel id="from" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="PaymentRecurring.FromLabel"/></Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="FROM_ACCOUNT" object="cache" entity="ACCOUNTID"/>
			</Label>
			 

		</Panel>
		
		<Panel id="to" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="PaymentRecurring.ToLabel"/></Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
					<mba:out name="TO_ACCOUNT" object="cache" />
			</Label>


		</Panel>

		<Panel id="amount" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="PaymentRecurring.AmtLabel"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="AMT_CUR_DISP" object="cache" />
			</Label>

		</Panel>


		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="PaymentRecurring.DateLabel"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="TXN_DATE" object="cache" />
			</Label>

		</Panel>


		<Panel id="Txncurrency" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="PaymentSingle.CurrLabel"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="TXN_CRN" object="cache" />
			</Label>
		</Panel>

		<Panel id="freq" styleclass="Transfers_Panel_Components">
		<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="PaymentRecurring.FreqLabel"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="REC_FREQ_DISPLAY" object="cache" />
			</Label>
			</Panel>
			
			<mba:set var="noOfDays" value="${ValueObject6}"></mba:set>
			<mba:set var="dummyValue" value=""></mba:set>
			
			<Panel id="days" styleclass="Transfers_Panel_Components">
		<mba:choose>
			<mba:when test="${noOfDays != dummyValue}">
			<Label styleclass="ACop_LBL_accDetleft">
			<mba:message key="PaymentRecurring.DaysLabel"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="REC_NDAYS" object="cache" />
			</Label>			
			</mba:when>
		</mba:choose>
		</Panel>
			
			<Panel id="inst" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="PaymentRecurring.InstLabel"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="REC_INSTLMNT" object="cache" />
			</Label>
			</Panel>
			
			<mba:if test="${not empty(HOL_CRIT_DISPLAY)}">
			<Panel id="recfreq" styleclass="Transfers_Panel_Components">			
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="PaymentRecurring.HolidaysLabel"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="HOL_CRIT_DISPLAY" object="cache" />
			</Label>			
			</Panel>	
			</mba:if>	
			
		
		<Panel id="remarks" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="PaymentRecurring.RemarksLabel"/>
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
			<Button id="modifyRecurring" name="modifyRecurring" type="button" value="Login"
				 bgimagesrc="secondary_action_grey.png"
				styleclass="Button_rightGrey_TransferMain">
				<mba:message key="PaymentRecurring.Button.Modify"/>
				<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
				
			</Button>
			<Button id="submitRec" name="submitRec" type="submit" value="Login"
				bgimagesrc="primary_action_blue.png"							
							 styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="PaymentRecurring.Button.Submit"/>
			</Button>
		</Panel>
		
		<Input type="text" id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" value="<mba:out name="DEBIT_ACCOUNT" object="cache"/>" hidden="1" />
		<Input type="text" id="TXN_DATE" name="TXN_DATE" value="<mba:out name="TXN_DATE" object="cache"/>" hidden="1" />
		<Input type="text" id="TXN_CRN" name="TXN_CRN" value="<mba:out name="TXN_CRN" object="cache"/>" hidden="1" />
		<Input type="text" id="REMARKS" name="REMARKS" value="<mba:out name="REMARKS" object="cache"/>" hidden="1" />
		<Input type="text" id="REC_NDAYS" name="REC_NDAYS" value="<mba:out name="REC_NDAYS" object="cache"/>" hidden="1" />
		<Input type="number" id="REC_INSTLMNT" name="REC_INSTLMNT" value="<mba:out name="REC_INSTLMNT" object="cache"/>" hidden="1" />
		<Input type="text" id="REC_FREQ" name="REC_FREQ" value="<mba:out name="REC_FREQ" object="cache"/>" hidden="1" />
		<Input type="text" id="HOL_CRIT" name="HOL_CRIT" value="<mba:out name="HOL_CRIT" object="cache"/>" hidden="1" />
		<Input type="number" id="ENTRY_AMT" name="ENTRY_AMT" value="<mba:out name="ENTRY_AMT" object="cache"/>" hidden="1" />
		
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam />
		
	</Panel>
	
</Viewcontainer>
