<%@ include file="CommonInclude.jsp" %>

<c:set var="billersIndex"
	value="${requestScope['UI_CACHE_MANAGER'].cache['ValueObject10']}" />
<c:set var="payeeFormat"
	value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<c:set var="delim" value="#" scope="request"></c:set>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm"	scope="request"></mba:set>

<Viewcontainer id="AndroidTab_BillerModifyContinue"
	layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcService_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow"
		layout="vertical" vscrollable="true">

		<Panel styleclass="HelpImg_PNL_generic">
				<mba:Help/>
		</Panel>

		<mba:set value="${ValueObject8}" var="billers"></mba:set>

		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.BillerName" />
			</Label>
			<Label styleclass="ACop_LBL_accDetright" id="BILLER_NAME">
				<mba:out value="${billers.billerName}" />
			</Label>
		</Panel>

		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.BillerType" />
			</Label>
			<Label styleclass="ACop_LBL_accDetright" id="BILLER_TYPE">
				<mba:out value="${billers.billerDesc}" />
			</Label>
		</Panel>

		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.BillerNickName" />
			</Label>
			<Input id="NickName" name="NickName" type="text" maxlength="25" value="${billers.billerNickName}"
				styleclass="BL_INP_inputTop" />
		</Panel>

		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.SubStartDate" />
			</Label>
			<Label styleclass="ACop_LBL_accDetright" id="SUBSCRIPTION_DATE">
				<mba:out value="${billers.subscriptionDate}" />
			</Label>
		</Panel>

		<c:set var="fields" value="${cfn:split(payeeFormat,':t')}" />
		<c:if test="${cfn:length(cfn:trim(payeeFormat))>0}">
			<c:forEach items="${fields}" var="field" varStatus="i">

				<Panel styleclass="TwoColumn_LBL_generic">
					<Label styleclass="ACop_LBL_accDetleft">${cfn:trim(cfn:split(field,'|')[0])}
					</Label>
					<Label styleclass="ACop_LBL_accDetright">
						${cfn:split(CONSUMER_CODE,'|')[i.index]}
					</Label>
				</Panel>

			</c:forEach>
		</c:if>

		<Panel styleclass="TwoColumn_LBL_generic">
			<mba:set var="status" value="SN"></mba:set>
			<mba:choose>
				<mba:when test="${billers.regBillerType eq status}">
					<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="ManageBiller.AddNewBiller.AutoPayRqd" />
					</Label>

					<Label styleclass="ACop_LBL_accDetright" id="AUTO_PAY_RQ">
						<mba:out value="${billers.autoPayRequired}" />
					</Label>
				</mba:when>
			</mba:choose>

			<mba:set var="billType" value="SB"></mba:set>
			<mba:set var="bilType" value="SP"></mba:set>
			<mba:choose>
				<mba:when
					test="${billers.regBillerType eq billType or billers.regBillerType eq bilType}">
					<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="ManageBiller.AddNewBiller.AutoPayRqd" />
					</Label>

					<Select id="AUTO_PAY_REQUIRED" name="AUTO_PAY_REQUIRED"
						viewmode="picker" styleclass="Service_Dropdown_TransferSmall_IIOne">
						<mba:forEach items="${ValueObject5}" var="cocd">
							<mba:set var="autopay" value="${billers.autoPayRequired}"></mba:set>
							<Option value="${cocd.code}" 
							<mba:if test='${cocd.description eq autopay}'>
								selected="1"
							</mba:if> >
							<mba:out value="${cocd.description}" />
						</Option>
						</mba:forEach>
					</Select>
				</mba:when>
			</mba:choose>
		</Panel>

		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.AutoPayMode" />
			</Label>

			<Select id="AUTO_PAY_MODE" name="AUTO_PAY_MODE" viewmode="picker"
				styleclass="Transfers_Dropdown_ServiceBig">
				<Option selected="1" value="-1">Select</Option>
				<mba:forEach items="${ValueObject6}" var="cocd">
					<mba:set var="autopaymode" value="${billers.autoPayMode}"></mba:set>
					<Option value="${cocd.code}" 
					<mba:if test='${cocd.description eq autopaymode}'>
						selected="1"
					</mba:if>>
					<mba:out value="${cocd.description}" />
				</Option>
				</mba:forEach>
			</Select>
		</Panel>

		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.LimitAmt" />
			</Label>
			<Input id="LimitAmount" type="number" value="${billers.limitAmount}"
				styleclass="BL_INP_inputTop" />
		</Panel>

		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.DebitAccNo" />
			</Label>
			<Select id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" viewmode="picker"
				styleclass="Transfers_Dropdown_ServiceBig">
				<Option selected="1">Select</Option>
				<mba:set var="debitAccount" value="${billers.debitAccount}"></mba:set>
				<mba:forEach items="${ValueObject1}" var="accounts"  varStatus="frmindex">
					
					<Option value="${frmindex.index}" 
								<mba:if test='${debitAccount eq accounts.accountNumber}'>
							selected="1"
						</mba:if>
						>
						<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" />
					</Option>
				</mba:forEach>
			</Select>
		</Panel>

		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style" />
		</Panel>

		<Panel id="buttons" styleclass="Transfers_Panel_Components"
			sepspacing="0" layout="horizontal">

			<Button id="ButtonCancel" name="ButtonCancel" type="button" anchor="AndroidTab_BillerModifyCancel" 
				bgimagesrc="secondary_action_grey.png" value="ButtonCancel" styleclass="Button_rightGrey_TransferMain"> 
				<mba:message key="ManageBiller.Button.Cancel" /> </Button>

			<Button id="ContinueModify" name="ContinueModify" type="submit"
				value="ContinueModify" bgimagesrc="primary_action_blue.png"
				styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="ManageBiller.Button.Continue" />
			</Button>

		</Panel>


		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"
			value="AndroidTab_BillerModifyContinue" hidden="1" />

		<Input type="text" id="BILLER_NAME" value="${billers.billerName}"
			hidden="1" />
			
		<Input type="text" id="SUBSCRIPTION_DATE" value="${billers.subscriptionDate}"
			hidden="1" />

		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam />

	</Panel>

</Viewcontainer>