<%@ include file="AB_IncludeImports.jsp"%>
<AB_Identification>	

	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar</Style>
	</SampleDivStart>
	<%@ include file="AB_Error.jsp"%>
	
	<UniqueIdentifierType1>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<UniqueIdentifierTypeLabel>
					<Type>Display</Type>
					<Content><fmt:message key="BlueCash.UniqueIdentifierType"/></Content>
					<Style></Style>
				</UniqueIdentifierTypeLabel>
				<UniqueIdentifierType>
					<Type>Options</Type>
					<Rqd>False</Rqd>
					<Options>
						<Option>
							<Content><fmt:message key="Select.Select"/></Content>
							<Value>-1</Value>
							<Selected>1</Selected>
						</Option>
						<mba:set var="uidtype"><mbaParams:value key="UniqueIdentifierType"/></mba:set>
						<mba:forEach items="${sessionScope.CUST_ID_LIST}" var="uidt">
                			<Option>
                				<mba:if test="${uidtype eq uidt.name}">
                					<Selected>1</Selected>
                				</mba:if>
								<Content><mba:out value="${uidt.description}"/></Content>
								<Value><mba:out value="${uidt.name}"/></Value>
							</Option>
                		 </mba:forEach>	
					</Options>
				</UniqueIdentifierType>
			</List>
		</ComboList>
	</UniqueIdentifierType1>
	
	<UniqueIdentifier1>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<UniqueIdentifierLabel>
					<Type>Display</Type>
					<Content><fmt:message key="BlueCash.UniqueIdentifier"/></Content>
					<Style></Style>
				</UniqueIdentifierLabel>
				<UniqueIdentifier>
					<Type>Text</Type>
					<Size>50</Size>
					<Value><mbaParams:value key="UniqueIdentifier"/></Value>
					<Style></Style>
				</UniqueIdentifier>
			</List>
		</ComboList>
	</UniqueIdentifier1>
</AB_Identification>