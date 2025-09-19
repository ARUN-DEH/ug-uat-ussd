<%@ include file="CommonInclude.jsp" %>

<c:set var="payeeFormat"
	value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<c:set var="delim" value="#" scope="request"></c:set>

<mba:cget var="fbiller" name="REGD_BILLER"/>

<Panel id="AcService_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow"
	layout="vertical" vscrollable="true">

	<Panel styleclass="HelpImg_PNL_generic">
				<mba:Help/>
	</Panel>

	<%-- <mba:set value="${ValueObject8}" var="biller"></mba:set> --%>
	<mba:choose>
			<mba:when test="${not empty(BILLER_LIST_DETAILS)}">
	
	<Panel styleclass="TwoColumn_LBL_generic">
		<Label styleclass="ACop_LBL_accDetleft">
			<mba:message key="ManageBiller.AddNewBiller.BillerName" />
		</Label>
		<Label styleclass="ACop_LBL_accDetright">
			<mba:out value="${fbiller.billerName}" />
		</Label>
	</Panel>

	<Panel styleclass="TwoColumn_LBL_generic">
		<Label styleclass="ACop_LBL_accDetleft">
			<mba:message key="ManageBiller.AddNewBiller.BillerType" />
		</Label>
		<Label styleclass="ACop_LBL_accDetright">
			<mba:out value="${fbiller.billerDesc}" />
		</Label>
	</Panel>

	<Panel styleclass="TwoColumn_LBL_generic">
		<Label styleclass="ACop_LBL_accDetleft">
			<mba:message key="ManageBiller.AddNewBiller.BillerNickName" />
		</Label>
		<Label styleclass="ACop_LBL_accDetright">
			<mba:out value="${fbiller.billerNickName}" />
		</Label>
	</Panel>

	<Panel styleclass="TwoColumn_LBL_generic">
		<Label styleclass="ACop_LBL_accDetleft">
			<mba:message key="ManageBiller.AddNewBiller.SubStartDate" />
		</Label>
		<Label styleclass="ACop_LBL_accDetright">
			<mba:out value="${fbiller.subscriptionDate}" />
			<%--
			<mba:transactionDate tagName="TXN_DATE" />
			--%>
		</Label>
		<%--
		<mba:out value="${billers.subscriptionDate}" />
		--%>
	</Panel>

	<c:set var="fields" value="${cfn:split(payeeFormat,':t')}" />
	<c:if test="${cfn:length(cfn:trim(payeeFormat))>0}">
		<c:forEach items="${fields}" var="field" varStatus="i">

			<Panel styleclass="TwoColumn_LBL_generic">
				<Label styleclass="ACop_LBL_accDetleft">${cfn:trim(cfn:split(field,'|')[0])} </Label>
				<!-- <Space1> <Type>Space</Type> <Value>&amp;#32;</Value> </Space1> -->
				<Label styleclass="ACop_LBL_accDetright">
					${cfn:split(CONSUMER_CODE,'|')[i.index]}
				</Label>
			</Panel>
		</c:forEach>
	</c:if>

	<Panel styleclass="TwoColumn_LBL_generic">
		<Label styleclass="ACop_LBL_accDetleft">
			<mba:message key="ManageBiller.AddNewBiller.AutoPayRqd" />
		</Label>
		<Label styleclass="ACop_LBL_accDetright">
			<mba:out value="${fbiller.autoPayRequired}" />
		</Label>
	</Panel>

	<mba:set var="status" value="Yes"></mba:set>
	<mba:choose>
		<mba:when test="${fbiller.autoPayRequired eq status}">
			<Panel styleclass="TwoColumn_LBL_generic">
				<Label styleclass="ACop_LBL_accDetleft">
					<mba:message key="ManageBiller.AddNewBiller.AutoPayMode" />
				</Label>
				<Label styleclass="ACop_LBL_accDetright">
					<mba:out value="${fbiller.autoPayMode}" />
				</Label>
			</Panel>
		


	<mba:set var="status" value="Limit Amount"></mba:set>
	<mba:choose>
		<mba:when test="${fbiller.autoPayMode eq status}">
			<Panel styleclass="TwoColumn_LBL_generic">
				<Label styleclass="ACop_LBL_accDetleft">
					<mba:message key="ManageBiller.AddNewBiller.LimitAmt" />
				</Label>
				<Label styleclass="ACop_LBL_accDetright">
					<mba:out value="${fbiller.limitAmount}" />
				</Label>
			</Panel>
		</mba:when>
	</mba:choose>

	<Panel styleclass="TwoColumn_LBL_generic">
		<Label styleclass="ACop_LBL_accDetleft">
			<mba:message key="ManageBiller.AddNewBiller.DebitAccNo" />
		</Label>
		<Label styleclass="ACop_LBL_accDetright" id="DEBIT_ACCOUNT">
			<mba:out value="${fbiller.debitAccount}" entity="ACCOUNTID"/>
		</Label>
	</Panel>
	
	</mba:when>
	</mba:choose>


	<Panel id="buttons" styleclass="Transfers_Panel_Components"
		sepspacing="0" layout="horizontal">

		<Button id="ContinueDeleteRq" name="ContinueDeleteRq" type="submit" 
			bgimagesrc="secondary_action_grey.png" value="ContinueDeleteRq" styleclass="Button_rightGrey_TransferMain"> 
			<mba:message key="ManageBiller.Button.Delete" /> 
			</Button>

		<Button id="ModifyBiller" name="ModifyBiller" type="submit"
			value="ModifyBiller" bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMainRightsec">
			<mba:message key="ManageBiller.Button.Modify" />
		</Button>

	</Panel>
	<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_RegBillerDetails" hidden="1" />
	</mba:when>
				<mba:otherwise>
					<Label id="successMsg"  styleclass="TransfersSuccess_LabelOne"   >
							No billers registered
						</Label>
				</mba:otherwise>
				</mba:choose>
</Panel>