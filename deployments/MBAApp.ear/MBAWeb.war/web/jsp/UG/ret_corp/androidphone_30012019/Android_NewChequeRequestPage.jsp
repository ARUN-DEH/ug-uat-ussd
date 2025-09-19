<%@ include file="CommonInclude.jsp" %>	
	<Android_NewChequeRequestPage> 

	<!--  <OfflineTag>-->
	<!--  <Type>Offline</Type>-->

		<HeaderCustom>
					<Type>Custom</Type>
					<DataTypeName>PageHead</DataTypeName>
					<Data>
							<Style1>FBHeadingLeft</Style1>             
							<Name>New Cheque Book Request</Name>
							<HeadIndicator>Cheques Inquiry</HeadIndicator>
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

							<!--<Himg3>faq_btn.png</Himg3>
							<Hlink3>NoPageLink</Hlink3>-->
							<mba:favorite/>
							<mba:Help/>
						      <Endflg>EndHere</Endflg>
						      <Flg>Y</Flg>

					</Data>
			</HeaderCustom>


	<DivDataType>
		<Type>DIVStart</Type>
		<Style>myfbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>

		<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>From Account</Content>    
					<Style>Display_Act</Style>   					 						
				</Text>
			</List>
			<List>				
				 <AccountID>
				 <Type>Options</Type>							
					<Style>FBOptionDisplay2</Style> 		
					<Options>
						<mba:out name="FROM_ACCOUNTS_NEW_CHEQ" object="cache"/>        
					</Options>           
                </AccountID>
			</List>			
			</ComboList>	
		</Combo1>

		<Line>
			<Type>Line</Type>
			<Style>FBret_line</Style>				
		</Line>

		<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Total Cheques</Content>    
					<Style>Display_Act</Style>   					 						
				</Text>
			</List>
			<List>				
				<Leaves>
					<Type>Options</Type>							
					<Style>FBOptionDisplay2</Style> 		
					<Options>
						<mba:out name="NO_OF_CHEQ_NEW_CHEQ" object="cache"/>
					</Options>
				</Leaves>
			</List>			
			</ComboList>	
		</Combo1>


		<Line>
			<Type>Line</Type>
			<Style>FBret_line</Style>				
		</Line>


		<Combo3>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Charge Account</Content>     
					<Style>Display_Act</Style>  					 						
				</Text>
			</List>
				<List>				
				<ChargeAccountID>
                    <Type>Options</Type>							
					<Style>FBOptionDisplay2</Style> 		
					<Options>
            			<mba:out name="FROM_ACCOUNTS_NEW_CHEQ" object="cache"/>                   
       				</Options>               
                </ChargeAccountID>
			</List>	

			</ComboList>
		</Combo3>



		<Line>
			<Type>Line</Type>
			<Style>FBret_line</Style>				
		</Line>


		<Combo4>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Addressee Name</Content>     
					<Style>Display_Act</Style>  					 						
				</Text>
			</List>
				<List>
					<xxxx>
						<AddresseeName>
							<Type>Text</Type>
							<Value></Value>
							<PlaceHolder></PlaceHolder>
							<Style>Actext1</Style>
							<Rqd>True</Rqd>
						</AddresseeName>
					</xxxx>
				</List>
			</ComboList>
		</Combo4>

		<Line>
			<Type>Line</Type>
			<Style>FBret_line</Style>				
		</Line>

		<Combo5>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Address</Content>     
					<Style>Display_Act</Style>  					 						
				</Text>
			</List>
				<List>
					<xxxx>
						<Address1>
							<Type>Text</Type>
							<Value></Value>
							<PlaceHolder></PlaceHolder>
							<Style>Actext1</Style>
							<Rqd>True</Rqd>
						</Address1>
					</xxxx>
				</List>	


			</ComboList>
		</Combo5>


		<Line>
			<Type>Line</Type>
			<Style>FBret_line</Style>				
		</Line>


	<Combo6>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Area</Content>     
					<Style>Display_Act</Style>  					 						
				</Text>
			</List>
				<List>
					<xxxx>
						<Address2>
							<Type>Text</Type>
							<Value></Value>
							<PlaceHolder></PlaceHolder>
							<Style>Actext1</Style>
						</Address2>
					</xxxx>
				</List>	



			</ComboList>
		</Combo6>

	<Line>
			<Type>Line</Type>
			<Style>FBret_line</Style>				
		</Line>

	<Combo7>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Address3>
					<Type>Display</Type>
					<Content>City</Content>     
					<Style>Display_Act</Style>  					 						
				</Address3>
			</List>
				<List>
					<xxxx>
						<Address3>
							<Type>Text</Type>
							<Value></Value>
							<PlaceHolder></PlaceHolder>
							<Style>Actext1</Style>
						</Address3>
					</xxxx>
				</List>	



			</ComboList>
		</Combo7>

		<Line>
			<Type>Line</Type>
			<Style>FBret_line</Style>				
		</Line>

		<Combo8>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Pincode</Content>     
					<Style>Display_Act</Style>  					 						
				</Text>
			</List>
				<List>
					<xxxx>
						<Address4>
							<Type>Number</Type>
							<Value></Value>
							<PlaceHolder></PlaceHolder>
							<Rqd>True</Rqd>
							<Style>Actext1</Style>
						</Address4>
					</xxxx>
				</List>	



			</ComboList>
		</Combo8>


	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	<DivDataType>
		<Type>DIVStart</Type>
		<Style>myfbSearchTransactiondiv</Style> 
		<Value>DivDataType</Value>
	</DivDataType> 

	<xxxx>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>Transaction Remarks</Content>
						<Style>FBret_disp3</Style> 
					</Text>
				</List>
		</xxxx>
		<xxxx>
				<List>
					<TransactionPasswordField>
							<Type>Text</Type>
							<Value></Value>
							<PlaceHolder></PlaceHolder>
				<Style>Akh_FBText2_Last</Style>						
					</TransactionPasswordField>
				</List>
		</xxxx>

	<LineBreak>
			<Type>LineBreak</Type>
		</LineBreak>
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
						<Value>Submit</Value>
						<Style>FB_myFBSubmit</Style>
					</SubmitOfflineRq>

				</List>
			</ComboList>
		</ButtonCombo>
		
	<HiddenHead>
		<Type>HiddenDisplay</Type>
		<Content>New Chequebook request</Content>
	</HiddenHead>
	
	<REQUESTID>
		<Type>HiddenDisplay</Type>
		<Content>CHK</Content>
	</REQUESTID>
		
		
   <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   <mba:mbparam/> 
	<!-- </OfflineTag>	-->
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>Y</BackRqd>
			</Data>
	</Back>
	</Android_NewChequeRequestPage>