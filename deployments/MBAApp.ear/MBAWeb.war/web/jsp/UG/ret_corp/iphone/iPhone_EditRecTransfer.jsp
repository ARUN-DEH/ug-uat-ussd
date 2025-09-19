<%@ include file="CommonInclude.jsp" %>
<iPhone_EditRecTransfer>

	<NavigationHeader>
		<Type>Navigation</Type>
		<Title></Title>
		<ImgSrc>Finacle_Logo.png</ImgSrc>
		<Style></Style>
	</NavigationHeader>

	<LogoutButton>
		<Type>Button</Type>
		<DisplayType>NavigationButton</DisplayType>
		<Alignment>Right</Alignment>
		<Title>Logout</Title>
		<ImgSrc>logout_plain.png</ImgSrc>
		<Target Action="Logout">FutureBank_LoginTabPage</Target>
		<Style>10.2.1_LogoutButtonStyle</Style>
	</LogoutButton>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />

	<BackButton>
		<Type>Button</Type>
		<DisplayType>NavigationButton</DisplayType>
		<Alignment>Left</Alignment>
		<Title>Back</Title>
		<ImgSrc>back.png</ImgSrc>
		<Target Action="Cancel"></Target>
		<Style>10.2.1_LogoutButtonStyle_Back</Style>
	</BackButton>

	<DashBoard_MainHeader>
		<Type>Image</Type>
		<ImgSrc>tobbar_bg.png</ImgSrc>
		<AltText></AltText>
		<Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
	</DashBoard_MainHeader>

	<DashBoard_MainHeaderDisplay>
		<Type>Display</Type>
		<Content>View Transfer Details</Content>
		<Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
	</DashBoard_MainHeaderDisplay>

	<!-- <DashBoard_HelpButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_two</Style>
		<ImgSrc>faq_btn.png</ImgSrc>
		<Target Action="New">FMB_Accounts_SearchTransactions</Target>
	</DashBoard_HelpButton> -->
<mba:Help/>
	<DashBoard_SearchButton>
		<Type>Button</Type>
		<DisplayType>Image</DisplayType>
		<Value></Value>
		<Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
		<ImgSrc>More_icon.png</ImgSrc>
		<Target Action="Submit"></Target>
	</DashBoard_SearchButton>

	<SearchTransactionsFormGenericView
		border="1">
		<Type>Table</Type>
		<Style></Style>
		<Mode View="GenericView" X="9" Y="0" Width="300" Height="520" />
		<Rec1>
			<Frame X="9" Y="40" Width="300" Height="520" Style="" />
			<Column1>

				<FirstHeaderImage>
					<Type>Image</Type>
					<ImgSrc>bg1.png</ImgSrc>
					<AltText></AltText>
					<Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
					<Frame X="0" Y="0" Width="300" Height="520" />
				</FirstHeaderImage>

				<mba:set var="transfer" value="${ValueObject4}"></mba:set>

				<ENTRY_AMT>
					<Type>Display</Type>
					<Content>Amount</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="5" Y="80" Width="100" Height="40" />
				</ENTRY_AMT>

				<ENTRY_AMT>
					<Type>Number</Type>
					<Title></Title>
					<Value><mba:out value="${transfer.totalAmount}"/></Value>
					<Rqd></Rqd>
					<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
					<Frame X="90" Y="83" Width="150" Height="30" />
				</ENTRY_AMT>

				<CurrecnyDisplay>
					<Type>Display</Type>
					<Content>Currency</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="5" Y="120" Width="100" Height="30" />
				</CurrecnyDisplay>

				<TXN_CRN>
					<Type>Options</Type>
					<Title></Title>
					<Rqd></Rqd>
					<Options>
						<mba:set var="currency" value="${transfer.transactionCurrency}"></mba:set>
						<mba:forEach items="${ValueObject5}" var="cocd" >
						<Option>
							<Content><mba:out value="${cocd.description}"/></Content>
							<Value><mba:out value="${cocd.code}"/></Value>
							<mba:choose>
				<mba:when test="${cocd.description eq currency}">
							<Selected>1</Selected>
							</mba:when>
				</mba:choose>
							</Option>
