<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_TransfersBeneficiaryRecurringPswd" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">



	<Panel id="AcTransfer_PNL_Workflow" >





		<Panel id="help" styleclass="Transfers_Panel_Components_Help">

			<mba:Help/>

		</Panel>





		<Panel id="from" styleclass="Transfers_Panel_Components">



			<Label id ="AcTransfer_LBL_from" styleclass="ACop_LBL_accDetleft"><mba:message key="TransferSingle.FromLabel"/></Label>		

			<Label id ="AcTransfer_LBL_fromvalue" styleclass="ACop_LBL_accDetRightTransfer">

				<mba:out value="${ValueObject8.accountNumber}" entity="ACCOUNTID"/>

			</Label>



		</Panel>

		<Panel id="to" styleclass="Transfers_Panel_Components">



			<Label id ="AcTransfer_LBL_to" styleclass="ACop_LBL_accDetleft"><mba:message key="TransferSingle.ToLabel"/></Label>			

			<Label id ="AcTransfer_LBL_tovalue" styleclass="ACop_LBL_accDetRightTransfer">

			<mba:out value="${ValueObject9.beneficiaryNickName}" />

				

			</Label>





		</Panel>



		<Panel id="amount" styleclass="Transfers_Panel_Components">

			<Label id ="AcTransfer_LBL_amt" styleclass="ACop_LBL_accDetleft">

				<mba:message key="TransferSingle.AmtLabel"/>

			</Label>



			<Label id ="AcTransfer_LBL_amtvalue" styleclass="ACop_LBL_accDetRightTransfer">

				<mba:out name="ENTRY_AMT" object="cache" />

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



			<mba:set var="exchange" value="${ValueObject6}"></mba:set>

				<mba:set var="dummyVal" value=""></mba:set>

				<mba:choose>

				<mba:when test="${exchange != dummyVal}">

					<Panel id="ExRate" styleclass="Transfers_Panel_Components">

						<Label id ="AcTransfer_LBL_ExRate" styleclass="ACop_LBL_accDetleft">

							<mba:message key="TransferSingle.ExchangeRateLabel"/>

						</Label>



						<Label id ="AcTransfer_LBL_ExRatevalue" styleclass="ACop_LBL_accDetRightTransfer">

						<mba:out name="EXCHANGE_RATE" object="cache" />

						</Label>

					</Panel>
					
					</mba:when>

			</mba:choose>
					
				<Panel id="network" styleclass="Transfers_Panel_Components">

					<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Transfer.NetworkLabel"/></Label>

					<Label styleclass="ACop_LBL_accDetRightTransfer" >
						<mba:out name="NETWORK_ID" object="cache" />
					</Label>

				</Panel>
		
		
<Panel id="freq" styleclass="Transfers_Panel_Components">
			<Label id ="AcTransfer_LBL_Frequency" styleclass="ACop_LBL_accDetleft">

				<mba:message key="TransferRecurring.FreqLabel"/>

			</Label>

			<Label id ="AcTransfer_LBL_Frequencyvalue" styleclass="ACop_LBL_accDetRightTransfer">

				<mba:out name="REC_FREQ_DISPLAY" object="cache" />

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

				<mba:out name="HOL_CRIT_DISPLAY" object="cache" />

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

			<Image id="imgline" imagesrc="fb_billpay_page_seperator.png" umeenabled="false"

				styleclass="ButtonPaneLBTNSepMid_Style" />



		</Panel>




				<mba:if test="${not empty(ValueObject7)}">
		

		<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_Main">



				<mba:forEach items="${ValueObject7}" var="notificationDetails" varStatus="rowCounter" >



				<tRow styleclass="Mails_Table_RowOne" >

						

					<Label id="HeaderLabel112" styleclass="Transfer_label_right_table">

							<mba:out value="${notificationDetails.notificationChannel}"/>

					</Label>

					

					<Label id="HeaderLabel112" styleclass="Transfer_label_right_table">

						<mba:out value="${notificationDetails.notificationAddress}"/>

					</Label>

					

					</tRow>

				</mba:forEach>

			</Table>

