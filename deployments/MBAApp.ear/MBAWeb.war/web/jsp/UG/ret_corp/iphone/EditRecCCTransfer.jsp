<%@ include file="CommonInclude.jsp" %>
<EditRecCCTransfer>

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
		<Mode View="GenericView" X="9" Y="0" Width="300" Height="465" />
		<Rec1>
			<Frame X="9" Y="40" Width="300" Height="465" Style="" />
			<Column1>

				<FirstHeaderImage>
					<Type>Image</Type>
					<ImgSrc>bg1.png</ImgSrc>
					<AltText></AltText>
					<Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
					<Frame X="0" Y="0" Width="300" Height="455" />
				</FirstHeaderImage>

				<mba:set var="transfer" value="${SELECTED_SCH_TRANSFER}"></mba:set>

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
						<mba:forEach items="${CRN}" var="cocd" >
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
						<mba:forEach items="${REC_FREQ}" var="cocd" >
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
                                <Content>Holiday</Content>
                                <Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                <Frame X="5" Y="255" Width="100" Height="40" />
                            </HolidayDisplay>
                            
                            <HOL_CRIT>
                                <Type word-wrap="True">RadioButton</Type> 
                                <Title></Title> 
                                <DisplayStyle>OBO</DisplayStyle>
                                <Options>
                                   <mba:set var="holCrit" value="${transfer.holidayCriteria}"></mba:set>
									<mba:forEach items="${HOLIDAY_CRIT}" var="cocd">
										<Option>
											<Content></Content>
											<Value><mba:out value="${cocd.code}" /></Value>
											<mba:choose>
                                               <mba:when test="${cocd.code eq holCrit}">
                                             	<Checked>1</Checked>
                                             	</mba:when>
                                            </mba:choose>											
										</Option>
									</mba:forEach>
                                </Options>
                                <Style>CheckBoxTwo</Style> 
                                <Frame X="90" Y="235" Width="30" Height="90" />
                            </HOL_CRIT> 
                             
                            <mba:set var="ycord" value="${255}"></mba:set>
                            <mba:forEach items="${HOLIDAY_CRIT}" var="cocd" >
                            <Holiday_Criteria_Display>
                            			<Type>Display</Type>
                                		<Content><mba:out value="${cocd.description}"/></Content>
                                		<Style>FMB_10.2.1_NormalDisplayStyle</Style>
                                		<Frame X="130" Y="${ycord}" Width="150" Height="40" />
                            </Holiday_Criteria_Display>
                             <mba:set var="ycord" value="${ycord+20}"></mba:set>   
                            </mba:forEach>
                            
                        <InstallmentsDisplay>
					<Type>Display</Type>
					<Content>No. Of Days</Content>
					<Style>FMB_10.2.1_NormalDisplayStyle</Style>
					<Frame X="5" Y="330" Width="100" Height="30" />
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
					<Frame X="90" Y="330" Width="100" Height="30" />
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
					<Frame X="5" Y="365" Width="100" Height="40" />
				</RemarkDisplay>

				<REMARKS>
					<Type>Text</Type>
					<Title></Title>
					<Rqd></Rqd>
					<Style>FMB_10.2.1_SearchTransactions_TextStyle</Style>
					<Placeholder></Placeholder>
					<Size>25</Size>
					<Frame X="90" Y="370" Width="175" Height="30" />
				</REMARKS>

				<ContinueRq>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>Continue</Value>
					<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
					<ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
					<Target Action="Submit"></Target>
					<Frame X="150" Y="410" Width="70" Height="30" />
				</ContinueRq>

				<CancelRq>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Value>Cancel</Value>
					<Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
					<ImgSrc>cancel_normal.png</ImgSrc>
					<Target Action="Back">iPhone_TransactionMenu</Target>
					<Frame X="75" Y="410" Width="70" Height="30" />
				</CancelRq>

			</Column1>

		</Rec1>
	</SearchTransactionsFormGenericView>
	
	
				<mba:set var="frmAct" value="${FROM_ACT}"/>
				
				<EDIT_PAYMENT>
					<Type>Custom</Type>
					<DataTypeName>Select Account</DataTypeName>
					<Data>
					<Title><mba:out value="${frmAct.accountNumber}" entity="ACCOUNTID"/></Title>
					<Value><mba:out name="DEBIT_ACCOUNT_BCKP" object="cache"/></Value>
						
					<mba:forEach items="${ValueObject1}" var="account" varStatus="position">					
					
						<Title><mba:out value="${account.accountNumber}" entity="ACCOUNTID"/></Title>
						<Value>${position.index}</Value>
					
					</mba:forEach>
					</Data>
				</EDIT_PAYMENT>
 
 				<mba:set var="toAct" value="${TO_ACT}"/>
 				
	
				
				<BENEFICIARY_ID>
					<Type>Custom</Type>
					<DataTypeName>Select Credit Card</DataTypeName>					
					<Data>
					<Title><mba:out value="${toAct.cardNo}" entity="CREDITCARDNO"/></Title>
					<Value><mba:out name="CREDIT_ACCOUNT_BCKP" object="cache"/></Value>
					<mba:forEach items="${ValueObject4}" var="benf" varStatus="position">
					
					
						<Title><mba:out value="${benf.cardNo}" entity="CREDITCARDNO"/></Title>
						<Value>${position.index}</Value>
					
					</mba:forEach>
					</Data>
				</BENEFICIARY_ID>
			
			

</EditRecCCTransfer>