<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_Trash_Detail>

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
			
			<mba:Help/>

			<Himg3>Delete_Mail.png</Himg3>
			<Hlink3>Mails_Trash_DeleteMail</Hlink3>

			<Endflg>EndHere</Endflg>
			<Flg>N</Flg>

		</Data>
	</HeaderCustom>

	<mba:set var="mailDetail" value="${cm.cache['MAIL_DETAIL']}"/>
	
		<Combo3>
			<Type>Combo</Type>
			<Style>FBretHorizontalAlign_New</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>From</Content>
						<Style>FBret_disp11_Bold</Style>
					</Text>
				</List>
				<List>
					<FROM_ID>
						<Type>Display</Type>
						<Content>${mailDetail.fromIDDisplayView}</Content>
						<Style>FBret_disp22_margin</Style>
					</FROM_ID>
				</List>
			</ComboList>
		</Combo3>

		<Combo3>
			<Type>Combo</Type>
			<Style>FBretHorizontalAlign_New</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>To</Content>
						<Style>FBret_disp11_Bold</Style>
					</Text>
				</List>
				<List>
					<TO_ID>
						<Type>Display</Type>
						<Content>${mailDetail.toIDDisplayView}</Content>
						<Style>FBret_disp22_margin</Style>
					</TO_ID>
				</List>
			</ComboList>
		</Combo3>
	
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign_New</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Subject</Content>
					<Style>FBret_disp11_Bold</Style>
				</Text>
			</List>
			<List>
				<MAIL_SUBJECT>
					<Type>Display</Type>
					<Content>${mailDetail.mail.mailSubject}</Content>
					<Style>FBret_disp22_margin</Style>
				</MAIL_SUBJECT>
			</List>
		</ComboList>
	</Combo3>
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign_New</Style>
		<ComboList>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>Date</Content>
					<Style>FBret_disp11_Bold</Style>
				</Text>
			</List>
			<List>
				<MAIL_DATE>
					<Type>Display</Type>
					<Content>${mailDetail.mail.mailDate}</Content>
					<Style>FBret_disp22_margin</Style>
				</MAIL_DATE>
			</List>
		</ComboList>
	</Combo3>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<Text>
		<Type>Display</Type>
		<Content>Message</Content>
		<Style>FBret_disp11_Bold</Style>
	</Text>

	
	<DivDataType>
		<Type>DIVStart</Type>
		<Style>ReadMailBackGround</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<MAIL_BODY>
		<Type>Display</Type>
		<Content>${mailDetail.mailBody}</Content>
		<Style>page1</Style>
	</MAIL_BODY>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<BackToTrash>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Go to Trash</Value>
					<Style>FBOKbuttonAcc</Style>
				</BackToTrash>
			</List>
		
		</ComboList>
	</ButtonCombo>
		
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<MBOX_ID>
		<Type>HiddenDisplay</Type>
		<Content>${mailDetail.mail.mboxID}</Content>
	</MBOX_ID>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>N</BackRqd>
                        <ToastMessage>Back disabled</ToastMessage>
              </Data>        
    </Back>

</Mails_Trash_Detail>
