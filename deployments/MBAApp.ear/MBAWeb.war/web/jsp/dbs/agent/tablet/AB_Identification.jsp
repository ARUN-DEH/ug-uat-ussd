<Panel height="70" layout="horizontal" sepspacing="10"  >
	<Label   id="UniqueIdentifierType" styleclass="Label_Components" >
		<fmt:message key="BlueCash.UniqueIdentifierType"/>
    </Label>
    <Select id="UniqueIdentifierType" width="48%" fontsize="15" placeholder="Select" viewmode="picker" >
    	<Option value="-1"><fmt:message key="Select.Select"/></Option>
        <mba:forEach items="${sessionScope.CUST_ID_LIST}" var="uidt">
	    <mba:set var="uidtype"><mbaParams:value key="UniqueIdentifierType"/></mba:set>
	    <Option value="<mba:out value="${uidt.name}"/>"
	    <mba:if test='${uidtype eq uidt.name}'>
			selected="1"
		</mba:if>	
	    ><mba:out value="${uidt.description}"/></Option>
	    </mba:forEach>   
    </Select>
</Panel>
	
<Panel  height="70" layout="horizontal" sepspacing="10"  >
	<Label  id="UniqueIdentifier" styleclass="Label_Components" >
		<fmt:message key="BlueCash.UniqueIdentifier"/>
    </Label>
    <Input id="UniqueIdentifier" autofocus="0"  fontsize="15"  maxlength="50"  placeholder="" type="text" width="48%" />
</Panel>