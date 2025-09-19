<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceLoanApplyContinue" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<!-- Right Panel bottom -->
	<Panel id="AcService_PNL_Workflow" >

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<Panel id="OpenHeading" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_OpenHeading" styleclass="ACop_LBL_ServiceHeading">
				<mba:message key="Service.Request.Open.Loan.Account"/>
			</Label>
		</Panel>

		<Panel id="loan_amt" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_loanamt" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Loan.Accounts.Loan.Amount"/>
			</Label>
			<Label id="AcService_LBL_loanamtvalue" styleclass="ACop_LBL_accDetRightTransfer" >
				<mba:out name="USERCHOSENCURRENCYDESC" object="cache" /> <mba:out name="USERENTEREDAMOUNT" object="cache" />
			</Label>
		</Panel>

		<Panel id="StartDate" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_startdate" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Loan.Accounts.Start.Date"/>
			</Label>
			<Label id="AcService_LBL_startdatevalue" styleclass="ACop_LBL_accDetRightTransfer" >
				<mba:out name="LOAN_START_DATE" object="cache" />
			</Label>
		</Panel>

		<Panel id="DisMode" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_dismode" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Loan.Accounts.Disbursement.Mode"/>
			</Label>
			<Label id="AcService_LBL_dismodevalue" styleclass="ACop_LBL_accDetRightTransfer" >
				<mba:out name="DISBURSEMENT_MODE_DESC" object="cache" />
			</Label>
		</Panel>

		<c:set var="DisbMode"  value="${requestScope['UI_CACHE_MANAGER'].cache['DISBURSEMENT_MODE']}" />
		<c:if test="${DisbMode=='Credit to Account'}">
			<Panel id="AccNum" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_Accnum" styleclass="ACop_LBL_accDetleft">
					<mba:message key="Service.Request.Account.Number"/>
				</Label>
				<Label id="AcService_LBL_Accnumvalue" styleclass="ACop_LBL_accDetRightTransfer">
					<mba:out name="USERCHOSENACCID_LOAN" object="cache" entity="ACCOUNTID" />
				</Label>
			</Panel>
		</c:if>

		<Panel id="Purpose" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_purpose" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Loan.Accounts.Purpose"/>
			</Label>
			<Label id="AcService_LBL_purposevalue" styleclass="ACop_LBL_accDetRightTransfer" >
				<mba:out name="PURPOSE" object="cache" />
			</Label>
		</Panel>

		<Panel id="IntRate" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_IntRate" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Loan.Accounts.Interest.Rate"/>
			</Label>
			<Label id="AcService_LBL_IntRatevalue" styleclass="ACop_LBL_accDetRightTransfer" >
				<mba:message key="Loan.Accounts.Processed"/> <mba:out name="INTEREST_RATE_VALUE" object="cache" /> <mba:message key="Loan.Accounts.Rate.Interest"/>
			</Label>
		</Panel>

		<Panel id="OpenHeadingSmall" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_Headingsmall" styleclass="ACop_LBL_ServiceHeadingSmall">
				<mba:message key="Loan.Accounts.Repayment.Options"/>
			</Label>
		</Panel>

		<Panel id="ModePrincipal" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_Mode" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Loan.Accounts.Principal.Payment.Mode"/>
			</Label>
			<Label id="AcService_LBL_Modevalue" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="PRINCIPAL_PAY_MODE_DESC" object="cache" />
			</Label>
		</Panel>

		<c:set var="PrinPayMode"  value="${requestScope['UI_CACHE_MANAGER'].cache['PRINCIPAL_PAY_MODE']}" />
		<c:if test="${PrinPayMode=='Debit to Account'}">
			<Panel id="AccNum" styleclass="Transfers_Panel_Components">
				<Label id="AcService_LBL_Prinpayaccount" styleclass="ACop_LBL_accDetleft">
					<mba:message key="Service.Request.Account.Number"/>
				</Label>
				<Label id="AcService_LBL_Prinpayaccountvalue" styleclass="ACop_LBL_accDetRightTransfer">
					<mba:out name="PRIN_PAY_ACC" object="cache" entity="ACCOUNTID" />
				</Label>
			</Panel>
		</c:if>

		<Panel id="ModeInterest" styleclass="Transfers_Panel_Components">
			<Label id="AcService_LBL_InterestMode" styleclass="ACop_LBL_accDetleft">
				<mba:message key="Loan.Accounts.Interest.Payment.Mode"/>
			</Label>
			<Label id="AcService_LBL_InterestModeValue" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="INTEREST_PAY_MODE_DESC" object="cache" />
			</Label>
		</Panel>

		<c:set var="IntPayMode"  value="${requestScope['UI_CACHE_MANAGER'].cache['INTEREST_PAY_MODE']}" />
		<c:if test="${IntPayMode=='Debit to Account'}">
			<Panel id="AcService_LBL_IntPaymode"  styleclass="Transfers_Panel_Components">
				<Label styleclass="ACop_LBL_accDetleft">
					<mba:message key="Service.Request.Account.Number"/>
				</Label>
				<Label id="AcService_LBL_IntPaymodeValue" styleclass="ACop_LBL_accDetRightTransfer">
					<mba:out name="INT_PAY_ACC" object="cache" entity="ACCOUNTID" />
				</Label>
			</Panel>
		</c:if>

		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="AcService_IMG_line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
		</Panel>
		
		<mba:authorization/>

		<c:set var="online"  value="${requestScope['UI_CACHE_MANAGER'].cache['LAO_ONLINE']}" />
		<c:set var="offline"  value="${requestScope['UI_CACHE_MANAGER'].cache['LAO_OFFLINE']}" />

		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

			<Button id="Modify" name="Modify" type="submit" value="Modify" bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMain">
				<mba:message key="Open.Account.Button.Modify"/>
				<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
			</Button>

			<c:if test="${offline=='Y'}">
				<Button id="SubmitOFFline" name="SubmitOFFline" type="submit" value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
					<mba:message key="Demand.Draft.Button.Submit.RM"/>
				</Button>
			</c:if>
			
		</Panel>
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceLoanApplyContinue" hidden="1" />
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
		
	</Panel>

</Viewcontainer>
