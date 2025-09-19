<%@ include file="CommonInclude.jsp" %>
<Android_CCViewDetails>

	<HeaderCustom>
                                <Type>Custom</Type>
                                <DataTypeName>PageHead</DataTypeName>
                                <Data>
                                                <Style1>FBHeadingLeft</Style1>             
                                                <Name>Billing Details</Name>
                                                <HeadIndicator>NA</HeadIndicator>
                                                <Dummy1>NA</Dummy1>
                                                <Dummy2>NA</Dummy2>
                                                <Dummy3>NA</Dummy3>
                                                <Dummy4>NA</Dummy4>
                                                <Dummy5>NA</Dummy5>
                                                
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
                                                
                                                <Himg2>search.png</Himg2>
			                                    <Url>Android_CCTxnHistRq</Url>
                                                
                                                <!--<Himg3>faq_btn.png</Himg3>
                                                <Hlink3>NoPageLink</Hlink3>-->
                                                
                                                <mba:Help/>			
												

                                              <Endflg>EndHere</Endflg>
                                              <Flg>Y</Flg>

                                </Data>
                </HeaderCustom>		



	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Combo2>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Statement Date</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.statementDate}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo2>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Amount Due</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${ValueObject5.totalAmountDue} ${ValueObject5.currencyCode}</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Due Date</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.dueDate}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Available Credit Limit</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.availableCreditLimit}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Available Cash Limit</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.availableCashLimit}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Reward Points</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.rewardPoints}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
		<Combo5>
		<Type>Combo</Type>
		<Style>FBCombowithbg</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Credit Card Details</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Card Number</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.cardNo}" entity="CREDITCARDNO"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Account Name</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.accountName}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Status</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.status}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Card Type</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.cardType}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Card Issuer</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.cardIssuer}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Available Credit Limit</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.availableCreditLimit}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Available Cash Limit</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.availableCashLimit}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Total Amount Due</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${ValueObject5.totalAmountDue} ${ValueObject5.currencyCode}</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Last Billed Amount</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.lastBilledAmount}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo4>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Total Credit Limit</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.totalCreditLimit}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo4>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Total Cash Limit</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.totalCashLimit}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Purchases</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.purchases}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Previous Balances</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.previousBalances}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Cash Advance</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.cashAdvance}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Payment Credit</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.paymentCredit}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Late Payment Charges</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.latePaymentCharges}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Service Charges</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.serviceCharges}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Billing Date</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.statementDate}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Payment Due Date</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.dueDate}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo5>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign1</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Reward Points Closing Balance</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>
							<mba:set var="cc" value="${ValueObject5}"/>
							<mba:out value="${cc.rewardPoints}"/>
					</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo5>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

	<mba:mbparam/>
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
                       
              </Data>        
    </Back>
</Android_CCViewDetails>
