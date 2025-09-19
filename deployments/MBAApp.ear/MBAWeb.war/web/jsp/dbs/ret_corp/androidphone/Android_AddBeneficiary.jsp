<%@ include file="CommonInclude.jsp" %>
<Android_AddBeneficiary>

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
			<mba:favorite/>
			<mba:Help/>
			
			<!--<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>-->

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>


	<SegmentTag>
		<Type>SegmentControl</Type>
		<Style>FBretsegment</Style>
		<PageLevel>0</PageLevel>
		<Segments>

			<Segment>
				<Title>Home Bank</Title>
				<Selected>1</Selected>


				<!--<Combo2>
					<Type>Combo</Type>
					<Style>FBretHorizontalAlign</Style>
					<ComboList>
						<List>
							<Image1>
								<Type>Image</Type>
								<ImgSrc>dummy_pic@2x.png</ImgSrc>
								<AltText>Image</AltText>
								<DisplayStyle>IMG</DisplayStyle>
								<Style>ListItemImageStyle</Style>
							</Image1>
						</List>
					</ComboList>
				</Combo2>
				--><!--
					<Image1> <Type>Image</Type> <ImgSrc>step1_normal.png</ImgSrc>
					<AltText>Image</AltText> <DisplayStyle>IMG</DisplayStyle>
					<Style>ar_StepsStyles</Style> change the style </Image1>
				-->

				
				<Display>
					<Type>Display</Type>
					<Content>Beneficiary Details</Content> 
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
									<Content>Beneficiary Name</Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<BNF_NAME>
									<Type>Text</Type>
									<PlaceHolder></PlaceHolder>
									<Style>Actext2_Next</Style>
									<Rqd>True</Rqd>
								</BNF_NAME>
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
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Nick Name</Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<BNF_NICK_NAME>
									<Type>Text</Type>
									<PlaceHolder></PlaceHolder>
									<Style>Actext2_Next</Style>
									<Rqd>True</Rqd>
								</BNF_NICK_NAME>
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
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Account No</Content>
									<Style>Display_Act2</Style>									
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<BNF_ACCT_NUMBER>
									<Type>Text</Type>
									<PlaceHolder></PlaceHolder>
									<Style>Actext2_Next</Style>
									<Rqd>True</Rqd>
								</BNF_ACCT_NUMBER>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

		<mba:if test="${USERTYPE eq '2'}">
				<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Access Type</Content>
									<Style>Display_Act2</Style>									
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<BNF_ACCESS_TYPE>
								<Type>Options</Type>								
								<Style>FBOptionDisplay3</Style>
								<Options>
									<mba:forEach items="${ACCESSTYPE}" var="cocd">
										<Option>
											<Content><mba:out value="${cocd.description}" /></Content>
											<Value><mba:out value="${cocd.code}" /></Value>
										</Option>
									</mba:forEach>
								</Options>
								</BNF_ACCESS_TYPE>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
				</mba:if>

				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
				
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
							<ContinueHmeRq>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Continue</Value>
								<Style>FB_myFBSubmit</Style>								
							</ContinueHmeRq>
						</List>
					</ComboList>
				</ButtonCombo>

				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>

			 </Segment>

			<Segment>
				<Title>Other Banks</Title>
				<Selected>0</Selected>
				
				<Display>
					<Type>Display</Type>
					<Content>Beneficiary Details</Content> 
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
									<Content>Beneficiary Name</Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<BNF_NAME>
									<Type>Text</Type>
									<PlaceHolder></PlaceHolder>
									<Style>Actext2_Next</Style>
									<Rqd>True</Rqd>
								</BNF_NAME>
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
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Nick Name</Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<BNF_NICK_NAME>
									<Type>Text</Type>
									<PlaceHolder></PlaceHolder>
									<Style>Actext2_Next</Style>
									<Rqd>True</Rqd>
								</BNF_NICK_NAME>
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
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Account No</Content>
									<Style>Display_Act2</Style>									
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<BNF_ACCT_NUMBER>
									<Type>Text</Type>
									<PlaceHolder></PlaceHolder>
									<Style>Actext2_Next</Style>
									<Rqd>True</Rqd>
								</BNF_ACCT_NUMBER>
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
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Account Type</Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<BNF_ACCOUNT_TYPE>
								<Type>Options</Type>								
								<Style>FBOptionDisplay3</Style>
								<Options>
									
									<mba:forEach items="${ValueObject5}" var="cocd">
										<Option>
											<Content><mba:out value="${cocd.description}" /></Content>
											<Value><mba:out value="${cocd.code}" /></Value>
										</Option>
									</mba:forEach>
								</Options>
							</BNF_ACCOUNT_TYPE>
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
									<Content>Currency</Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<BNF_ACCT_CRN>
								<Type>Options</Type>								
								<Style>FBOptionDisplay3</Style>
								<Options>
									
									<mba:forEach items="${ValueObject6}" var="cocd">
										<Option>
											<Content>
												<mba:out value="${cocd.description}" />
											</Content>
											<Value><mba:out value="${cocd.code}" /></Value>
										</Option>
									</mba:forEach>
								</Options>
							</BNF_ACCT_CRN>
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
									<Content>Network</Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<BNF_NETWORK_TYPE>
								<Type>Options</Type>								
								<Style>FBOptionDisplay3</Style>
								<Options>
									
									<mba:forEach items="${ValueObject7}" var="cocd">
									
									<mba:choose>
											<mba:when test="${cocd.code ne 'WIB'}">
											
										<Option>										
											<Content>
												<mba:out value="${cocd.description}" />
											</Content>
											<Value><mba:out value="${cocd.code}" /></Value>
										</Option>
									</mba:when>
									</mba:choose>	
									</mba:forEach>
								</Options>
							</BNF_NETWORK_TYPE>
						</List>
					</ComboList>
				</Combo1>

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				
				<mba:if test="${USERTYPE eq '2'}">
				<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Access Type</Content>
									<Style>Display_Act2</Style>									
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<BNF_ACCESS_TYPE>
								<Type>Options</Type>								
								<Style>FBOptionDisplay3</Style>
								<Options>
									<mba:forEach items="${ACCESSTYPE}" var="cocd">
										<Option>
											<Content><mba:out value="${cocd.description}" /></Content>
											<Value><mba:out value="${cocd.code}" /></Value>
										</Option>
									</mba:forEach>
								</Options>
								</BNF_ACCESS_TYPE>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
				</mba:if>
				

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				<ButtonCombo>
					<Type>Combo</Type>
					<Style>FBRetailComboStyle</Style>
					<ComboList>
						<List>
							<ButtonConfirm>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button</Style>
								<OnClick>Android_TransactionMenu</OnClick>
							</ButtonConfirm>

						</List>
						<List>
							<ContinueOthRq>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Continue</Value>
								<Style>FB_myFBSubmit</Style>							
							</ContinueOthRq>
						</List>

					</ComboList>
				</ButtonCombo>

				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
			</Segment> 
			<Segment>
				<Title>IMPS</Title>
				<Selected>0</Selected>
				
				<Display>
					<Type>Display</Type>
					<Content>Beneficiary Details</Content> 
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
									<Content>Nick Name</Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
				
							<NICK_NAME>
									<Type>Text</Type>
									<Placeholder></Placeholder>
									<Style>Actext2_Next</Style>
									<Rqd>True</Rqd>
									<Size>25</Size>
							</NICK_NAME>
							</xxxx>
						</List>
				   </ComboList>
				</Combo1>
				
				
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				

				
				
				<MMID_MOBILENO>
								<Display>
									<Type>Display</Type>
									<Content>Add using MMID &amp; Mobile No.</Content>
									<Style>FBret_disp11</Style>
								</Display>
				</MMID_MOBILENO>
				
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
									<Content>MMID</Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
				
							<MMID>
									<Type>Number</Type>
									<Placeholder></Placeholder>
									<Style>Actext2_Next</Style>
									<Rqd></Rqd>
									<Size>7</Size>
							</MMID>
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
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Mobile No.</Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
				
							<MOBILE_NO>
									<Type>Number</Type>
									<Placeholder></Placeholder>
									<Style>Actext2_Next</Style>
									<Rqd></Rqd>
									<Size>10</Size>
							</MOBILE_NO>
							</xxxx>
						</List>
				   </ComboList>
				</Combo1>
				
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				

				
				
				<ACCNO_IFSC>
								<Display>
									<Type>Display</Type>
									<Content>Add using Account No. &amp; IFSC</Content>
									<Style>FBret_disp11</Style>
								</Display>
				</ACCNO_IFSC>
				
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
									<Content>Account No.</Content>
									<Style>Display_Act2</Style>									
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<CREDIT_ACCOUNT>
									<Type>Text</Type>
									<Placeholder></Placeholder>
									<Style>Actext2_Next</Style>
									<Rqd></Rqd>
									<Size>15</Size>
								</CREDIT_ACCOUNT>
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
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>IFSC</Content>
									<Style>Display_Act2</Style>									
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<IFSC_CODE>
									<Type>Text</Type>
									<Placeholder></Placeholder>
									<Style>Actext2_Next</Style>
									<Rqd></Rqd>
								</IFSC_CODE>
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
				
				<ButtonCombo>
									<Type>Combo</Type>
									<Style>FBRetailComboStyle</Style>
									<ComboList>
										
										<List>
											<ButtonConfirm>
								<Type>Button</Type>
								<DisplayType>Button</DisplayType>
								<Value>Cancel</Value>
								<Style>FBcancel_button</Style>
								<OnClick>Android_TransactionMenu</OnClick>
							</ButtonConfirm>
										</List>
										
										
										<List>
						<BtnAddIMPSBenf>
								<Type>Button</Type>
								<DisplayType>Submit</DisplayType>
								<Value>Continue</Value>
								<Style>FB_myFBSubmit</Style>							
							</BtnAddIMPSBenf>
										</List>
									</ComboList>
								</ButtonCombo>
				
				
				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
				
				</Segment> 
		</Segments>
	</SegmentTag>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
              </Data>        
    </Back>
</Android_AddBeneficiary>