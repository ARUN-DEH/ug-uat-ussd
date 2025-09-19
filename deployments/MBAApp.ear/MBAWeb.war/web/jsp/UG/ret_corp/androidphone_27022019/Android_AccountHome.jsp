<%@ include file="CommonInclude.jsp" %>

<Android_AccountHome>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			
			<Header>Accounts</Header>
			<HeadIndicator>NotHead</HeadIndicator>
			<Dummy>Dummy</Dummy>
			<Dummy>Dummy</Dummy>
			<Dummy>Dummy</Dummy>
			<Dummy>Dummy</Dummy>
			<Dummy>dummy</Dummy>
			
			<Icon1>alertson_normal.png</Icon1>
			<Link1>NoPageLink</Link1>
			
			<Icon2>statistics_normal.png</Icon2>
			<Link2>NoPageLink </Link2>
			<Icon3>sale_normal.png</Icon3>
			<Link3>NoPageLink </Link3>
			
			<Icon4>favourite_normal.png</Icon4>
			<Link4>NoPageLink</Link4>
			
			<Icon5>preferences_normal.png</Icon5>
			<Link5>NoPageLink</Link5>
			
			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>
			<mba:favorite/>	
			<mba:Help/>
			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->
				 <Endflg>EndHere</Endflg>
             <Flg>N</Flg>
		</Data>
	</HeaderCustom>	

	<OprAcct>
		<Type>Custom</Type>
		<DataTypeName>Expand</DataTypeName>
		<Data>
			<Header>Operative Accounts</Header>
			<Style>titleLeftDisplay_Expand12</Style>
			<DatePerRow>3</DatePerRow>
			
		<mba:choose>
		<mba:when test="${empty(ValueObject1)}">
		 <Message>No operative accounts linked</Message>	
		  </mba:when>  
		  <mba:otherwise> 		
			<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">			
				<ACCOUNT_ID><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></ACCOUNT_ID>
				<Style>titleLeftDisplay_Expands</Style>
				<Header>Available Balance </Header>
				<Style>titleLeftDisplay_ExpandGreen2</Style>
				<Amount><mba:out value="${accounts.accountBalance}"/></Amount>
				<Style>${accounts.balanceType == 'Positive' ? 'titleLeftDisplay_ExpandGreen' : 'titleLeftDisplay_ExpandRed'}</Style>
				<Header>Account Type </Header>
				<Style>titleLeftDisplay_ExpandGreen2</Style>
				<AccountType><mba:out value="${accounts.subAccountTypeToDescription}"/></AccountType>
				<Style>titleLeftDisplay_ExpandGreen2</Style>
				<URL>Android_OprBalance&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${accounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${accounts.accountType}"/>&amp;CURRENCY=<mba:out value="${accounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/></URL>
			</mba:forEach>
			</mba:otherwise>
</mba:choose>
		</Data>
	</OprAcct>
	
	<DepAcct>
		<Type>Custom</Type>
		<DataTypeName>Expand</DataTypeName>
		<Data>
			<Header>Deposit Accounts</Header>
			<Style>titleLeftDisplay_Expand12</Style>
			<DatePerRow>3</DatePerRow>
			<mba:choose>
		<mba:when test="${empty(ValueObject2)}">
		 <Message>No deposit accounts linked</Message>	
		  </mba:when>  
		  <mba:otherwise>
			<mba:forEach items="${ValueObject2}" var="accounts" varStatus="position">
			<AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
			<Style>titleLeftDisplay_Expands</Style>
			<Header>Available Balance: </Header>
				<Style>titleLeftDisplay_ExpandGreen2</Style>
			<Amount><mba:out value="${accounts.accountBalance}"/></Amount>
			<Style>${accounts.balanceType == 'Positive' ? 'titleLeftDisplay_ExpandGreen' : 'titleLeftDisplay_ExpandRed'}</Style>
			<Header>Account Type </Header>
			<Style>titleLeftDisplay_ExpandGreen2</Style>
			<AccountType><mba:out value="${accounts.subAccountTypeToDescription}"/></AccountType>
			<Style>titleLeftDisplay_ExpandGreen2</Style>
				<URL>Android_Dep_Balance_Ministatement&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${accounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${accounts.accountType}"/>&amp;CURRENCY=<mba:out value="${accounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/></URL>
			</mba:forEach>
				</mba:otherwise>
</mba:choose>
		</Data>
	</DepAcct>
	
	<LoanAcct>
		<Type>Custom</Type>
		<DataTypeName>Expand</DataTypeName>
		<Data>
			<Header>Loan Accounts</Header>
			<Style>titleLeftDisplay_Expand12</Style>
			<DatePerRow>3</DatePerRow>
			<mba:choose>
			
		<mba:when test="${empty(ValueObject3)}">
		 <Message>No loan accounts linked</Message>	
		  </mba:when>  
		  <mba:otherwise>
			<mba:forEach items="${ValueObject3}" var="accounts"  varStatus="position">			
			<AccountNo><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></AccountNo>
			<Style>titleLeftDisplay_Expands</Style>
			<Header>Available Balance: </Header>
				<Style>titleLeftDisplay_ExpandGreen2</Style>
			<Amount><mba:out value="${accounts.accountBalance}"/></Amount>
			<Style>${accounts.balanceType == 'Positive' ? 'titleLeftDisplay_ExpandGreen' : 'titleLeftDisplay_ExpandRed'}</Style>
			<Header>Account Type </Header>
				<Style>titleLeftDisplay_ExpandGreen2</Style>
			<AccountType><mba:out value="${accounts.subAccountTypeToDescription}"/></AccountType>
			<Style>titleLeftDisplay_ExpandGreen2</Style>
				<URL>Android_Lon_Balance_Ministatement&amp;MAIN_ACCOUNT_TYPE=<mba:out value="${accounts.mainAccountType}"/>&amp;ACCOUNT_TYPE=<mba:out value="${accounts.accountType}"/>&amp;CURRENCY=<mba:out value="${accounts.currencyCode}"/>&amp;ACCOUNT_IDX=<mba:out value="${position.index}"/></URL>
			</mba:forEach>
			
		</mba:otherwise>
</mba:choose>
		</Data>
	</LoanAcct>
	
<mba:choose>
	<mba:when test="${USER_TYPE eq '1'}">
	<DematAcct>
		<Type>Custom</Type>
		<DataTypeName>Expand</DataTypeName>
		<Data>
			<Header>Demat Accounts</Header>
			<Style>titleLeftDisplay_Expand12</Style>
			<DatePerRow>1</DatePerRow>
				<mba:choose>
		<mba:when test="${empty(DEMAT_ACCOUNTS)}">
		 <Message>No demat accounts linked</Message>	
		  </mba:when>  
		  <mba:otherwise>
			<mba:forEach items="${DEMAT_ACCOUNTS}" var="dematAccounts" varStatus="position">
			<AccountNo><mba:out value="${dematAccounts.accNo}" entity="ACCOUNTID"/></AccountNo>
			<Style>titleLeftDisplay_Expands</Style>
			<URL>Android_DematMenuRq&amp;DRPDWN_AccountNumber=<mba:out value="${position.index}"/></URL>
			</mba:forEach>
</mba:otherwise>
</mba:choose>
		</Data>
	</DematAcct>
	</mba:when>
</mba:choose>
	
	<CreditAcct>
		<Type>Custom</Type>
		<DataTypeName>Expand</DataTypeName>
		<Data>
			<Header>Credit Cards</Header>
			<Style>titleLeftDisplay_Expand12</Style>
			<DatePerRow>3</DatePerRow>
				<mba:choose>
		<mba:when test="${empty(ValueObject4)}">
		 <Message>No credit card accounts linked</Message>	
		  </mba:when>  
		  <mba:otherwise>
			<mba:forEach items="${ValueObject4}" var="ccSummary" varStatus="position">
			<AccountNo><mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/></AccountNo>
			<Style>titleLeftDisplay_Expands</Style>
			<Header>Amount Due </Header>
				<Style>titleLeftDisplay_ExpandGreen2</Style>
			<Amount><mba:out value="${ccSummary.amountDue}"/></Amount>
			<Style>titleLeftDisplay_ExpandGreen</Style>
			<Header>Due Date</Header>
				<Style>titleLeftDisplay_ExpandGreen2</Style>
			<DueDate><mba:out value="${ccSummary.asOfDate}"/></DueDate>
			<Style>titleLeftDisplay_ExpandGreen</Style>
			<URL>Android_CCDetailRq&amp;CREDIT_ACCOUNT=${position.index}</URL>
			</mba:forEach>
			</mba:otherwise>
</mba:choose>
		</Data>
	</CreditAcct>
	
	
	<eStatementCriteriaRq>
			<Type>Button</Type>
			<DisplayType>Button</DisplayType>
			<Value>EStatements</Value>
			<Style>footertext2</Style>
			<OnClick>EStatementCriteria</OnClick>
	</eStatementCriteriaRq>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
		<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>N</BackRqd>
                        <ToastMessage>Back disabled</ToastMessage>
              </Data>        
		</Back>
		
</Android_AccountHome>
