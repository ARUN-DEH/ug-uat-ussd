<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_Compose>

	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Compose</Name>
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

	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>To</Content>
						<Style>FBret_disp11_Bold</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<TO_ID>
					<Type>Options</Type>
					<TSize>100</TSize>
					<Style>FBDropdown_inbox</Style>
					<Options>
						
						<mba:forEach items="${cm.cache['TO_LIST']}" var="cocd" varStatus="position">
							<Option>
								<Content><mba:out value="${cocd.description}"/></Content>
                                 <Value><mba:out value="${cocd.code}"/></Value>
                                 <Selected><mba:if test="${position.index==0}">1</mba:if></Selected>
                            </Option>
						</mba:forEach>
					</Options>
				</TO_ID>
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
						<Content>Date</Content>
						<Style>FBret_disp11_Bold</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<MAIL_DATE>
						<Type>Display</Type>
						<Content><mba:out name="DATE_DISPLAY" object="cache"/></Content>
						<Style>FBret_disp22_margin</Style>
					</MAIL_DATE>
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
						<Content>Subject</Content>
						<Style>FBret_disp11_Bold</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<SUBJECT>
						<Type>Text</Type>
						<Value></Value>
						<Style>FbText4</Style>
					</SUBJECT>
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
						<Content>Message</Content>
						<Style>FBret_disp11_Bold</Style>
					</Display>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>

	<MAIL_BODY>
		<Type>TextArea</Type>
		<PlaceHolder></PlaceHolder>
		<Value></Value>
		<Rqd>True</Rqd>
		<Style>FBmailText</Style>
	</MAIL_BODY>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<CANCEL_COMPOSE>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>
						<mba:choose>
							<mba:when test="${cm.cache['FOLDER_ID'] eq '' or cm.cache['FOLDER_ID'] eq null}"> 
									Mails_Menu
							</mba:when>
							<mba:otherwise>Mails_Inbox</mba:otherwise>
						</mba:choose>
					</OnClick>
				</CANCEL_COMPOSE>
			</List>
			<List>
				<SEND_MAIL>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Send</Value>
					<Style>FB_myFBSubmit</Style>
				</SEND_MAIL>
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

</Mails_Compose>
