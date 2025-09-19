<%@ include file="CommonInclude.jsp" %>

<Android_Status_Req>


	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Service Request Status</Name>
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
			
			<mba:favorite/>
			<mba:Help/>
			<Endflg>EndHere</Endflg>
			<Flg>N</Flg>
		</Data>
	</HeaderCustom>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>


	
	<Display>
		<Type>Display</Type>
		<Content>Enter the From Date and To Date, or the Reference Id</Content>
		<Style>FBJAmount</Style>
	</Display>	
	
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
						<TSize>100</TSize>
						<Rqd></Rqd>
					<Style>FBOptionDisplay3</Style>
					
					<Options>
						<Option>
										
						 <Content>All</Content>
                            <Value>All</Value>
					</Option>				
						<mba:out name="Status" object="cache"/>
					</Options>
		     		</RequestStatus>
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
							
								<Display>
									<Type>Display</Type>
									<Content>Date Range</Content>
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
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>ReferenceId</Content>
									<Style>Display_Act</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<ReferenceId>
									<Type>Number</Type>
									
									<PlaceHolder></PlaceHolder>
									<Style>Actext3</Style>
									<Size>25</Size>
								</ReferenceId>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
			
			<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>	
	
		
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
					<ButtonCancel>
						<Type>Button</Type>
						<DisplayType>Button</DisplayType>
						<Value>Cancel</Value>
						<Style>FBcancel_button</Style>	
						<OnClick>Android_ServiceRqs</OnClick>				
					</ButtonCancel>
				</List>
				<List>
					<SubmitRq>
						<Type>Button</Type>
						<DisplayType>Submit</DisplayType>
						<Value>Requests</Value>
						<Style>FBsubmit_button</Style>
					</SubmitRq>

				</List>
			</ComboList>
		</ButtonCombo>
		
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>

</Android_Status_Req>
