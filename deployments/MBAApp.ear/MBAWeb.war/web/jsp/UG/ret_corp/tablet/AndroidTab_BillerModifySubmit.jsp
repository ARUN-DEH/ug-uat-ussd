<%@ include file="CommonInclude.jsp" %>

<c:set var="billersIndex"
	value="${requestScope['UI_CACHE_MANAGER'].cache['ValueObject10']}" />
<c:set var="payeeFormat"
	value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<c:set var="delim" value="#" scope="request"></c:set>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm"
	scope="request"></mba:set>

<Viewcontainer id="AndroidTab_BillerModifySubmit" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcService_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" vscrollable="true" >
				
	 		<Panel styleclass="HelpImg_PNL_generic" >
				<mba:Help/>
			</Panel>
		
	<mba:set value="${ValueObject8}" var="billers" ></mba:set>
		<Panel styleclass="TwoColumn_LBL_generic">
					<Label styleclass="ACop_LBL_accDetleft">
					<mba:message key="ManageBiller.AddNewBiller.BillerName"/></Label>
					<Label styleclass="ACop_LBL_accDetright"><mba:out value="${billers.billerName}"/></Label>
			</Panel>
			
			<Panel styleclass="TwoColumn_LBL_generic">
					<Label styleclass="ACop_LBL_accDetleft">
					<mba:message key="ManageBiller.AddNewBiller.BillerType"/></Label>
					<Label styleclass="ACop_LBL_accDetright"><mba:out value="${billers.billerDesc}"/></Label>
			</Panel>
					
			<Panel styleclass="TwoColumn_LBL_generic"  >
					<Label styleclass="ACop_LBL_accDetleft">
					<mba:message key="ManageBiller.AddNewBiller.BillerNickName"/></Label>
					<Label styleclass="ACop_LBL_accDetright"><mba:out name="NickName" object="cache" /></Label>
			</Panel>
					
			<Panel styleclass="TwoColumn_LBL_generic" >
					<Label styleclass="ACop_LBL_accDetleft">
					<mba:message key="ManageBiller.AddNewBiller.SubStartDate"/></Label>
					<Label styleclass="ACop_LBL_accDetright">
					<mba:out value="${billers.subscriptionDate}"/></Label>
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
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft" >
						<mba:message key="ManageBiller.AddNewBiller.AutoPayRqd"/></Label>
						<Label styleclass="ACop_LBL_accDetright" ><mba:out name="AutoPayRequired" object="cache" /></Label>
					</Panel>
					
				
					
			<mba:set var="autoPay" value="Y"></mba:set>
			<mba:set var="autoPayRq" value="${cm.cache['AUTO_PAY_REQUIRED']}"></mba:set>
			<mba:choose>
				<mba:when test="${autoPayRq eq autoPay}">
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="ManageBiller.AddNewBiller.AutoPayMode"/></Label>
						<Label styleclass="ACop_LBL_accDetright"><mba:out name="AutoPayMode" object="cache" /></Label>
					</Panel>
				
			
			
					
			<mba:set var="autoPayMode" value="L"></mba:set>
			<mba:set var="autoPayM" value="${cm.cache['AUTO_PAY_MODE']}"></mba:set>
			<mba:choose>
				<mba:when test="${autoPayM eq autoPayMode}">
					<Panel styleclass="TwoColumn_LBL_generic"  >
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="ManageBiller.AddNewBiller.LimitAmt"/></Label>
						<Label styleclass="ACop_LBL_accDetright"><mba:out name="LimitAmount" object="cache" /></Label>
					</Panel>
				</mba:when>
			</mba:choose>
					
					<Panel styleclass="TwoColumn_LBL_generic" >
						<Label styleclass="ACop_LBL_accDetleft">
						<mba:message key="ManageBiller.AddNewBiller.DebitAccNo"/></Label>
						<Label styleclass="ACop_LBL_accDetright">
							<mba:out name="DebitAccount" entity="ACCOUNTID"  object="cache" />
						</Label>
					</Panel>	
					</mba:when>
			</mba:choose>
					<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="Payment_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style" />

		</Panel>
						<mba:authorization/>				
		
		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

				<Button id="ButtonCancel" name="ButtonCancel" type="Button" anchor="AndroidTab_BillerModifyCancel"
						 bgimagesrc="secondary_action_grey.png" value="ButtonCancel"  styleclass="Button_rightGrey_TransferMain">
							Cancel
						</Button>
						
				<Button id="ModifyBillerSubmit" name="ModifyBillerSubmit" type="submit" value="ModifyBillerSubmit" bgimagesrc="primary_action_blue.png"  styleclass="Button_rightGrey_TransferMainRight">
				Submit
				</Button>
					
		</Panel>
	
<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_BillerModifySubmit" hidden="1" />	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>				
		
					
	</Panel>


</Viewcontainer>