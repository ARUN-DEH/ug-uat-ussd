<%@ include file="CommonInclude.jsp" %>

<c:set var="billerName"
	value="${requestScope['UI_CACHE_MANAGER'].cache['BILLER_NAME']}" />
<c:set var="billersIndex"
	value="${requestScope['UI_CACHE_MANAGER'].cache['BILLER_INDEX']}" />
<c:set var="payeeFormat"
	value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<c:set var="delim" value="#" scope="request"></c:set>

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm"
	scope="request"></mba:set>

<mba:cget var="billers" name="ValueObject5" />	
<c:set var="biller" value="${billers[BILLER_INDEX]}" />


<Viewcontainer id="AndroidTab_AddNewBillerConfirm" layout="vertical"
	bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcService_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow"
		layout="vertical" vscrollable="true">

		<Panel styleclass="HelpImg_PNL_generic">
				<mba:Help/>
		</Panel>

		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.BillerName" />
			</Label>
			<Label styleclass="ACop_LBL_accDetright">${biller.name}</Label>
		</Panel>

		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.BillerType" />
			</Label>
			<Label styleclass="ACop_LBL_accDetright">
				<mba:out name="BillerTypeDesc" object="cache" />
			</Label>
		</Panel>

		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.BillerNickName" />
			</Label>
			<Label styleclass="ACop_LBL_accDetright">
				<mba:out name="BILLER_NICK_NAME" object="cache" />
			</Label>
		</Panel>

		
		
		<Panel id="date" styleclass="TwoColumn_LBL_generic">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="ManageBiller.AddNewBiller.SubStartDate"/>
						</Label>

						<Label id="Payment_LBL_TXN_DATE" styleclass="ACop_LBL_accDetright">
							<mba:out name="TXN_DATE" object="cache" />
						</Label>

	</Panel>

		<c:set var="selectedBiller" value="${ValueObject5[billersIndex]}"></c:set>
		<c:set var="fields" value="${cfn:split(payeeFormat,':t')}" />
		<c:if test="${cfn:length(cfn:trim(payeeFormat))>0}">
			<c:forEach items="${fields}" var="field" varStatus="i">
				<Panel styleclass="TwoColumn_LBL_generic">
					<Label styleclass="ACop_LBL_accDetleft">${cfn:trim(cfn:split(field,'|')[0])}</Label>
					<c:set value="ConsumerCode${i.index}" var="fieldName"></c:set>
					<Label styleclass="ACop_LBL_accDetright">${param[fieldName]}</Label>
				</Panel>
			</c:forEach>
		</c:if>

		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.AutoPayRqd" />
			</Label>
			<Label styleclass="ACop_LBL_accDetright">
				<mba:out name="AutoPayRequired" object="cache" />
			</Label>
		</Panel>


		<mba:set var="autoPay" value="Yes"></mba:set>
		<mba:set var="autoPayRq" value="${cm.cache['AutoPayRequired']}"></mba:set>
		<mba:choose>
			<mba:when test="${autoPayRq eq autoPay}">
				<Panel styleclass="TwoColumn_LBL_generic">
					<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="ManageBiller.AddNewBiller.AutoPayMode" />
					</Label>
					<Label styleclass="ACop_LBL_accDetright">
						<mba:out name="AutoPayMode" object="cache" />
					</Label>
				</Panel>
			</mba:when>
		</mba:choose>


		<mba:set var="autoPayMode" value="Limit Amount"></mba:set>
		<mba:set var="autoPayM" value="${cm.cache['AutoPayMode']}"></mba:set>
		<mba:choose>
			<mba:when test="${autoPayM eq autoPayMode}">
				<Panel styleclass="TwoColumn_LBL_generic">
					<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="ManageBiller.AddNewBiller.LimitAmt" />
					</Label>
					<Label styleclass="ACop_LBL_accDetright">
						<mba:out name="BILLER_LIMIT_AMOUNT" object="cache" />
					</Label>
				</Panel>
			</mba:when>
		</mba:choose>

	<mba:choose>
			<mba:when test="${autoPayRq eq autoPay}">
		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.DebitAccNo" />
			</Label>
			<Label styleclass="ACop_LBL_accDetright">
				<mba:out name="DebitAccount" object="cache" entity="ACCOUNTID" />
			</Label>
		</Panel>
		</mba:when>
	</mba:choose>
		
		
		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="Payment_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style" />

		</Panel>
		<mba:authorization />

		<Panel id="buttons" styleclass="Transfers_Panel_Components"
			sepspacing="0" layout="horizontal">

			<Button id="Cancel" name="Cancel" type="button" anchor="AndroidTab_AddNewBillerCancel" 
				bgimagesrc="secondary_action_grey.png" value="Cancel" styleclass="Button_rightGrey_TransferMain"> 
				<mba:message key="ManageBiller.Button.Cancel" /> </Button>

			<Button id="Submit" name="Submit" type="submit" value="Submit"
				bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="General.Button.Submit" />
			</Button>

		</Panel>

		<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_AddNewBillerConfirm" hidden="1" />
		
		<Input type="text" id="CUSTOMER_ID" name="CUSTOMER_ID" value="${ConsumerCode0}" hidden="1" />
		<Input type="text" id="AUTO_PAY_MODE" name="AUTO_PAY_MODE" value="<mba:out name="AUTO_PAY_MODE" object="cache" />" hidden="1" />
		<Input type="text" id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" value="<mba:out name="DebitAccount" object="cache" />" hidden="1" />
		<Input type="text" id="TXN_DATE" name="TXN_DATE" value="<mba:out name="TXN_DATE" object="cache"/>" hidden="1" />
		<Input type="text" id="SUBSCRIPTION_DATE" name="SUBSCRIPTION_DATE" value="<mba:transactionDate tagName="TXN_DATE" />" hidden="1"/> 
		<Input type="text" id="AUTO_PAY_REQ" name="AUTO_PAY_REQ" value="<mba:out name="AutoPayRequired" object="cache" />" hidden="1" />
		<Input type="text" id="AUTOPAY" name="AUTOPAY" value="<mba:out name="AUTOPAY" object="cache" />" hidden="1" />
		<Input type="text" id="BILLER_NICK_NAME" name="BILLER_NICK_NAME" value="<mba:out name="BILLER_NICK_NAME" object="cache" />" hidden="1" />
		<Input type="text" id="BILLER_LIMIT_AMOUNT" name="BILLER_LIMIT_AMOUNT" value="<mba:out name="BILLER_LIMIT_AMOUNT" object="cache" />" hidden="1" />
		<Input type="text" id="BILLER_TYPE" name="BILLER_TYPE" value="${biller.type}"	hidden="1" />
		<Input type="text" id="BILLER_ID" name="BILLER_ID" value="${biller.billerId}" hidden="1" />
		
		<Input type="text" id="ConsumerCode0" name="ConsumerCode0" value="<mba:out name="ConsumerCode0" object="cache" />" hidden="1" />
		<Input type="text" id="ConsumerCode1" name="ConsumerCode1" value="<mba:out name="ConsumerCode1" object="cache" />" hidden="1" />
		<Input type="text" id="ConsumerCode2" name="ConsumerCode2" value="<mba:out name="ConsumerCode2" object="cache" />" hidden="1" />
		<Input type="text" id="ConsumerCode3" name="ConsumerCode3" value="<mba:out name="ConsumerCode3" object="cache" />" hidden="1" />
		<Input type="text" id="ConsumerCode4" name="ConsumerCode4" value="<mba:out name="ConsumerCode4" object="cache" />" hidden="1" />
		<Input type="text" id="ConsumerCode5" name="ConsumerCode5" value="<mba:out name="ConsumerCode5" object="cache" />" hidden="1" />
		<Input type="text" id="ConsumerCode6" name="ConsumerCode6" value="<mba:out name="ConsumerCode6" object="cache" />" hidden="1" />
		<Input type="text" id="ConsumerCode7" name="ConsumerCode7" value="<mba:out name="ConsumerCode7" object="cache" />" hidden="1" />
		<Input type="text" id="ConsumerCode8" name="ConsumerCode8" value="<mba:out name="ConsumerCode8" object="cache" />" hidden="1" />
		<Input type="text" id="ConsumerCode9" name="ConsumerCode9" value="<mba:out name="ConsumerCode9" object="cache" />" hidden="1" />
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam />

	</Panel>

</Viewcontainer>