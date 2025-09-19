<%@ include file="CommonInclude.jsp" %>
<DeleteBeneficiaryRq>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Manage Beneficiary</Name>
			<HeadIndicator>NotHead</HeadIndicator>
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
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
        <Type>LineBreak</Type> 
	</LineBreak1>
	<mba:set var="benfDetail" value="${ValueObject3}"/>	
				<Combo1>
					<Type>Combo</Type>
					<Style>FBretHorizontalAlign</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Name</Content>
									<Style>FBret_disp11</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content><mba:out name="NAME_BNF" object="cache" /></Content>								
									<Style>FBret_disp22</Style>
								</Display>
							</xxxx>
							
						</List>
					</ComboList>
				</Combo1>
<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

				<Combo1>
					<Type>Combo</Type>
					<Style>FBretHorizontalAlign</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Nickname</Content>
									<Style>FBret_disp11</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content><mba:out name="BNF_NICK_NAME" object="cache" /></Content>								
									<Style>FBret_disp22</Style>
								</Display>
							</xxxx>
							
						</List>
					</ComboList>
				</Combo1>
<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

				<Combo1>
					<Type>Combo</Type>
					<Style>FBretHorizontalAlign</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Entity Type</Content>
									<Style>FBret_disp11</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content><mba:out name="BNF_ENTITY_TYPE" object="cache" /></Content>								
									<Style>FBret_disp22</Style>
								</Display>
							</xxxx>
							
						</List>
					</ComboList>
				</Combo1>
<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

				<Combo1>
					<Type>Combo</Type>
					<Style>FBretHorizontalAlign</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Bank Name</Content>
									<Style>FBret_disp11</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Arrow>
									<Type>Display</Type>
									<Content><mba:out name="BNF_BANK_NAME" object="cache" /></Content>
									<Style>FBret_disp22</Style>
								</Arrow>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
				<Combo1>
					<Type>Combo</Type>
					<Style>FBretHorizontalAlign</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Branch</Content>
									<Style>FBret_disp11</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Arrow>
									<Type>Display</Type>
									<Content><mba:out name="BNF_OTHERBANK_BRANCH" object="cache" /></Content>
									<Style>FBret_disp22</Style>
								</Arrow>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
				<Combo1>
					<Type>Combo</Type>
					<Style>FBretHorizontalAlign</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Account Number</Content>
									<Style>FBret_disp11</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Arrow>
									<Type>Display</Type>
									<Content><mba:out value="${benfDetail.benfAccountNo}" entity="ACCOUNTID"/></Content>
									<Style>FBret_disp22</Style>
								</Arrow>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
		
				
		<Display>
					<Type>Display</Type>
					<Content> Confirmation Details Via</Content>
					<Style>FBJAmount</Style>
				</Display>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
						
	  <mba:forEach items="${ValueObject8}" var="notificationDetails" varStatus="rowCounter">
    
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${notificationDetails.notificationChannel}</Content>
					<Style>FBret_disp11</Style>
				</Text>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${notificationDetails.notificationAddress}</Content>
					<Style>FBret_disp22</Style>
				</Text>
			</List>
		</ComboList>
	</Combo1>
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	</mba:forEach>
	<LineBreak1>
        <Type>LineBreak</Type> 
	</LineBreak1>
	<Combo1>
					<Type>Combo</Type>
					<Style>FBretHorizontalAlign</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Remarks</Content>
									<Required>Y</Required>
									<Style>FBret_disp11</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Remarks>
									<Type>Text</Type>
									<Value></Value>
									<Placeholder></Placeholder>
									<Style>FBret_disp22</Style>
									<Size>25</Size>
								</Remarks>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>

	<LineBreak1>
        <Type>LineBreak</Type> 
	</LineBreak1>
				<mba:authorization/>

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
										<CancelRq>
												<Type>Button</Type>
												<DisplayType>Button</DisplayType>
												<Value>Cancel</Value>
												<Style>FBcancel_button</Style>
												<OnClick>Android_TransactionMenu</OnClick>
											</CancelRq>
											
										</List>
										<List>
											<TransRq>
												<Type>Button</Type>
												<DisplayType>Submit</DisplayType>
												<Value>Submit</Value>
												<Style>FB_myFBSubmit</Style>	
											</TransRq>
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
</DeleteBeneficiaryRq>