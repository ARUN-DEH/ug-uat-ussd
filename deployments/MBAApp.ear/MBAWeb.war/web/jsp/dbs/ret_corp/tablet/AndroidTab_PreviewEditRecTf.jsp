<%@ include file="CommonInclude.jsp" %>

	<Viewcontainer id="AndroidTab_PreviewEditRecTf" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">

	 <!-- Right Panel bottom -->

				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">

						<mba:Help/>
							
					</Panel>
					
					
					

	     	<mba:set var="frmAct" value="${ValueObject3}"/>	
		<Panel id="from" styleclass="Transfers_Panel_Components">



			<Label id ="AcTransfer_LBL_from" styleclass="ACop_LBL_accDetleft"><mba:message key="TransferSingle.FromLabel"/></Label>		

			<Label id ="AcTransfer_LBL_fromvalue" styleclass="ACop_LBL_accDetRightTransfer">

				<mba:out value="${frmAct.accountNumber}" entity="ACCOUNTID"/>

			</Label>



		</Panel>

	<mba:set var="toAct" value="${ValueObject9}"/>
	<mba:set var="txnType" value="${ValueObject10}"></mba:set>	
	<mba:set var="dummyVal" value="XFR_TRANSFER"></mba:set>
	
		<Panel id="to" styleclass="Transfers_Panel_Components">

			<Label id ="AcTransfer_LBL_to" styleclass="ACop_LBL_accDetleft"><mba:message key="TransferSingle.ToLabel"/></Label>			

				<mba:choose>
					<mba:when test="${txnType eq dummyVal}">
						<Label id ="AcTransfer_LBL_tovalue" styleclass="ACop_LBL_accDetRightTransfer">
							<mba:out value="${toAct.accountNumber}" entity="ACCOUNTID"/>			
						</Label>
					</mba:when>
					<mba:otherwise>
					<Label id ="AcTransfer_LBL_tovalue" styleclass="ACop_LBL_accDetRightTransfer">
						<mba:out value="${toAct.beneficiaryNickName}"/>
						</Label>
					</mba:otherwise>
				</mba:choose>
		</Panel>



		<Panel id="amount" styleclass="Transfers_Panel_Components">

			<Label id ="AcTransfer_LBL_amt" styleclass="ACop_LBL_accDetleft">

				<mba:message key="TransferSingle.AmtLabel"/>

			</Label>



			<Label id ="AcTransfer_LBL_amtvalue" styleclass="ACop_LBL_accDetRightTransfer">

				<mba:out name="AMOUNT" object="cache" />

			</Label>



		</Panel>





		<Panel id="date" styleclass="Transfers_Panel_Components">

			<Label id ="AcTransfer_LBL_txndat" styleclass="ACop_LBL_accDetleft">

				<mba:message key="TransferSingle.DateLabel"/>

			</Label>



			<Label id ="AcTransfer_LBL_txndvalue" styleclass="ACop_LBL_accDetRightTransfer">

				<mba:out name="TXN_DATE_DISPLAY" object="cache" />

			</Label>



		</Panel>





		<Panel id="Txncurrency" styleclass="Transfers_Panel_Components">

			<Label id ="AcTransfer_LBL_txncurrency" styleclass="ACop_LBL_accDetleft">

				<mba:message key="TransferSingle.TxnCurrLabel"/>

			</Label>



			<Label id ="AcTransfer_LBL_txncurrencyvalue" styleclass="ACop_LBL_accDetRightTransfer">

				<mba:out name="TXN_CRN" object="cache" />

			</Label>

		</Panel>



			
					
				
		
		<Panel id="freq" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_Frequency" styleclass="ACop_LBL_accDetleft">

				<mba:message key="TransferRecurring.FreqLabel"/>

			</Label>

			<Label id ="AcTransfer_LBL_Frequencyvalue" styleclass="ACop_LBL_accDetRightTransfer">

				<mba:out name="ValueObject8" object="cache" />

			</Label>
			</Panel>

			

			<mba:set var="noOfDays" value="${ValueObject6}"></mba:set>

			<mba:set var="dummyValue" value=""></mba:set>
	<Panel id="days" styleclass="Transfers_Panel_Components">
		<mba:choose>

			<mba:when test="${noOfDays != dummyValue}">

			<Label id ="AcTransfer_LBL_Noofdays" styleclass="ACop_LBL_accDetleft">

				<mba:message key="TransferRecurring.DaysLabel"/>

			</Label>

			<Label id ="AcTransfer_LBL_Noofdaysvalue" styleclass="ACop_LBL_accDetRightTransfer">

				<mba:out name="REC_NDAYS" object="cache" />

			</Label>			

			</mba:when>

		</mba:choose>
		</Panel>

			
	<Panel id="inst" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_installment" styleclass="ACop_LBL_accDetleft">

				<mba:message key="TransferRecurring.InstLabel"/>

			</Label>

			<Label id ="AcTransfer_LBL_installmentvalue" styleclass="ACop_LBL_accDetRightTransfer">

				<mba:out name="REC_INSTLMNT" object="cache" />

			</Label>
			</Panel>

			<mba:if test="${not empty(HOL_CRIT_DISPLAY)}">
	<Panel id="recfreq" styleclass="Transfers_Panel_Components">
			

			<Label id ="AcTransfer_LBL_onholiday" styleclass="ACop_LBL_accDetleft">

				<mba:message key="TransferRecurring.HolidayLabel"/>

			</Label>

			<Label id ="AcTransfer_LBL_onholidayvalue" styleclass="ACop_LBL_accDetRightTransfer">

				<mba:out name="HOLIDAY" object="cache" />

			</Label>

			
			</Panel>
			</mba:if>




		<Panel id="remarks" styleclass="Transfers_Panel_Components">

			<Label id ="AcTransfer_LBL_remarks" styleclass="ACop_LBL_accDetleft">

				<mba:message key="TransferSingle.RemarksLabel"/>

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

			<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="24"

			layout="horizontal" >

			<Button id="modifySingle" name="modifySingle" type="button" value="Login"

				 bgimagesrc="secondary_action_grey.png"

				styleclass="Button_rightGrey_TransferMain">

				<mba:message key="TransferSingle.Button.Modify"/>

				<Events>

					<Event type="click" action="onbackkeypressed"/>

				</Events>

			</Button>

			<Button id="submitRecEditTransferRq" name="submitRecEditTransferRq" type="submit" value="Login"

				 bgimagesrc="primary_action_blue.png"

				styleclass="Button_rightGrey_TransferMainRight">

				<mba:message key="TransferSingle.Button.Submit"/>

			</Button>

			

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
					
					
									
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

	<mba:mbparam/>

	</Panel>

</Viewcontainer>	

					