<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_ChangeDebitCardLimitSet" pagetype="New"
	styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
<Panel id="Moduleheaderpanel" styleclass="clsFMBModuleHeaderPanel">
<Label id="moduleheaderlabel" styleclass="clsFMBModuleLabel"><mba:message
		key="Panel.Label.changeLimits" /></Label></Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">

<Panel id="holdingenqdtlspanel" styleclass="clsFMBoverallTablepanel">
<Panel id="header" styleclass="clsFMBTable">
<Panel id="headerisinlblpnl" styleclass="clsFMBTableHeader33pc">
<Label id="isinlbl" styleclass="clsFMBTableHeaderLabel"><mba:message
		key="Panel.Label.LimitModes" /></Label></Panel>
<Panel id="headercompnamelpnl" styleclass="clsFMBTableHeader33pc">
<Label id="companynamelbl" styleclass="clsFMBTableHeaderLabel"><mba:message
		key="Panel.Label.StandardLimits" /></Label></Panel>
<Panel id="headerquantitypnl" styleclass="clsFMBTableHeader33pc">
<Label id="qntylbl" styleclass="clsFMBTableHeaderLabel"><mba:message
		key="Panel.Label.NewLimits" /></Label></Panel></Panel>
<mba:forEach items="${LIMITSMAP}" var="variable"
	varStatus="position">
	<mba:choose>
		<mba:when test="${position.index mod 2 == 0}">
			<c:set var="style" value="clsFMBTable" />
		</mba:when>
		<mba:otherwise>
			<c:set var="style" value="clsFMBTableAlt" />
		</mba:otherwise>
	</mba:choose>
	<Panel id="tRow" list="limitsoutput" styleclass="${style}">
	
	
	<Panel id="dataisinlblpnl" styleclass="clsFMBTabledata33pc">
	<Label id="isinval" styleclass="clsFMBTabledataLabel"><mba:out
			value="${variable.key}" /></Label></Panel>
	<Panel id="datacompanylblpnl" styleclass="clsFMBTabledata33pc">
	<Label id="companynameval" styleclass="clsFMBTabledataLabel"><mba:out
			value="${cfn:split(variable.value,'|')[0]}" /></Label></Panel>
	<Panel id="dataqtylblpnl" styleclass="clsFMBTabledata33pc">
	<Input id="NEWLIMIT${position.index }" name="NEWLIMIT${position.index }" styleclass="clsFMBTabledataLabel" value="${cfn:split(variable.value,'|')[1]}"><mba:out
			value="${cfn:split(variable.value,'|')[1]}" /></Input></Panel></Panel>
</mba:forEach></Panel>

<Panel id="panel_cancel" styleclass="clsFMBFormTwoButton">
<Button anchor="Panel_DebitCardMenu" id="cancel_buton" name="cancel_buton"
	styleclass="clsFMBButtonCancel" type="Button">
	<mba:message key="Panel.Button.Cancel" />
</Button>
<Button id="Continue" name="Continue"
	styleclass="clsFMBContinueButton" type="submit">
	<mba:message key="Panel.button.Continue" />
</Button>
</Panel>
</Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>