</mba:if>


		

		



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

			<Button id="submitRecurring" name="submitRecurring" type="submit" value="Login"

				 bgimagesrc="primary_action_blue.png"

				styleclass="Button_rightGrey_TransferMainRight">

				<mba:message key="TransferSingle.Button.Submit"/>

			</Button>

			

				<Input type="text" id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" value="<mba:out name="DEBIT_ACCOUNT" object="cache"/>" hidden="1" />

				<Input type="text" id="TXN_DATE" name="TXN_DATE" value="<mba:out name="TXN_DATE" object="cache"/>" hidden="1" />

				<Input type="text" id="TXN_CRN" name="TXN_CRN" value="<mba:out name="TXN_CRN" object="cache"/>" hidden="1" />
	
				<Input type="text" id="REMARKS" name="REMARKS" value="<mba:out name="REMARKS" object="cache"/>" hidden="1" />
	
				<Input type="number" id="ENTRY_AMT" name="ENTRY_AMT" value="<mba:out name="ENTRY_AMT" object="cache"/>" hidden="1" />
			
				<Input type="text" id="NETWORK_ID" name="NETWORK_ID" value="<mba:out name="NETWORK_ID" object="cache"/>" hidden="1" />
				
				<Input type="text" id="REC_FREQ" name="REC_FREQ" value="<mba:out name="REC_FREQ" object="cache"/>" hidden="1" />
				
				<Input type="number" id="REC_NDAYS" name="REC_NDAYS" value="<mba:out name="REC_NDAYS" object="cache"/>" hidden="1" />
				
				<Input type="text" id="REC_INSTLMNT" name="REC_INSTLMNT" value="<mba:out name="REC_INSTLMNT" object="cache"/>" hidden="1" />
				
				<Input type="text" id="HOL_CRIT" name="HOL_CRIT" value="<mba:out name="HOL_CRIT" object="cache"/>" hidden="1" />
			<Input type="text" id="NOTIFICATION_CHANNEL1" name="NOTIFICATION_CHANNEL1" value="<mba:out name="NOTIFICATION_CHANNEL1" object="cache"/>" hidden="1" />
			
			<Input type="text" id="NOTIFICATION_CHANNEL2" name="NOTIFICATION_CHANNEL2" value="<mba:out name="NOTIFICATION_CHANNEL2" object="cache"/>" hidden="1" />
			
			<Input type="text" id="NOTIFICATION_CHANNEL3" name="NOTIFICATION_CHANNEL3" value="<mba:out name="NOTIFICATION_CHANNEL3" object="cache"/>" hidden="1" />
			
			<Input type="text" id="NOTIFICATION_CHANNEL4" name="NOTIFICATION_CHANNEL4" value="<mba:out name="NOTIFICATION_CHANNEL4" object="cache"/>" hidden="1" />
			
			<Input type="text" id="NOTIFICATION_CHANNEL5" name="NOTIFICATION_CHANNEL5" value="<mba:out name="NOTIFICATION_CHANNEL5" object="cache"/>" hidden="1" />
			
			<Input type="text" id="NOTIFICATION_CHANNEL6" name="NOTIFICATION_CHANNEL6" value="<mba:out name="NOTIFICATION_CHANNEL6" object="cache"/>" hidden="1" />
			
			<Input type="text" id="NOTIFICATION_ADDRESS6" name="NOTIFICATION_ADDRESS6" value="<mba:out name="NOTIFICATION_ADDRESS6" object="cache"/>" hidden="1" />
			
			<Input type="text" id="NOTIFICATION_ADDRESS5" name="NOTIFICATION_ADDRESS5" value="<mba:out name="NOTIFICATION_ADDRESS5" object="cache"/>" hidden="1" />
			
			<Input type="text" id="NOTIFICATION_ADDRESS4" name="NOTIFICATION_ADDRESS4" value="<mba:out name="NOTIFICATION_ADDRESS4" object="cache"/>" hidden="1" />
			
			<Input type="text" id="NOTIFICATION_ADDRESS3" name="NOTIFICATION_ADDRESS3" value="<mba:out name="NOTIFICATION_ADDRESS3" object="cache"/>" hidden="1" />
			
			<Input type="text" id="NOTIFICATION_ADDRESS2" name="NOTIFICATION_ADDRESS2" value="<mba:out name="NOTIFICATION_ADDRESS2" object="cache"/>" hidden="1" />
			
			<Input type="text" id="NOTIFICATION_ADDRESS1" name="NOTIFICATION_ADDRESS1" value="<mba:out name="NOTIFICATION_ADDRESS1" object="cache"/>" hidden="1" />
				
			
		</Panel>

	</Panel>

<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

	<mba:mbparam />

</Viewcontainer>

