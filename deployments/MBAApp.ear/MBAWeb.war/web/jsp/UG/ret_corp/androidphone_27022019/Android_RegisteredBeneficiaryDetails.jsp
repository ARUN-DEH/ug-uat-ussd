<%@ include file="CommonInclude.jsp" %>
<Android_RegisteredBeneficiaryDetails>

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
			<mba:favorite/>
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
								<Arrow>
									<Type>Display</Type>
									<Content><mba:out value="${benfDetail.benfNickName}" /></Content>
									<Style>Display_Act2</Style>
								</Arrow>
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

				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>
				
				<%-- Added By Swagath for CR34 [Ticket ID: 656195] [Routing Number Text Box] Starts --%>	<!--1024 recon -->
				<Combo1>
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
								<Arrow>
									<Type>Display</Type>
									<Content><mba:out name="BANK_IDEN" object="cache"/></Content>
									<Style>Display_Act2</Style>
								</Arrow>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
				
<%-- Added By Swagath for CR34 [Ticket ID: 656195] [Routing Number Text Box] Ends--%>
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
								<Arrow>
									<Type>Display</Type>
									<Content><mba:out name="ACCESS_TYPE" object="cache"/></Content>
									<Style>Display_Act2</Style>
								</Arrow>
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
				<LineBreak>
					<Type>LineBreak</Type>
				</LineBreak>

					<ButtonCombo>
									<Type>Combo</Type>
									<Style>FBRetailComboStyle</Style>
									<ComboList>
										
										<List>
											<EditBenfRq>
												<Type>Button</Type>
												<DisplayType>Submit</DisplayType>
												<Value>Modify</Value>
												<Style>FB_myFBSubmit</Style>												
											</EditBenfRq>
										</List>
										
										<List>
											<DelBenfRq>
												<Type>Button</Type>
												<DisplayType>Submit</DisplayType>
												<Value>Delete</Value>
												<Style>FB_myFBSubmit</Style>												
											</DelBenfRq>
											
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
</Android_RegisteredBeneficiaryDetails>