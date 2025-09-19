<%@ include file="CommonInclude.jsp" %>


<c:set var="billersIndex"
	value="${requestScope['UI_CACHE_MANAGER'].cache['BILLER_INDEX']}" />
<c:set var="billerName"
	value="${requestScope['UI_CACHE_MANAGER'].cache['BILLER_NAME']}" />
<c:set var="payeeFormat"
	value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<c:set var="delim" value="#" scope="request"></c:set>

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm"
	scope="request"></mba:set>
	
<mba:cget var="billers" name="ValueObject5" />	
<c:set var="biller" value="${billers[BILLER_INDEX]}" />

<Viewcontainer id="AndroidTab_AddNewBillerDetailsEntry"
	layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcService_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow"
		layout="vertical" vscrollable="true">

		<Panel styleclass="HelpImg_PNL_generic">
				<mba:Help/>
		</Panel>

		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.BillerName" />
			</Label>
			<%-- <Label styleclass="ACop_LBL_accDetright">${fn:split(billerName,delim)[0] }</Label> --%>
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
			<Input id="BILLER_NICK_NAME" name="BILLER_NICK_NAME" type="text" placeholder=""
				styleclass="BL_INP_inputTop" />
		</Panel>

		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.SubStartDate" />
			</Label>
			<Date id="TXN_DATE" name="TXN_DATE" format="<mba:message key="MBTab_DateFormat" />" styleclass="BP_date_right_transfer">
			${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
		</Date>

		</Panel>

		<c:set var="selectedBiller" value="${ValueObject5[billersIndex]}"></c:set>
		<c:set var="fields" value="${cfn:split(payeeFormat,':t')}" />

		<c:if test="${cfn:length(cfn:trim(payeeFormat))>0}">
			<c:forEach items="${fields}" var="field" varStatus="i">

				<Panel styleclass="TwoColumn_LBL_generic">
					<Label styleclass="ACop_LBL_accDetleft">${cfn:split(field,'|')[0]}</Label>
					<c:if test="${cfn:length(cfn:split(field,'|'))>2}">
						<c:choose>
							<c:when test="${cfn:length(cfn:split(field,'|'))>3 && cfn:split(field,'|')[3] eq 'NUMERIC'}">
								
									<Input id="ConsumerCode${i.index}" name="ConsumerCode${i.index}" type="number" styleclass="BL_INP_inputTop"
							maxlength="${cfn:split(field,'|')[2]}" />
							</c:when>
							<c:otherwise>
								<c:set var="dataType">text</c:set>
									<Input id="ConsumerCode${i.index}" name="ConsumerCode${i.index}"  type="text" styleclass="BL_INP_inputTop"
							maxlength="${cfn:split(field,'|')[2]}" />
							</c:otherwise>
						</c:choose>	
					
					</c:if>
					<c:if test="${cfn:length(cfn:split(field,'|'))==2}">
						<Input id="ConsumerCode${i.index}" name="ConsumerCode${i.index}" type="text" styleclass="BL_INP_inputTop"
							maxlength="${cfn:split(field,'|')[2]}" />
					</c:if>
				</Panel>

			</c:forEach>
		</c:if>

		
			<mba:set var="billerType" value="${cm.cache['BILLER_TYPE']}"></mba:set>
			<mba:choose>
				<mba:when test="${billerType eq 'SN' or billerType eq SN }">
				<Panel styleclass="TwoColumn_LBL_generic">
					<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="ManageBiller.AddNewBiller.AutoPayRqd" />
					</Label>
					<Label styleclass="ACop_LBL_accDetright">
						<mba:out name="AUTO_PAY_REQ" object="cache" />
					</Label>
					
					<Input type="text" id="AUTOPAY" name="AUTOPAY" value="N" hidden="1" />
						</Panel>
				</mba:when>
			</mba:choose>
	

		
			<mba:set var="billerType" value="${cm.cache['BILLER_TYPE']}"></mba:set>
			<mba:choose>
				<mba:when
					test="${billerType eq 'SP' or billerType eq SP or  billerType eq 'SB' or billerType eq SB}">
					<Panel styleclass="TwoColumn_LBL_generic">
					<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="ManageBiller.AddNewBiller.AutoPayRqd" />
					</Label>
					<Select id="AUTOPAY" name="AUTOPAY" viewmode="picker"
						styleclass="Service_Dropdown_TransferSmall_IIOne">
						<mba:forEach items="${ValueObject6}" var="cocd">
							<Option value="${cocd.code }">
							<mba:out value="${cocd.description}" />
						</Option>
						</mba:forEach>
					</Select>
				

		</Panel>

		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.AutoPayMode" />
			</Label>
			<Select id="AUTO_PAY_MODE" name="AUTO_PAY_MODE" viewmode="picker"
				styleclass="Transfers_Dropdown_ServiceBig">
				<Option selected="1" value="-1">Select</Option>
				<mba:forEach items="${ValueObject7}" var="cocd">
					<Option value="${cocd.code}">
						<mba:out value="${cocd.description}"/>
					</Option>
				</mba:forEach>
			</Select>
		</Panel>

		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.LimitAmt" />
			</Label>
			<Input id="BILLER_LIMIT_AMOUNT" type="number" placeholder=""
				styleclass="BL_INP_inputTop" />
		</Panel>

		<Panel styleclass="TwoColumn_LBL_generic">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ManageBiller.AddNewBiller.DebitAccNo" />
			</Label>

			<Select id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" viewmode="picker"
				styleclass="Transfers_Dropdown_ServiceBig">
				<Option selected="1">Select</Option>
				<mba:forEach items="${ValueObject1}" var="accounts">
					<mba:set var="act">
						<mbaParams:value key="DEBIT_ACCOUNT" />
					</mba:set>
					<Option value="<mba:out value="${accounts.accountNumber}" />|<mba:out value="${accounts.accountType}" />|<mba:out value="${accounts.bankCode}" />|<mba:out value="${accounts.branchCode}" />|<mba:out value="${accounts.currencyCode}" />|<mba:out value="${accounts.accountNickName}" />" >
						<mba:if test='${act eq accounts.accountNumber}'>
							selected="1"
						</mba:if>
						<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>
					</Option>
				</mba:forEach>
			</Select>
		</Panel>
		
		</mba:when>
			</mba:choose>

		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style" />
		</Panel>

		<Panel id="buttons" styleclass="Transfers_Panel_Components"
			sepspacing="0" layout="horizontal">
			<Button id="cancel" name="cancel" type="button"  value="Login" bgimagesrc="secondary_action_grey.png"
							anchor="AndroidTab_AddNewBillerCancel" 
							styleclass="Button_rightGrey_TransferMain">
							<mba:message key="ManageBiller.Button.Cancel"/>
						</Button>
			<Button id="Continue" name="Continue" type="submit" value="Continue"
				bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="ManageBiller.Button.Continue" />
			</Button>
		</Panel>
		
		
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_AddNewBillerDetailsEntry" hidden="1" />

		<Input type="text" id="BILLER_INDEX" name="BILLER_INDEX" value="${BILLER_INDEX}" hidden="1" />

		<Input type="text" id="AUTO_PAY_REQ" name="AUTO_PAY_REQ" value="<mba:out name="AUTO_PAY_REQ" object="cache" />" hidden="1" />

		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

		<mba:mbparam />

	</Panel>

</Viewcontainer>