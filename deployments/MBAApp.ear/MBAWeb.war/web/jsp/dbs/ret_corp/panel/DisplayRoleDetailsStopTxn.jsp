<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="DisplayRoleDetailsStopTxn" pagetype="New" styleclass="clsFMBViewContainer">
<Panel id="master_panel" styleclass="clsFMBMasterPanelStyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="module_header_panel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:out
		name="HEADER" object="cache" /></Label></Panel></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">

<mba:set var="selectedRule" value="${WFRULE[WFRULEINDEX]}"></mba:set>

<!--<Panel id="display_panel" styleclass="clsFMBVerticalPanel"
	widget-id="PUsername_prathamesh_r">
<Label id="display_label" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.ApprovalRule" /></Label></Panel>

--><Panel id="display_panel" styleclass="clsFMBRowStyle">
<Panel id="display_label" styleclass="clsFMBElementStyle1">
<Label id="display" styleclass="clsFMBLabel"><mba:message
		key="Panel.Label.ApprovalRule" /></Label></Panel>
<Panel id="display_value" styleclass="clsFMBElementStyle2">
<Label id="Rule" styleclass="clsFMBLabelMedium"><mba:out value="${selectedRule.ruleAuthority}"/></Label></Panel>
</Panel>

<mba:set var="followHier" value="${selectedRule.followHierarchyFlag}"></mba:set>

		


<mba:forEach items="${ROLE_DETAILS}" var="roleDetails" varStatus="rowCounter">
<Panel id="role_panel" styleclass="clsFMBRowStyle">
						<mba:choose>
							<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">								
								<Label styleclass="clsFMBLabel"><mba:out value="${roleDetails[0].roleDesc}" /></Label>
							</mba:when>
							 <mba:otherwise>				 				
				 				<Label styleclass="clsFMBLabel"><mba:message key="Panel.Label.SelectUser"/></Label>
				 			</mba:otherwise>
						</mba:choose>
						
						<Select id="ROLEDETAIL_ARRAY${rowCounter.index}" name="ROLEDETAIL_ARRAY${rowCounter.index}" viewmode="picker" styleclass="clsFMBSelectCurrFreqDropDown">
						<mba:set var="index" value="${rowCounter.index}"></mba:set>
						<Option value="-1" selected="1">Select</Option>
						<mba:forEach items="${roleDetails}" var="role" varStatus="position">
							<mba:choose>
							
								<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">									
									<Option value="<mba:out value="${role.userId}"/>"><mba:out value="${role.userId}"/></Option>
								</mba:when>
								 <mba:otherwise>				 					
				 					<Option value="<mba:out value="${role.userId}"/>">
				 					<mba:out value="${role.userId}"/>|<mba:out value="${role.roleDesc}"/></Option>
				 				</mba:otherwise>
				 				
							</mba:choose>				   			
						</mba:forEach>						
							
						</Select>
						</Panel>
	</mba:forEach>

<Panel id="button_panel" styleclass="clsFMBFormTwoButton">
<mba:choose>
	<mba:when test="${REFERENCE_PAGE eq 'BILLSINGREC'}">
		<Button id="Cancel" name="Cancel" styleclass="clsFMBButtonCancel" type="button" anchor="Panel_PaymentMenu">
			<mba:message key="Panel.Button.Cancel" />
		</Button>
	</mba:when>
	<mba:otherwise>
		<Button id="Cancel" name="Cancel" styleclass="clsFMBButtonCancel" type="button" anchor="Panel_TransactionMenu">
			<mba:message key="Panel.Button.Cancel" />
		</Button>
	</mba:otherwise>
</mba:choose>

<Button id="ButtonConfirm" name="ButtonConfirm" styleclass="clsFMBContinueButton"
	type="submit">
	<mba:message key="Panel.Button.Continue" />
</Button>
</Panel>
<Panel id="hiddeninputs" styleclass="abc">
<Input hidden="1" id="FMB_PAGE" name="FMB_PAGE" styleclass="abc"
	type="text" value="DisplayRoleDetailsStopTxn"></Input>
	
</Panel>	
</Panel>
</Panel>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>