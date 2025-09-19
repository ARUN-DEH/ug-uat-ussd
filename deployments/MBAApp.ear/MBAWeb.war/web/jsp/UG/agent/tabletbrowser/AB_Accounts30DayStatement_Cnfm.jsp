<%@ include file="AB_IncludeImports.jsp"%>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<AB_Accounts30DayStatement_Cnfm>
<mba:set var="title"><fmt:message key='HomePage.Accounts'/></mba:set>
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
		<Content><fmt:message key="Accounts.30DayStatement"/></Content>
	</Label>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionMainDiv</Style>
	</SampleDivStart>
	<jsp:include page="AB_Accounts30DayStatement_BreadCrumb_Step3.jsp">
		<jsp:param name="title" value="bc_accounts"/>
	</jsp:include>
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>transactionBar</Style>
	</SampleDivStart>
	<%@ include file="AB_Error.jsp"%>
	<FromAccount_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<FromAccount_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="Accounts.SelectedAccount"/></Content>
				</FromAccount_lbl>
				<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>
				<FromAccount_Value>
					<Type>Display</Type>
					<Content><mba:out value="${sessionScope.AccountsVO[FromAccount].maskedAcctNumber}"/></Content>
				</FromAccount_Value>
			</List>
		</ComboList>
	</FromAccount_div>
		
	<OTP_div>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<OTP_lbl>
					<Type>Display</Type>
					<Content><fmt:message key="OTP"/></Content>
				</OTP_lbl>
				<OTP>
					<Type>Password</Type>
					<Size>5</Size>
				</OTP>
			</List>
		</ComboList>
	</OTP_div>
	<%-- <%@ include file="AB_DeliveryMechanism.jsp"%> --%> 
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<InfoMethod>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<InfoMethod_lbl1>
					<Type>Display</Type>
					<Content><fmt:message key="Info.Method"/></Content>
					<Style>infoMethodStyle</Style>
				</InfoMethod_lbl1>
			</List>
		</ComboList>
	</InfoMethod>	
	
	<mba:set var="selected"><fmt:message key="EmailCheckBox"/></mba:set>	
	<CheckBox_Email>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<EmailCheckBox> 
					<Type>CheckBox</Type> 
					<DisplayStyle>C</DisplayStyle>
					<Options>
						<Option>
							<mba:if test="${selected eq '1'}">
								<Checked>1</Checked>
							</mba:if>
							<Value>1</Value>
							<Content><fmt:message key="Email"/></Content>
						</Option>
					</Options>
				</EmailCheckBox>
				<Email>
					<Type>Text</Type>
					<Size>50</Size>
					<%-- <Value><mbaParams:value key="Email"/></Value> --%>
				</Email> 
			</List>
		</ComboList>
	</CheckBox_Email>
	<Line1>
	<Type>DIVEnd</Type>
	<Value>Line1</Value>
	</Line1>
	
	<FROMDATE>
		<Type>HiddenDisplay</Type>
		<Content><mbaParams:decrementDate dateDiff="30" dateFormat="yyyy-MM-dd"/></Content>
	</FROMDATE>
	<jsp:useBean id="now" class="java.util.Date" />
	<TODATE>
		<Type>HiddenDisplay</Type>
		<Content><fmt:formatDate value ="${now}" pattern="yyyy-MM-dd"/></Content>
	</TODATE>	
	
	<SampleDivStart>
		<Type>DIVStart</Type>
		<Style>buttonsDiv</Style>
	</SampleDivStart>
	<ButtonPanel>
		<Type>StructuredCombo</Type>
		<ComboList>
			<List>
				<Back>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Back"/></Value>
					<ValidationEnabled>False</ValidationEnabled> 
					<Style>continueButton</Style>
				</Back>
				<Continue>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value><fmt:message key="Button.Confirm"/></Value>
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
	
</AB_Accounts30DayStatement_Cnfm>
</mba:otherwise>
</mba:choose>
