<%@ include file="AB_IncludeImports.jsp"%>
<AB_UserMgmtRegister_BasicInfo>	
	<mba:set var="title"><fmt:message key='HomePage.Agent.Management'/></mba:set>
    	<jsp:include page="AB_Header.jsp" >
    		<jsp:param name="title" value="${title}"/>
    		<jsp:param name="isSubMenu" value="N" />
		</jsp:include>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionsubMenuHeader</Style>
	</SampleDivStart>	
	<Label>
		<Type>Display</Type>
		<Content><fmt:message key="User.Management.Register"/></Content>
	</Label>
	<Line1>
		<Type>DIVEnd</Type>
		<Value>Line1</Value>
	</Line1>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<%@ include file="AB_UserMgmt_BreadCrumb_Step1.jsp"%>
	<%@ include file="AB_Error.jsp"%>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnMainDiv</Style>
	</SampleDivStart>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnDiv reg</Style>
	</SampleDivStart>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar</Style>
	</SampleDivStart>
	
	<FirstName_Combo>
		<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<UID_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.First.Name"/></Content>
					</UID_lbl>
					<FirstName>
						<Type>Text</Type>
						<Size>56</Size>
						<Value><mbaParams:value key="FirstName"/></Value>
					</FirstName>
				</List>
			</ComboList>
		</FirstName_Combo>
		
		<LastName_Combo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<UID_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Last.Name"/></Content>
					</UID_lbl>
					<LastName>
						<Type>Text</Type>
						<Size>56</Size>
						<Value><mbaParams:value key="LastName"/></Value>
					</LastName>
				</List>
			</ComboList>
		</LastName_Combo>
		
		<RoleOfUser_Combo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<RoleOfUser_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Role.User"/></Content>
					</RoleOfUser_lbl>
					<RoleOfUser>
						<Type>Options</Type>
						<Rqd>False</Rqd>
						<Options>
							<Option>
								<Content><fmt:message key="Select.Select"/></Content>
								<Value>-1</Value>
							</Option>
								<mba:set var="role"><mbaParams:value key="RoleOfUser"/></mba:set>
							<mba:forEach items="${ValueObject5}" var="roles">
	                			<Option>
	                				<mba:if test="${role eq roles.id}">
	                					<Selected>1</Selected>
	                				</mba:if>
									<Content><mba:out value="${roles.id}"/></Content>
									<Value><mba:out value="${roles.id}"/></Value>
								</Option>
	                		 </mba:forEach>	
						</Options>
					</RoleOfUser>
				</List>
			</ComboList>
		</RoleOfUser_Combo> 
		
		<IdentityType_Combo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<IdentityType_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Identity.Type"/></Content>
					</IdentityType_lbl>
					<IdentityType>
						<Type>Options</Type>
						<Rqd>False</Rqd>
						<Options>
							<Option>
								<Content><fmt:message key="Select.Select"/></Content>
								<Value>-1</Value>
							</Option>
								<mba:set var="uidtype"><mbaParams:value key="IdentityType"/></mba:set>
							<mba:forEach items="${ValueObject8}" var="uidt">
	                			<Option>
	                				<mba:if test="${uidtype eq uidt.name}">
	                					<Selected>1</Selected>
	                				</mba:if>
									<Content><mba:out value="${uidt.description}"/></Content>
									<Value><mba:out value="${uidt.name}"/></Value>
								</Option>
	                		 </mba:forEach>	
						</Options>
					</IdentityType>
				</List>
			</ComboList>
		</IdentityType_Combo>
		<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleColumnDiv reg</Style>
	</SampleDivStart>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>doubleTransactionBar</Style>
	</SampleDivStart>
		<IdentityNumber_Combo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<IdentityNumber_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Identity.Number"/></Content>
					</IdentityNumber_lbl>
					<IdentityNumber>
						<Type>Text</Type>
						<Size>25</Size>
						<Value><mbaParams:value key="IdentityNumber"/></Value>
					</IdentityNumber>
				</List>
			</ComboList>
		</IdentityNumber_Combo>
	
		<EmailId_Combo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<EmailId_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Email.ID"/></Content>
					</EmailId_lbl>
					<EmailId>
						<Type>Text</Type>
						<Size>255</Size>
						<Value><mbaParams:value key="EmailId"/></Value>
					</EmailId>
				</List>
			</ComboList>
		</EmailId_Combo>
	
		<MobileNo_Combo>
			<Type>StructuredCombo</Type>
			<ComboList>
				<List>
					<UID_lbl>
						<Type>Display</Type>
						<Content><fmt:message key="User.Management.Mobile.Number"/></Content>
					</UID_lbl>
					<Country_code>
						<Type>Display</Type>
						<Content><mba:out value="${COUNTRY_CODE}"/></Content>
						<Style>currencyCodeStyle</Style>
					</Country_code>		
					<MobileNo>
						<Type>Text</Type>
						<Size>8</Size>
						<InputFieldStyle>currencyStyleShort</InputFieldStyle>
						<Value><mbaParams:value key="MobileNo"/></Value>
					</MobileNo>
				</List>
			</ComboList>
		</MobileNo_Combo>
	<mba:set var="selected"><mbaParams:value key="IsSignatory"/></mba:set>
	<IsSignatoryCheck>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>	
			<IsSignatory> 
				<Type word-wrap="True">CheckBox</Type> 
				<DisplayStyle>C</DisplayStyle>
				<DisplayType>FilteredList</DisplayType> 
				<Options>
					<Option>
						<Content><fmt:message key="User.Management.Is.Signatory"/></Content>
						<mba:if test="${selected eq '1'}">
							<Checked>1</Checked>
						</mba:if>
						<Value>1</Value>
					</Option>
					<InputFieldStyle>vouchersCheckBoxStyle</InputFieldStyle>
				</Options>
			</IsSignatory>
		</List>		
		</ComboList>		
	</IsSignatoryCheck>	
	<mba:set var="selected"><mbaParams:value key="AllowBrowser"/></mba:set>
	<AllowBrowserCheck>
		<Type>StructuredCombo</Type>
		<ComboList>
		<List>	
			<AllowBrowser> 
				<Type word-wrap="True">CheckBox</Type> 
				<DisplayStyle>C</DisplayStyle>
				<DisplayType>FilteredList</DisplayType> 
				<Options>
					<Option>
						<Content><fmt:message key="User.Management.Allow.Browser"/></Content>
						<mba:if test="${selected eq '1'}">
							<Checked>1</Checked>
						</mba:if>
						<Value>1</Value>
					</Option>
				</Options>
				<InputFieldStyle>vouchersCheckBoxStyle</InputFieldStyle>
			</AllowBrowser>
		</List>		
		</ComboList>		
	</AllowBrowserCheck>	
			
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>clearBoth</Style>
	</SampleDivStart>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsDiv</Style>
	</SampleDivStart>
	<ButtonPanel>
		<Type>StructuredCombo</Type>
		<ComboList>
				<List>
					<Continue>
						<Type>Button</Type>
						<DisplayType>Submit</DisplayType>
						<Value><fmt:message key="Button.Continue"/></Value>
						<Style>continueButton</Style>
					</Continue>
					<Cancel>
						<Type>Button</Type>
						<DisplayType>Submit</DisplayType>
						<Value><fmt:message key="Button.Cancel"/></Value>
						<ValidationEnabled>False</ValidationEnabled>
						<Style>cancelButton</Style>
					</Cancel>
				</List>
			</ComboList>
	</ButtonPanel>
	<Line1>
		<Type>DIVEnd</Type>
        <Value>Line1</Value>
        <Style></Style>
    </Line1>
	<Line1>
		<Type>DIVEnd</Type>
        <Value>Line1</Value>
        <Style></Style>
    </Line1>
   
	<mba:mbparam/>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey> 

</AB_UserMgmtRegister_BasicInfo>