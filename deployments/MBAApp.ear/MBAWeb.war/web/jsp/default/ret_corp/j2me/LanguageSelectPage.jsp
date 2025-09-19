<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<LanguageSelectPage>

	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<__BACK__>
					<Type>Button</Type>
					<BtnValue>Back</BtnValue>
					<Value>Back</Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Bank/Language Select</Content>
					<Style>headerText</Style>
				</Step1>
			</List>
		
		</ComboList>
	</Combo1>
      
      <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<mba:set var="bankDetails" value="${cm.cache['BANKID_LANGUAGES']}"/>
	<mba:set var="bankID" value="${cm.cache['BANK_IDX']}"/>
	
	<DispAcc>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Bankid_Display>
					<Type>Display</Type>
					<Content>Bank</Content>
					<Style>mConnect_choiceGroup</Style>
				</Bankid_Display>
			</List>
			<List>
				<BANK_ID>
					<Type>Options</Type>
					
					<Style>mConnect_choiceItem</Style>
					<Options>
						
						 <Option>
								<Content>Select</Content>
								<Value></Value> 						
							</Option>
							<mba:forEach items="${bankDetails}" var="bankDetails" varStatus="rowCounter">
							 <Option>
								<Content><mba:out value="${bankDetails.value.bankName}"/></Content>
								<Value><mba:out value="${bankDetails.key}"/></Value> 
								<Selected><mba:if test="${bankID eq rowCounter.index+1}">1</mba:if></Selected>						
							</Option>
							</mba:forEach>
			
					</Options>
				</BANK_ID>
			</List>
		</ComboList>
	</DispAcc>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<mba:set var="bankDetails1" value="${cm.cache['BANKID_LANGUAGES']}"/>
	
	<DispAcc>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<LanguageId_Display>
					<Type>Display</Type>
					<Content>Language</Content>
					<Style>mConnect_choiceGroup</Style>
				</LanguageId_Display>
			</List>
			<List>
				<LANGUAGE_ID>
					<Type>Options</Type>
					
					<Style>mConnect_choiceItem</Style>
					<Options>
						
						 <Option>
								<Content>Select</Content>
								<Value></Value> 						
							</Option>
							
							<mba:forEach items="${bankDetails1}" var="bankDetails1" varStatus="rowCounter">
					 
					  		<mba:if test="${bankID eq rowCounter.index+1}"> 
					     
					      <mba:forEach items="${bankDetails1.value.langArray}" var="langDetails" varStatus="position">
							 <Option>
								<Content><mba:out value="${langDetails.languageName}"/>(<mba:out value="${langDetails.languageCode}"/>)</Content>
								<Value><mba:out value="${langDetails.languageCode}"/></Value> 						
							</Option>
							</mba:forEach>
							</mba:if>
							
					</mba:forEach>
			
					</Options>
				</LANGUAGE_ID>
			</List>
		</ComboList>
	</DispAcc>
	
		<LanguageSelect>
			<Type>Button</Type>
			<DisplayType>Button</DisplayType>
			<Value>OK</Value>
			<BtnValue>OK</BtnValue>
		    <Style>SelectButton</Style>
		</LanguageSelect>
	
	
</LanguageSelectPage>
