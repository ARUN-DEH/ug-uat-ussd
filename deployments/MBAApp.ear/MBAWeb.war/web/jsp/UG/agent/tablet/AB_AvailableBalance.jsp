<%@ include file="AB_IncludeImports.jsp"%>
<Panel sepspacing="0" layout="vertical"   width="160" left="80"  >
    <Label  styleclass="SubHeaderPanelStyleHP"  width="110">
        <fmt:message key="Available.Balance"/>
    </Label>
    <Label  styleclass="SubHeaderPanelStyleHPValue"   width="110">
        <mba:out value="${sessionScope.loginVO.walletBalance}"/>
    </Label>
</Panel>
                
                
<Image imagesrc="pipe_new.png"  umeenabled="false" valign="middle" margintop="10" left="0"/>
               
<Panel sepspacing="0" layout="vertical"  width="160">
    <Label   styleclass="SubHeaderPanelStyleHP">
        <fmt:message key="Available.Limit"/>  
	</Label>
	<Label  styleclass="SubHeaderPanelStyleHPValue">
	    <mba:out value="${sessionScope.loginVO.overallAvailableLimit}"/>
	</Label>
</Panel>
                
<Image imagesrc="pipe_new.png"  umeenabled="false" valign="middle" left="270"/>
                 
<Panel sepspacing="0" layout="vertical"  >
    <Label   styleclass="SubHeaderPanelStyleHP"   >
        <fmt:message key="As.On"/>
    </Label>
    <Label  styleclass="SubHeaderPanelStyleHPValue" >
        <mba:out value="${sessionScope.loginVO.date}"/>
    </Label>
</Panel>