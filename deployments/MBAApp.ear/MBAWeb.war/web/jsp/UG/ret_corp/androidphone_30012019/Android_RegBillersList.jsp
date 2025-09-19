<%@ include file="CommonInclude.jsp" %>
<Android_RegBillersList>


	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Manage Biller</Name>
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

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

<mba:choose>
	<mba:when test="${empty(ValueObject2)}">
	<Display>
			<Type>CenterDisplay</Type>
			<Content>No billers registered</Content>
		</Display>
	</mba:when>
				<mba:otherwise>
				<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv1</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<Combo2>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<BillerNickName>
					<Type>Text</Type>
					<Title></Title>
					<PlaceHolder>NickName</PlaceHolder>
					<Style>Actext3_Last</Style>
				</BillerNickName>
			</List>

			<List>
				<SearchBillers>
					<Type>Button</Type>
					<DisplayType>Image</DisplayType>
					<Target Action="Submit"></Target>
					<Value>Go</Value>
					<ImgSrc>search.png</ImgSrc>
					<DisplayStyle>IMG</DisplayStyle>
					<Style>NextButtonStyle</Style>		
				</SearchBillers>
			</List>
		</ComboList>
	</Combo2>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>


<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv1</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	
	


 <mba:forEach items="${ValueObject2}" var="regBillers" varStatus="position">
	<Rec1>
		<Column1>
			<Combo>
				<Type>Combo</Type>
				<Style>FBMail_RowStyle</Style>
				
				<List>
       
						<Combo1>
							<Type>Combo</Type>
							<Style>ListItem_style4_left_105_85</Style>
							<ComboList>
								
							
										<List>
											<Price>
												<Type>HyperlinkDisplay</Type>
												<Content><mba:out value="${regBillers.billerNickName}"/></Content>
												<Style>ListItemTextStyle1</Style>
												<URL>Android_RegBillerDetails&amp;ValueObject10=${position.index}</URL>
											</Price>
										</List>
										<List>
											<Price>
												<Type>Display</Type>
												<Content><mba:out value="${regBillers.billerName}"/></Content>
												<Style>ListItemTextStyle1_new</Style>
												<URL>Android_RegBillerDetails&amp;ValueObject10=${position.index}</URL>
											</Price>
										</List>		
						   </ComboList>
						</Combo1>
					</List>
					<List>
					<Combo1>
									<Type>Combo</Type>
									<Style>ListItem_style4_right_3B</Style>
									<ComboList>
										<List>
											<Image1>
												<Type>Image</Type>
												<ImgSrc>naarrowdown.png</ImgSrc>
												<AltText>Image</AltText>
												<DisplayStyle>IMG</DisplayStyle>
												<Style>ListItemTextStyleRight_3B</Style>
											</Image1>
										</List>
									</ComboList>
								</Combo1>
								
							</List>
					

				
			</Combo>
		</Column1>
	</Rec1>
			
	</mba:forEach>		
			
		

	
		</mba:otherwise>
				</mba:choose>
	
				
				
				
				<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	 <Line>
		<Type>LineBreak</Type>
	</Line>
	
	<AddBillers>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Add Biller</Value>
		<Style>Akh_footertext4</Style>
		<OnClick></OnClick>
	</AddBillers>

	<menuId>
		<Type>HiddenDisplay</Type>
		<Content>ADDBIL</Content>
	</menuId>


	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>
	
	
		<Back>
			<Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
			<Data>
				<BackRqd>Y</BackRqd>
			</Data>
	</Back>
</Android_RegBillersList>