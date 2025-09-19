<%@ include file="CommonInclude.jsp" %>
<Android_CCDetails>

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
			                        <Url>Android_CCTxnHistRq&amp;</Url>
                                                
                                                <!--<Himg3>faq_btn.png</Himg3>
                                                <Hlink3>NoPageLink</Hlink3>-->
                                                
                                                <mba:Help/>												
												

                                              <Endflg>EndHere</Endflg>
                                              <Flg>Y</Flg>

                                </Data>
                </HeaderCustom>		


<mba:set var="index" value="${CREDIT_ACCOUNT}"/>
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo>
           <Type>Combo</Type>
           <Style>Acctdetback</Style>
           <Comlolist>
				<Combo1>
					<ImageLink1LeftMini>
						<mba:if test= "${CREDIT_ACCOUNT ne '0'}">
					    <Type>ImageLink</Type>
						<ImgSrc>naarrowdown_left.png</ImgSrc>
						<URL>Android_CCDetailRq&amp;CREDIT_ACCOUNT=${index-1}</URL>
					</mba:if>
					<mba:if test= "${CREDIT_ACCOUNT eq '0'}">
					     <Type>Display</Type>
					     <Content></Content>
					</mba:if>
					<Style>ArrowStyleLeft_BalInq</Style>
					</ImageLink1LeftMini>
			
				</Combo1>
			

				<Combo1>
						<Combo>
					    <Type>Combo</Type>
					    <Style>AcctdetbackMainVertical_BalInq</Style>
					    <Comlolist>
							<Combo2>
								<Type>Combo</Type>
								<Style>FBretHorizontalAlign1</Style>
								<ComboList>
									<List>
										<Text>
											<Type>Display</Type>
											<Content>Credit Card Number</Content>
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
							</Combo2>
					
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
						</Comlolist>
    				</Combo>
			</Combo1>
		
			<Combo1>  
		 		<ImageLink1LeftMini>                
		  		<mba:if test= "${CREDIT_ACCOUNT ne CREDIT_ACCOUNTS_LENGTH}">
				<Type>ImageLink</Type>
				<ImgSrc>naarrowdown.png</ImgSrc>
				<URL>Android_CCDetailRq&amp;CREDIT_ACCOUNT=${index+1}</URL>
				</mba:if>	
				<mba:if test= "${CREDIT_ACCOUNT eq CREDIT_ACCOUNTS_LENGTH}">
			     <Type>Display</Type>
			     <Content></Content>
				</mba:if>
				<Style>ArrowStyleRight_BalInq</Style>
			    </ImageLink1LeftMini>
		  </Combo1>
	  </Comlolist>
    </Combo>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<ButtonCombo>
					<Type>Combo</Type>
					<Style>FBRetailComboStyle</Style>
					<ComboList>
						<List>
							<ViewDetails>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>View Details</Value>
								<Style>FBsubmit_button</Style>
							</ViewDetails>
						</List>
						<List>
							<BtnPay>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Pay</Value>
								<Style>FB_myFBSubmit</Style>
							</BtnPay>
						</List>
					</ComboList>
				</ButtonCombo>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

	<mba:mbparam/>
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
                        
              </Data>        
    </Back>
</Android_CCDetails>
