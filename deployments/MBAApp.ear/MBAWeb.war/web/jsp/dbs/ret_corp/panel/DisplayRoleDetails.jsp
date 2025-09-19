<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="DisplayRoleDetails" pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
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
								<Panel id="display_roleDesc" styleclass="clsFMBElementStyle1">
								<Label styleclass="clsFMBLabel"><mba:out value="${roleDetails[0].roleDesc}" /></Label>
								</Panel>
							</mba:when>
							 <mba:otherwise>
								<Panel id="display_selectuser" styleclass="clsFMBElementStyle1">							 
				 				<Label styleclass="clsFMBLabel"><mba:message key="Panel.Label.SelectUser"/></Label>
								</Panel>
				 			</mba:otherwise>
						</mba:choose>
						<Panel id="display_selectvalue" styleclass="clsFMBElementStyle2">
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
						</Panel>
	</mba:forEach>

<Panel id="button_panel" styleclass="clsFMBFormTwoButton">
<Button id="Cancel" name="Cancel"
	styleclass="clsFMBButtonCancel" type="button" anchor="Panel_TransactionMenu">
	<mba:message key="Panel.Button.Cancel" />
</Button>
<Button id="ButtonConfirmPanel" name="ButtonConfirmPanel" styleclass="clsFMBContinueButton"
	type="submit">
	<mba:message key="Panel.Button.Continue" />
</Button>
</Panel>
<Panel id="hiddeninputs" styleclass="abc">
<Input hidden="1" id="FMB_PAGE" name="FMB_PAGE" styleclass="abc"
	type="text" value="DisplayRoleDetails"></Input>
	
</Panel>	
</Panel>
</Panel>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>