<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceDepositOpenContinue" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

	<!-- Right Panel bottom -->
	<Panel id="AcService_PNL_Workflow" >

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<Panel id="OpenHeading" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_ACCOUNT" styleclass="ACop_LBL_ServiceHeading">
				<mba:message key="Open.Fixed.Deposit.Account"/>
			</Label>
		</Panel>

		<Panel id="amount" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_AMOUNT" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Deposit.Account.Deposit.Amount"/>
			</Label>

			<Label id="AcService_LBL_AMOUNT_VAL" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="AMOUNT" object="cache" />
			</Label>
		</Panel>

		<Panel id="period" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_PERIOD" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Deposit.Account.Period"/>
			</Label>

			<Label id="AcService_LBL_DURATION_MONTHS" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="depositDurationMonths" object="cache" /> months <mba:out name="depositDurationDays" object="cache" /> days
			</Label>
		</Panel>

		<Panel id="Acc_number" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_ACCOUNT_NUMBER" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Service.Request.Account.Number"/>
			</Label>

			<Label id="AcService_LBL_ACCOUNT_ID" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="Debit_Account" object="cache" entity="ACCOUNTID"/>
			</Label>
		</Panel>

		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_DEP_DATE" styleclass="ACop_LBL_accDetleft">
				 <mba:message key="Open.Deposit.Account.Date"/>
			</Label>

			<Label id="AcService_LBL_DATE" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="DATE" object="cache" />
			</Label>
		</Panel>

		<Panel id="Id_number" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_ID_NUMBER" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Deposit.Account.Identification.Number"/>
			</Label>

			<Label id="AcService_LBL_IDNO" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="IDNO" object="cache" />
			</Label>
		</Panel>

		 <Panel id="Branch" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_BRANCH" styleclass="ACop_LBL_accDetleft">
				 <mba:message key="Open.Deposit.Account.Branch"/>
			</Label>

			<mba:set var="branch" value="${cm.cache['Selected_Branch']}"></mba:set>

			<Label id="AcService_LBL_BRANCHNAME" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${branch.branchName}" />
			</Label>
		</Panel>

		<Panel id="Branch" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_TAX_OPERATIVE" styleclass="ACop_LBL_accDetleft">
				 <mba:message key="Open.Deposit.Account.Tax.Operative"/>
			</Label>
			<Label id="AcService_LBL_TAX_OPRATIVE" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="TaxOperative" object="cache" />
			</Label>
		</Panel>

		<Panel id="OpenHeading" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_INSTRUCTIONS" styleclass="ACop_LBL_ServiceHeading">
				<mba:message key="Open.Deposit.Account.Renew.Redeem.Instructions"/>
			</Label>
		</Panel>

		<Panel id="TransferTo" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_TO" styleclass="ACop_LBL_accDetleft">
				 <mba:message key="Open.Deposit.Account.Transfer.proceeds.to"/>
			</Label>
			<Label id="AcService_LBL_TRANS_TYPE" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="TRANSFER_TYPE" object="cache" />
			</Label>
		</Panel>

		<Panel id="Maturity" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_MATURITY_VAL" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Deposit.Account.Principal.Maturity"/>
			</Label>

			<Label id="AcService_LBL_PRINCIPLE_MATURITY" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="PrincipalMaturity" object="cache" />
			</Label>
		</Panel>

		<Panel id="IntCal" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_INTEREST_INFO" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Open.Deposit.Account.Interest.Instruction"/>
			</Label>

			<%-- <c:set var="instructname"  value="${requestScope['UI_CACHE_MANAGER'].cache['InstructType']}" /> --%>

			<Label id="AcService_LBL_INSTRUCTION_TYPE" styleclass="ACop_LBL_accDetRightTransfer">
				<%-- <mba:out name="InstructType" object="cache" /> <c:if test="${instructname=='Renew'}"> <mba:out name="Inflow" object="cache" /> </c:if> <c:if test="${instructname=='Redeem'}"> <mba:out name="Outflow" object="cache" /> </c:if> --%>
				<mba:out name="INSTRUCTION_TYPE" object="cache" /> <mba:out name="INOUTFLOW_DISPLAY" object="cache" />
			</Label>
		</Panel>

		<mba:authorization/>

		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="AcService_IMG_PAGE_SEPERATOR" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
		</Panel>

		<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDO_ONLINE']}" />
		<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['FDO_OFFLINE']}" />

		<Panel id="buttons" width="100%" top="672dp" marginright="48dp" sepspacing="0" layout="horizontal" height="48dp" styleclass="service_marginright">

			<Button id="ModifyServiceDeposit" name="ModifyServiceDeposit" type="button" value="ModifyServiceDeposit" bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMainLeft">
				<mba:message key="Open.Account.Button.Modify"/>
				<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
			</Button>

			<c:if test="${online=='Y'}">
				<Button id="OnlineServiceDeposit" name="OnlineServiceDeposit" type="submit" value="OnlineServiceDeposit" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="Demand.Draft.Button.Submit.online"/>
				</Button>
			</c:if>

			<c:if test="${offline=='Y'}">
				<Button id="SubmitRMServiceDeposit" name="SubmitRMServiceDeposit" type="submit" value="SubmitRMServiceDeposit" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="Demand.Draft.Button.Submit.RM"/>
				</Button>
			</c:if>
		</Panel>
		
			<Input type="number" id="AMOUNT" name="AMOUNT" value="<mba:out name="AMOUNT" object="cache"/>" hidden="1" />

			<Input type="text" id="depositDurationMonths" name="depositDurationMonths" value="<mba:out name="depositDurationMonths" object="cache"/>" hidden="1" />

			<Input type="number" id="depositDurationDays" name="depositDurationDays" value="<mba:out name="depositDurationDays" object="cache"/>" hidden="1" />

			<Input type="text" id="Debit_Account" name="Debit_Account" value="<mba:out name="Debit_Account" object="cache"/>" hidden="1" />

			<Input type="text" id="IDNO" name="IDNO" value="<mba:out name="IDNO" object="cache"/>" hidden="1" />

			<Input type="text" id="DATE" name="DATE" value="<mba:out name="DATE" object="cache"/>" hidden="1" />

			<Input type="text" id="TaxOperative" name="TaxOperative" value="<mba:out name="TaxOperative" object="cache"/>" hidden="1" />
			
			<Input type="text" id="TRANSFER_TYPE" name="TRANSFER_TYPE" value="<mba:out name="TRANSFER_TYPE" object="cache"/>" hidden="1" />
			
			<Input type="text" id="PrincipalMaturity" name="PrincipalMaturity" value="<mba:out name="PrincipalMaturity" object="cache"/>" hidden="1" />
			
			<Input type="text" id="InstructType" name="InstructType" value="<mba:out name="InstructType" object="cache"/>" hidden="1" />
						
						<mba:if test="${not empty (Inflow)}">
						<Input type="text" id="Inflow" name="Inflow" value="<mba:out name="Inflow" object="cache"/>" hidden="1" />
						</mba:if>
						<mba:if test="${not empty (Outflow)}">
						<Input type="text" id="Outflow" name="Outflow" value="<mba:out name="Outflow" object="cache"/>" hidden="1" />
		</mba:if>
		
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
		
	</Panel>

</Viewcontainer>