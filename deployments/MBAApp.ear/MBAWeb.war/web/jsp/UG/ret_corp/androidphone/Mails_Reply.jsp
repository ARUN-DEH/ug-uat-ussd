<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_Reply>
	<HeaderCustom>

		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Inbox</Name>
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

			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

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
					<Content>To</Content>
					<Style>FBret_disp11_Bold</Style>
				</Text>
			</List>
			<List>
				<TO_ID>
					<Type>Display</Type>
					<Content>${mailDetail.toID_Display}</Content>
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
					<Content>${mailDetail.mailViewSubject}</Content>
					<Style>FBret_disp22_margin</Style>
				</MAIL_SUBJECT>
			</List>
		</ComboList>
	</Combo3>
	
	<!--<Combo3>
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
	
	--><LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<Text>
		<Type>Display</Type>
		<Content>Message</Content>
		<Style>FBret_disp11_Bold</Style>
	</Text>
	
	<MAIL_BODY>
		<Type>TextArea</Type>
		<PlaceHolder></PlaceHolder>
		<Value></Value>
		<Style>FBmailText</Style>
	</MAIL_BODY>
	
	
	
	<MAIL_BODY_HISTORY>
		<Type>TextArea</Type>
		<PlaceHolder>TextArea1</PlaceHolder>
		<Value> 
From : ${mailDetail.mail.fromID}&lt;br &gt;Subject : ${mailDetail.mail.mailSubject}&lt;br &gt;Date : ${mailDetail.mail.mailDate}&lt;br &gt;&lt;br &gt;${mailDetail.mailBody}
		</Value>
		
		<Style>FBmailText</Style>
	</MAIL_BODY_HISTORY>
	
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>

			<List>
				<CANCEL_REPLY>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>	
					<OnClick>Mails_Inbox</OnClick>				
				</CANCEL_REPLY>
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
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<FOLDER_IDS>
		<Type>HiddenDisplay</Type>
		<Content>${mailDetail.mail.folderIDS}</Content>
	</FOLDER_IDS>
	
	<TO_ID>
		<Type>HiddenDisplay</Type>
		<Content>${mailDetail.toID_View}</Content>
	</TO_ID>
	
	<SUBJECT>
		<Type>HiddenDisplay</Type>
		<Content>${mailDetail.mailViewSubject}</Content>
	</SUBJECT>
	
	
	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
	<Back>
        <Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
        <Data>
        	<BackRqd>Y</BackRqd>
        </Data>        
    </Back>	

</Mails_Reply>
