<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_Trash>


	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Trash</Name>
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
			
			<Himg1>Mail_Home.png</Himg1>
			<Hlink1>Mails_Menu</Hlink1>

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>
		</Data>
	</HeaderCustom>

	<!--<CheckBox1>
		<Type>CheckBox</Type>
		<Title></Title>
		<Style>ar_FBRememberCheckBox_New2</Style>
		<Options>
			<Option>
				<Content>Select All</Content>
				<Value>0</Value>
				<Checked>0</Checked>
			</Option>
		</Options>
	</CheckBox1>

	-->
	<mba:choose>
		<mba:when test="${cm.cache['NO_MAILS'] eq 'Y'}">
			<DivDataType>
				<Type>DIVStart</Type>
				<Style>FBConfirmationDiv</Style>
				<Value>DivDataType</Value>
			</DivDataType>
			
				<LineBreak1>
					<Type>LineBreak</Type>
				</LineBreak1>
			
				<List>
					<MessageDisplay>
						<Type>CenterDisplay</Type>
						<Content><mba:out name="NO_MAILS_MSG" object="cache"/></Content>
						<Style>FBretDisp1_new</Style>
					</MessageDisplay>
				</List>
				
				<LineBreak1>
					<Type>LineBreak</Type>
				</LineBreak1>

			<DivDataType>
				<Type>DIVEnd</Type>
				<Value>DivDataType</Value>
			</DivDataType>
		</mba:when>
		<mba:otherwise>
			<DivDataType1>
				<Type>DIVStart</Type>
				<Style>fbCheques</Style>
				<Value>DivDataType1</Value>
			</DivDataType1>
		
		
			<mba:forEach items="${cm.cache['TRASH_LIST']}" var="mail">
			<mba:set var="unread" value="U"></mba:set>
			  <Rec1>
					<Column1>
						<Combo>
							<Type>Combo</Type>
							<Style>FBMail_RowStyle</Style>
							<Comlolist>
								<List>
									<MBOX_ID>
										<Type>CheckBox</Type>
										<Title></Title>
										<Style>ar_FBRememberCheckBox_New</Style>
										<Options>
											<Option>
												<Content></Content>
												<Value>${mail.mboxID}</Value>
												<Checked>0</Checked>
											</Option>
										</Options>
									</MBOX_ID>
								</List>
								<List>
									<Combo1>
										<Type>Combo</Type>
										<Style>ListItem_style4_left_105</Style>
										<ComboList>
											<List>
												<FROM_ID>
													<Type>Display</Type>
													<Content><mba:out value="${mail.fromID}"/></Content>
													<mba:choose>
														<mba:when test="${mail.mailStatus eq unread}">
															<Style>locateUs_leftBold</Style>
														</mba:when>
													    <mba:otherwise>
															<Style>FBMail_TextLeft</Style>
														</mba:otherwise>
													</mba:choose>
												</FROM_ID>
											</List>
											<List>
												<MAIL_SUBJECT>
													<Type>HyperlinkDisplay</Type>
													<Content><mba:out value="${mail.mailSubject}"/></Content>
													<mba:choose>
														<mba:when test="${mail.mailStatus eq unread}">
															<Style>locateUs_leftBold</Style>
														</mba:when>
													    <mba:otherwise>
															<Style>FBMail_TextLeft</Style>
														</mba:otherwise>
													</mba:choose>
													<URL>Mails_Trash_Detail&amp;MBOX_ID=<mba:out value="${mail.mboxID}"/></URL>
												</MAIL_SUBJECT>
											</List>
			
										</ComboList>
									</Combo1>
								</List>
								<List>
									<Combo1>
										<Type>Combo</Type>
										<Style>ListItem_style4_right_105</Style>
										<ComboList>
											<List>
												<MAIL_DATE>
													<Type>Display</Type>
													<Content><mba:out value="${mail.mailDate}"/></Content>
													<mba:choose>
														<mba:when test="${mail.mailStatus eq unread }">
															<Style>FBMail_TextRightBold</Style>
														</mba:when>
													    <mba:otherwise>
															<Style>FBMail_TextRight</Style>
														</mba:otherwise>
													</mba:choose>
													
												</MAIL_DATE>
											</List>
											
											<List> 
												<Combo1> 
													<Type>Combo</Type> 
													<Style>locateUs_arrow</Style>
													<ComboList> 
														<List> 
															<Image1> 
																<Type>Image</Type>
																<ImgSrc>naarrowdown.png</ImgSrc> 
																<AltText>Image</AltText>
																<DisplayStyle>IMG</DisplayStyle>
																<Style>ListItem_style4_right_105img</Style> 
															</Image1> 
														</List>
													</ComboList> 
												</Combo1> 
											</List>
			
			
										</ComboList>
									</Combo1>
								</List>
			
							</Comlolist>
						</Combo>
					</Column1>
				</Rec1>
			</mba:forEach>
		
			<DivDataType>
				<Type>DIVEnd</Type>
				<Value>DivDataType</Value>
			</DivDataType>
			<lb>
				<Type>LineBreak</Type>
			</lb>
		
			<lb>
				<Type>LineBreak</Type>
			</lb>
		
			<ButtonCombo>
				<Type>Combo</Type>
				<Style>FBRetailComboStyle</Style>
				<ComboList>
					<List>
						<MAIL_DELETE>
							<Type>Button</Type>
							<DisplayType>Submit</DisplayType>
							<Value>Delete</Value>
							<Style>FBOKbuttonAcc</Style>
						</MAIL_DELETE>
					</List>
		
				</ComboList>
			</ButtonCombo>
	
		</mba:otherwise>
	</mba:choose>

	<lb>
		<Type>LineBreak</Type>
	</lb>

	<lb>
		<Type>LineBreak</Type>
	</lb>
		
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
	<Back>
		<Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
		<Data>
			<BackRqd>Y</BackRqd>
		</Data>
	</Back>

</Mails_Trash>
