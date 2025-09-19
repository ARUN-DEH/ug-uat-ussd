<%@ include file="CommonInclude.jsp" %>
<Android_BankDetails>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Add Beneficiary</Name>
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

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>

			<mba:Help/>
			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	
			
		<Display>
					<Type>Display</Type>
					<Content>Beneficiary Bank Details</Content> 
					<Style>FBJAmount</Style> 
				</Display>
				
				
				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
					<Value>DivDataType</Value>
				</DivDataType>
				<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Bank</Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<BankName>
								<Type>Options</Type>								
								<Style>FBOptionDisplay3</Style>
								<Options>
									
									<mba:forEach items="${ValueObject10}" var="bankName" varStatus = "bankIndex"> <%-- Modified By Swagath for CR34 [Ticket ID: 656195] [Routing Number Text Box] --%>
										<Option>
											<Content><mba:out value="${bankName}" /></Content>
											<Value><mba:out value="${bankName}"/></Value> <%-- Modified By Swagath for CR34 [Ticket ID: 656195] [Routing Number Text Box] --%>
										</Option>
									</mba:forEach>
								</Options>
							</BankName>
						</List>
					</ComboList>
				</Combo1>
<%-- Added By Swagath for CR34 [Ticket ID: 656195] [Routing Number Text Box] Starts --%>					
				<Combo2>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Routing Number</Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Routing_Num>
									<Type>Text</Type>
									<Placeholder></Placeholder>
									<Style>Actext2_Next</Style>
									<Size>32</Size>
									<Rqd>True</Rqd>
								</Routing_Num>
							</xxxx>
						</List>
					</ComboList>
				</Combo2>	
<%-- Added By Swagath for CR34 [Ticket ID: 656195] [Routing Number Text Box] Ends --%>				
				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
			
				<Display>
					<Type>Display</Type>
					<Content> Confirmation Details Via</Content>
					<Style>FBJAmount</Style>
				</Display>
				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
					<Value>DivDataType</Value>
				</DivDataType>

				<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Channel</Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>

						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Address</Content>
									<Style>Display_Act1</Style>
								</Display>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>

				<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<NOTIFICATION_CHANNEL1>
								<Type>Options</Type>
								<TSize>100</TSize>								
								<Style>FBOptionDisplay2</Style>
								<Options>
									<Option>
									<Content>Select</Content>
									<Value>Select</Value>
									</Option>
									<Option>
									<Content>SMS</Content>
									<Value>SMS</Value>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									</Option>
									</Options>
							</NOTIFICATION_CHANNEL1>
						</List>
						<List>
							<xxxx>
								<NOTIFICATION_ADDRESS1>
									<Type>Text</Type>
									<PlaceHolder></PlaceHolder>	
									<Size>30</Size>								
									<Style>Actext3_Next</Style>
								</NOTIFICATION_ADDRESS1>
							</xxxx>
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
							<NOTIFICATION_CHANNEL2>
								<Type>Options</Type>
								<TSize>100</TSize>								
								<Style>FBOptionDisplay2</Style>
								<Options>
									<Option>
									<Content>Select</Content>
									<Value>Select</Value>
									</Option>
									<Option>
									<Content>SMS</Content>
									<Value>SMS</Value>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									</Option>
									</Options>
							</NOTIFICATION_CHANNEL2>
						</List>
						<List>
							<xxxx>
								<NOTIFICATION_ADDRESS2>
									<Type>Text</Type>
									<PlaceHolder></PlaceHolder>	
									<Size>30</Size>								
									<Style>Actext3_Next</Style>
								</NOTIFICATION_ADDRESS2>
							</xxxx>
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
							<NOTIFICATION_CHANNEL3>
								<Type>Options</Type>
								<TSize>100</TSize>								
								<Style>FBOptionDisplay2</Style>
								<Options>
									<Option>
									<Content>Select</Content>
									<Value>Select</Value>
									</Option>
									<Option>
									<Content>SMS</Content>
									<Value>SMS</Value>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									</Option>
									</Options>
							</NOTIFICATION_CHANNEL3>
						</List>
						<List>
							<xxxx>
								<NOTIFICATION_ADDRESS3>
									<Type>Text</Type>
									<PlaceHolder></PlaceHolder>	
									<Size>30</Size>								
									<Style>Actext3_Next</Style>
								</NOTIFICATION_ADDRESS3>
							</xxxx>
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
							<NOTIFICATION_CHANNEL4>
								<Type>Options</Type>
								<TSize>100</TSize>								
								<Style>FBOptionDisplay2</Style>
								<Options>
									<Option>
									<Content>Select</Content>
									<Value>Select</Value>
									</Option>
									<Option>
									<Content>SMS</Content>
									<Value>SMS</Value>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									</Option>
									</Options>
							</NOTIFICATION_CHANNEL4>
						</List>
						<List>
							<xxxx>
								<NOTIFICATION_ADDRESS4>
									<Type>Text</Type>
									<PlaceHolder></PlaceHolder>	
									<Size>30</Size>								
									<Style>Actext3_Next</Style>
								</NOTIFICATION_ADDRESS4>
							</xxxx>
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
							<NOTIFICATION_CHANNEL5>
								<Type>Options</Type>
								<TSize>100</TSize>								
								<Style>FBOptionDisplay2</Style>
								<Options>
									<Option>
									<Content>Select</Content>
									<Value>Select</Value>
									</Option>
									<Option>
									<Content>SMS</Content>
									<Value>SMS</Value>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									</Option>
									</Options>
							</NOTIFICATION_CHANNEL5>
						</List>
						<List>
							<xxxx>
								<NOTIFICATION_ADDRESS5>
									<Type>Text</Type>
									<PlaceHolder></PlaceHolder>	
									<Size>30</Size>								
									<Style>Actext3_Next</Style>
								</NOTIFICATION_ADDRESS5>
							</xxxx>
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
							<NOTIFICATION_CHANNEL6>
								<Type>Options</Type>
								<TSize>100</TSize>								
								<Style>FBOptionDisplay2</Style>
								<Options>
									<Option>
									<Content>Select</Content>
									<Value>Select</Value>
									</Option>
									<Option>
									<Content>SMS</Content>
									<Value>SMS</Value>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									</Option>
									</Options>
							</NOTIFICATION_CHANNEL6>
						</List>
						<List>
							<xxxx>
								<NOTIFICATION_ADDRESS6>
									<Type>Text</Type>
									<PlaceHolder></PlaceHolder>	
									<Size>30</Size>								
									<Style>Actext3_Next</Style>
								</NOTIFICATION_ADDRESS6>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
				
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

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
							<ContinueRq>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Continue</Value>
								<Style>FB_myFBSubmit</Style>								
							</ContinueRq>
						</List>
					</ComboList>
				</ButtonCombo>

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
</Android_BankDetails>