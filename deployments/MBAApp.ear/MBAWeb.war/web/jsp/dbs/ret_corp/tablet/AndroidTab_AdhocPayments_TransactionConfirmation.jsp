<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_AdhocPayments_TransactionConfirmation" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcTransfer_PNL_Workflow" >


		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>


		<Panel id="from" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="AdhocPayment.FromLabel"/></Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="FROM_ACCOUNT" object="cache" entity="ACCOUNTID"/>
			</Label>
			 

		</Panel>
		
		<Panel id="to" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="AdhocPayment.ToLabel"/></Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
					<mba:out name="ADHOC_BILLER" object="cache"/>
			</Label>


		</Panel>
		
		<mba:forEach items="${ValueObject6}" var="billerFields" varStatus="rowCounter">
		<Panel id="cc" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:out value="${billerFields.key}"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${billerFields.value}"/>
			</Label>

		</Panel>
		</mba:forEach>

		<Panel id="amount" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="AdhocPayment.AmtLabel"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="ENTRY_AMT" object="cache"/> ${ValueObject4}
			</Label>

		</Panel>


		<Panel id="network" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="AdhocPayment.NetworkLabel"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="NETWORK_DISPLAY" object="cache"/>
			</Label>

		</Panel>


			<Panel id="Date" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="AdhocPayment.DateLabel"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="TXN_DATE_DISPLAY" object="cache"/>
			</Label>
		</Panel>

		
		
		<Panel id="remarks" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="AdhocPayment.RemarksLabel"/>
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
				<mba:message key="AdhocPayment.Button.Modify"/>
				<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
				
			</Button>
			<Button id="SubmitTransactionRq" name="SubmitTransactionRq" type="submit" value="Login"
				bgimagesrc="primary_action_blue.png"							
							 styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="AdhocPayment.Button.Submit"/>
			</Button>
		</Panel>
		
		<Input type="text" id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" value="<mba:out name="DEBIT_ACCOUNT" object="cache"/>" hidden="1" />
		<Input type="text" id="TXN_DATE" name="TXN_DATE" value="<mba:out name="TXN_DATE" object="cache"/>" hidden="1" />
		<Input type="text" id="ConsumerCode0" name="ConsumerCode0" value="<mba:out name="ConsumerCode0" object="cache"/>" hidden="1" />
		<Input type="text" id="ConsumerCode1" name="ConsumerCode1" value="<mba:out name="ConsumerCode1" object="cache"/>" hidden="1" />
		<Input type="text" id="ConsumerCode2" name="ConsumerCode2" value="<mba:out name="ConsumerCode2" object="cache"/>" hidden="1" />
		<Input type="text" id="ConsumerCode3" name="ConsumerCode3" value="<mba:out name="ConsumerCode3" object="cache"/>" hidden="1" />
		<Input type="text" id="ConsumerCode4" name="ConsumerCode4" value="<mba:out name="ConsumerCode4" object="cache"/>" hidden="1" />
		<Input type="text" id="REMARKS" name="REMARKS" value="<mba:out name="REMARKS" object="cache"/>" hidden="1" />
		<Input type="number" id="ENTRY_AMT" name="ENTRY_AMT" value="<mba:out name="ENTRY_AMT" object="cache"/>" hidden="1" />
		<Input type="text" id="NETWORK_ID" name="NETWORK_ID" value="<mba:out name="NETWORK_ID" object="cache"/>" hidden="1" />
		
		
		
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam />
		
	</Panel>
	
</Viewcontainer>