</mba:forEach>
					</Options>
					<Style>FMB_10.2.1_SearchTransactionsOptionStyleTwo</Style>
					<Placeholder>Select</Placeholder>
					<Frame X="90" Y="82" Width="100" Height="35" />
				</TXN_CRN>
				
				
				<DurationDisplay>
					<Type>Display</Type>
					<Content>Frequency</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="5" Y="157" Width="100" Height="30" />
				</DurationDisplay>

				<REC_FREQ>
					<Type>Options</Type>
					<Title></Title>
					<Rqd></Rqd>
					<Options>
						<mba:set var="frequency" value="${transfer.recurringFrequency}"></mba:set>
						<mba:forEach items="${ValueObject6}" var="cocd" >
						<Option>
							<Content><mba:out value="${cocd.description}"/></Content>
							<Value><mba:out value="${cocd.code}"/></Value>
							<mba:choose>
				<mba:when test="${cocd.description eq frequency}">
							<Selected>1</Selected>
							</mba:when>
				</mba:choose>
							</Option>
</mba:forEach>
					</Options>
					<Style>FMB_10.2.1_SearchTransactionsOptionStyle</Style>
					<Placeholder>Select</Placeholder>
					<Frame X="90" Y="117" Width="175" Height="35" />
				</REC_FREQ>

				<AmountDisplay>
					<Type>Display</Type>
					<Content>Installments</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="5" Y="192" Width="100" Height="40" />
				</AmountDisplay>

				<REC_INSTLMNT>
					<Type>Number</Type>
					<Title></Title>
					<Value><mba:out value="${transfer.noOfInstallments}"/></Value>
					<Rqd></Rqd>
					<Size>5</Size>
					<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
					<Frame X="90" Y="192" Width="150" Height="30" />
				</REC_INSTLMNT>
				
				<HolidayDisplay>
                                <Type>Display</Type>
                                <Content>On Holiday</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="5" Y="265" Width="100" Height="40" />
                            </HolidayDisplay>
                            
                            <HOL_CRIT>
                                <Type word-wrap="True">RadioButton</Type> 
                                <Title></Title> 
                                <DisplayStyle>OBO</DisplayStyle>
                                <Options>
                                   <mba:set var="holCrit" value="${ValueObject8}"></mba:set>
									<mba:forEach items="${ValueObject7}" var="cocd">
										<Option>
											<Content><mba:out value="${cocd.description}"/></Content>
											<Value><mba:out value="${cocd.code}" /></Value>
											<mba:choose>
                                               <mba:when test="${cocd.code eq holCrit}">
                                             	<Checked>1</Checked>
                                             	</mba:when>
                                            </mba:choose>											
										</Option>
									</mba:forEach>
                                </Options>
                                <Style>RadioButtonStyleGrey</Style> 
                                <Frame X="80" Y="245" Width="210" Height="120" />
                            </HOL_CRIT> 
                             
                            
                            
                        <InstallmentsDisplay>
					<Type>Display</Type>
					<Content>No. Of Days</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="5" Y="385" Width="100" Height="30" />
				</InstallmentsDisplay>

				<REC_NDAYS>
					<Type>Number</Type>
					<Title></Title>
					<mba:set var="frequency" value="Every N Days"></mba:set>
	
	<mba:choose>
				<mba:when test="${transfer.recurringFrequency eq frequency}">
						<Value><mba:out value="${transfer.noOfDays}"/></Value>
						</mba:when>
						 <mba:otherwise>
						 <Value></Value>
						 </mba:otherwise>
				</mba:choose>
					<Rqd></Rqd>
					<Size>5</Size>
					<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
					<Placeholder></Placeholder>
					<Frame X="90" Y="385" Width="100" Height="30" />
				</REC_NDAYS>    
                            
                 <DateDisplay>
					<Type>Display</Type>
					<Content>Date</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="5" Y="232" Width="100" Height="30" />
				</DateDisplay>

				<TXN_DATE>
					<Type>Date</Type>
					<Title></Title>
					<DefDay><mba:out name="DATE_DAY" object="cache" /></DefDay>
            		<DefMonth><mba:out name="DATE_MONTH" object="cache" /></DefMonth>
            		<DefYear><mba:out name="DATE_YEAR" object="cache" /></DefYear>
					<Style>FMB_10.2.1_SearchTransactionsDateBG</Style>
					<Placeholder></Placeholder>
					<ValidationEnabled>False</ValidationEnabled>
					<Frame X="90" Y="232" Width="100" Height="30" />
				</TXN_DATE>
                            
				<RemarkDisplay>
					<Type>Display</Type>
					<Content>Remarks</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="5" Y="420" Width="100" Height="40" />
				</RemarkDisplay>

				<REMARKS>
					<Type>Text</Type>
					<Title></Title>
					<Rqd></Rqd>
					<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
					<Placeholder></Placeholder>
					<Size>25</Size>
					<Frame X="90" Y="420" Width="175" Height="30" />
				</REMARKS>

				<ContinueRq>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>Continue</Value>
					<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
					<ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
					<Target Action="Submit"></Target>
					<Frame X="150" Y="470" Width="70" Height="30" />
				</ContinueRq>

				<CancelRq>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>Cancel</Value>
					<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
					<ImgSrc>cancel_normal.png</ImgSrc>
					<Target Action="Back">iPhone_TransactionMenu</Target>
					<Frame X="75" Y="470" Width="70" Height="30" />
				</CancelRq>

			</Column1>

		</Rec1>
	</SearchTransactionsFormGenericView>
	
	
				<mba:set var="frmAct" value="${ValueObject3}"/>
				
				<EDIT_PAYMENT>
					<Type>Custom</Type>
					<DataTypeName>Select Account</DataTypeName>
					<Data>
					<Title><mba:out value="${frmAct.accountNumber}" entity="ACCOUNTID"/></Title>
					<Value><mba:out name="DEBIT_ACCOUNT_MOD" object="cache"/></Value>
						
					<mba:forEach items="${ValueObject1}" var="account" varStatus="position">					
					
						<Title><mba:out value="${account.accountNumber}" entity="ACCOUNTID"/></Title>
						<Value>${position.index}</Value>
					
					</mba:forEach>
					</Data>
				</EDIT_PAYMENT>
 
 				<mba:set var="toAct" value="${ValueObject9}"/>
 				<mba:set var="txnType" value="${ValueObject10}"></mba:set>	
				<mba:set var="dummyVal" value="XFR_TRANSFER"></mba:set>
	
				<mba:choose>
				<mba:when test="${txnType eq dummyVal}">
				
				<BENEFICIARY_ID>
					<Type>Custom</Type>
					<DataTypeName>Select Account</DataTypeName>
					<Data>
					<Title><mba:out value="${toAct.accountNumber}" entity="ACCOUNTID"/></Title>
					<Value><mba:out name="CREDIT_ACCOUNT_MOD" object="cache"/></Value>
					<mba:forEach items="${ValueObject1}" var="account" varStatus="position">					
					
						<Title><mba:out value="${account.accountNumber}" entity="ACCOUNTID"/></Title>
						<Value>${position.index}</Value>
					
					</mba:forEach>
					</Data>
				</BENEFICIARY_ID>
				</mba:when>
				
				<mba:otherwise>
				<BENEFICIARY_ID>
					<Type>Custom</Type>
					<DataTypeName>Select Beneficiary</DataTypeName>					
					<Data>
					<Title><mba:out value="${toAct.beneficiaryNickName}" /></Title>
					<Value><mba:out name="CREDIT_ACCOUNT_MOD" object="cache"/></Value>
					<mba:forEach items="${ValueObject2}" var="benf" varStatus="position">
					
					
						<Title><mba:out value="${benf.beneficiaryNickName}" /></Title>
						<Value>${position.index}</Value>
					
					</mba:forEach>
					</Data>
				</BENEFICIARY_ID>
			</mba:otherwise>
			</mba:choose>
			

</iPhone_EditRecTransfer>