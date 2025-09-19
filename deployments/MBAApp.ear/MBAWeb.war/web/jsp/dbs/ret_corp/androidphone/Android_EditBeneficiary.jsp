<%@ include file="CommonInclude.jsp" %>
<Android_EditBeneficiary>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Edit Beneficiary</Name>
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

			<!-- <Himg1>More_icon.png</Himg1> <Hlink1>NoPageLink</Hlink1> -->
			<mba:Help/>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>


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
				--><!-- <Image1> <Type>Image</Type> <ImgSrc>step1_normal.png</ImgSrc> <AltText>Image</AltText> 
					<DisplayStyle>IMG</DisplayStyle> <Style>ar_StepsStyles</Style> change the 
					style </Image1> -->

				<!-- <Display> <Type>Display</Type> <Content>Beneficiary Details:</Content> 
					<Style>FBJAmount</Style> </Display> -->
				<DivDataType>
					<Type>DIVStart</Type>
					<Style>fbSearchTransactiondiv2</Style>
					<Value>DivDataType</Value>
				</DivDataType>

				<mba:set var="benfDetail" value="${ValueObject3}"/>	
				
				<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Beneficiary name</Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content><mba:out value="${benfDetail.benfName}" /></Content>								
									<Style>Display_Act2</Style>
								</Display>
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
									<Value><mba:out value="${benfDetail.benfNickName}" /></Value>									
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
									<Content>Bank Name</Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Arrow>
									<Type>Display</Type>
									<Content><mba:out value="${benfDetail.bnfBankName}" /></Content>
									<Style>Display_Act2</Style>
								</Arrow>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>

<%-- Added By Swagath for CR34 [Ticket ID: 656195] [Routing Number Text Box] Starts --%> <!-- 1024 recon start -->
					<Combo2>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Routing Number : </Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Arrow>
									<Type>Display</Type>
									<Content><mba:out name="BANK_IDEN" object="cache"/></Content>
									<Style>Display_Act2</Style>
								</Arrow>
							</xxxx>
						</List>
					</ComboList>
				</Combo2>
			
<%-- Added By Swagath for CR34 [Ticket ID: 656195] [Routing Number Text Box] Ends--%>	<!-- 1024 recon end -->
			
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
								<Arrow>
									<Type>Display</Type>
									<Content><mba:out value="${benfDetail.benfAccountNo}" entity="ACCOUNTID"/></Content>
									<Style>Display_Act2</Style>
								</Arrow>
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
								    <mba:set var="accesstype" value="${benfDetail.benfAccessType}"></mba:set>
									<mba:forEach items="${ACCESSTYPE}" var="cocd">
										<Option>
											<Content><mba:out value="${cocd.description}" /></Content>
											<Value><mba:out value="${cocd.code}" /></Value>
											<mba:choose>
												<mba:when test="${cocd.code eq accesstype}">
													<Selected>1</Selected>
												</mba:when>
											</mba:choose>
										</Option>
									</mba:forEach>
								</Options>
								</BNF_ACCESS_TYPE>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
				
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				
				</mba:if>
				
				<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
				
				
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

			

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
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel1 eq 'SMS'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel1 eq 'Email'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel1 eq 'Fax'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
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
									<Value><mba:out value="${benfDetail.ntfAddress1}" /></Value>							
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
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel2 eq 'SMS'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel2 eq 'Email'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel2 eq 'Fax'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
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
									<Value><mba:out value="${benfDetail.ntfAddress2}" /></Value>						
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
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel3 eq 'SMS'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel3 eq 'Email'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel3 eq 'Fax'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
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
									<Value><mba:out value="${benfDetail.ntfAddress3}" /></Value>							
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
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel4 eq 'SMS'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel4 eq 'Email'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel4 eq 'Fax'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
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
									<Value><mba:out value="${benfDetail.ntfAddress4}" /></Value>						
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
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel5 eq 'SMS'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel5 eq 'Email'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel5 eq 'Fax'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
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
									<Value><mba:out value="${benfDetail.ntfAddress5}" /></Value>							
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
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel6 eq 'SMS'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Email</Content>
									<Value>Email</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel6 eq 'Email'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
									</Option>
									<Option>
									<Content>Fax</Content>
									<Value>Fax</Value>
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel6 eq 'Fax'}">
									<Selected>1</Selected>
									</mba:when>
									</mba:choose>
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
									<Value><mba:out value="${benfDetail.ntfAddress6}" /></Value>								
									<Style>Actext3_Next</Style>
								</NOTIFICATION_ADDRESS6>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
				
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
												<!--<OnClick>Android_PreviewEditBeneficiary</OnClick>											
											--></ContinueRq>
										</List>
									</ComboList>
								</ButtonCombo>

				<!--<DivDataType>
					<Type>DIVEnd</Type>
					<Value>DivDataType</Value>
				</DivDataType>
								
		--><SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>						
		<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
                      
              </Data>        
    </Back>						
</Android_EditBeneficiary>