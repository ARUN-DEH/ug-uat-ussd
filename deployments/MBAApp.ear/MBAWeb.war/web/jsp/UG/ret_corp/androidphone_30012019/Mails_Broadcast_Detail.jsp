<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Mails_Broadcast_Detail>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Broadcast Message</Name>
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
			<Flg>N</Flg>
		</Data>
	</HeaderCustom>

	<mba:set var="mail" value="${cm.cache['MAIL_DETAIL']}"/>
	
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
					<Content>${mail.fromID}</Content>
					<Style>FBret_disp22_margin</Style>
				</FROM_ID>
			</List>
		</ComboList>
	</Combo3>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<Combo3>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign_New</Style>
		<ComboList>
			<List>
				<MAIL_SUBJECT>
					<Type>Display</Type>
					<Content>Subject</Content>
					<Style>FBret_disp11_Bold</Style>
				</MAIL_SUBJECT>
			</List>
			<List>
				<Text>
					<Type>Display</Type>
					<Content>${mail.subject}</Content>
					<Style>FBret_disp22_margin</Style>
				</Text>
			</List>
		</ComboList>
	</Combo3>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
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
					<Content>${mail.dateTime}</Content>
					<Style>FBret_disp22_margin</Style>
				</MAIL_DATE>
			</List>
		</ComboList>
	</Combo3>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<BackToBroadcast>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Go to Broadcast Message</Value>
					<Style>FB_myFBSubmit</Style>
				</BackToBroadcast>
				
			</List>
		</ComboList>
	</ButtonCombo>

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

</Mails_Broadcast_Detail>
