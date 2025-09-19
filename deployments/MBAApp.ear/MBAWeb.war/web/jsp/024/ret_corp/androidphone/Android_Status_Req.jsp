<%@ include file="CommonInclude.jsp" %>

<Android_Status_Req>


	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Status Of Requests</Name>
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

			<!-- <Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>



			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3> -->

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<!-- <Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Date Range:</Content>
						<Style>Display_ActDisplays1</Style>
					</Display>
				</xxxx>
			</List>
			<List>


				<xxxx>
					<Start_DateImage>
						<Type>Date</Type>
						<Placeholder>From</Placeholder>
						<Style>ActextSmall2</Style>

					</Start_DateImage>
				</xxxx>
			</List>

			<List>
				<xxxx>
					<End_DateImage>
						<Type>Date</Type>
						<Placeholder>To</Placeholder>
						<Size>35</Size>

						<Style>ActextSmall2</Style>
					</End_DateImage>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>-->
	
	
	<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							
								<Display>
									<Type>Display</Type>
									<Content>Date</Content>
									<Style>Display_Act</Style>
								</Display>
							
						</List>
						<List>
							<Combo1>
								<Type>Combo</Type>
								<Style>Display_Act_Date</Style>
								<ComboList>
									<List>
										
											<TXN_DATE_FROM>
												<Type>Date</Type>
												<Style>ActextSmall</Style>
												<ValidationEnabled>False</ValidationEnabled>
											</TXN_DATE_FROM>
										
									</List>
									
									<List>
										
											<TXN_DATE_TO>
												<Type>Date</Type>
												<Size>35</Size>
												<Style>ActextSmall</Style>
												<ValidationEnabled>False</ValidationEnabled>
											</TXN_DATE_TO>
										
									</List>
								</ComboList>
							</Combo1>
						</List>
					</ComboList>
				</Combo1>
	
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							
					<Type>Display</Type>
					<Content>Service Request Category</Content>    
					<Style>Display_Act</Style>   					 						
				
			</List>
				<List>
					<Categories>	
						<Type>Options</Type>
						<Style>MovieDropDownStyle</Style>
                        <DisplayStyle>C</DisplayStyle>
						<Options>
						
						<mba:out name="Category" object="cache"/>
					
						</Options>
		     		</Categories>
						</List>
			</ComboList>	
		</Combo1>
		
			<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
		
	<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							
					<Type>Display</Type>
					<Content>Status</Content>    
					<Style>Display_Act</Style>   					 						
				
			</List>
				<List>
					<RequestStatus>	
						<Type>Options</Type>
						<Style>MovieDropDownStyle</Style>
                        <DisplayStyle>C</DisplayStyle>
					<Options>
						<mba:out name="Status" object="cache"/>
					</Options>
		     		</RequestStatus>
						</List>
			</ComboList>	
		</Combo1>
		
	<!-- <Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Service Request Category:</Content>
					<Style>Display_ActDisplays1</Style>
				</Text>
			</List>
			<List>
				<Options1>
					<Type>Options</Type>
					<Style>FBOptionDisplay5</Style>

					<Options>
						<Option>
							<Content>Select Service </Content>
							<Value>1</Value>
							<Selected>1</Selected>
						</Option>
						<Option>
							<Content>Select</Content>
							<Value>2</Value>
							<Selected>0</Selected>
						</Option>
					</Options>
				</Options1>
			</List>
		</ComboList>
	</Combo1>
		
		<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Status:</Content>
					<Style>Display_ActDisplays1</Style>
				</Text>
			</List>
			<List>
				<Options1>
					<Type>Options</Type>
					<Style>FBOptionDisplay5</Style>

					<Options>
						<Option>
							<Content>Select Service</Content>
							<Value>1</Value>
							<Selected>1</Selected>
						</Option>
						<Option>
							<Content>SelectService</Content>
							<Value>2</Value>
							<Selected>0</Selected>
						</Option>
					</Options>
				</Options1>
			</List>
		</ComboList>
	</Combo1>-->
		
	<LineBreak1>
        <Type>LineBreak</Type> 
	</LineBreak1>
		<DivDataType>
		<Type>DIVEnd</Type>
	
		<Value>DivDataType</Value>
	</DivDataType>
	
			<ButtonCombo>
			<Type>Combo</Type>
			<Style>FBretbuttonCombostyle</Style>
			<ComboList>
			<List>
					<Button>
						<Type>Button</Type>
						<DisplayType>Button</DisplayType>
						<Value>Cancel</Value>
						<Style>FBcancel_button</Style>	
						<OnClick>Android_ChequesLandingPage</OnClick>				
					</Button>
				</List>
				<List>
					<SubmitOfflineRq>
						<Type>Button</Type>
						<DisplayType>Submit</DisplayType>
						<Value>Requests</Value>
						<Style>FBsubmit_button</Style>
					</SubmitOfflineRq>

				</List>
			</ComboList>
		</ButtonCombo>
		
	<!-- <ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ButtonConfirm>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Requests</Value>
					<Style>FBOKbuttonAcc</Style>
					<OnClick>Android_Statusenquiry_Submit</OnClick>
				</ButtonConfirm>
			</List>
			<List>

			</List>
		</ComboList>
	</ButtonCombo>-->

				<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>

</Android_Status_Req>
