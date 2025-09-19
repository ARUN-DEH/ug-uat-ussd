<%@include file="CommonInclude.jsp" %>
<Mails_Menu>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Mails</Name>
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
	
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Inbox</Value>
		<Style>footertext2</Style>
		<OnClick>Mails_Inbox&amp;menuId=MINBOX</OnClick>
	</Arrow>
	
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Compose</Value>
		<Style>footertext2</Style>
		 <OnClick>Mails_Compose&amp;menuId=MCOMP</OnClick>
	</Arrow>
	
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Sent</Value>
		<Style>footertext2</Style>
		<OnClick>Mails_Sent&amp;menuId=MSENT</OnClick>
	</Arrow>
	
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Trash</Value>
		<Style>footertext2</Style>
		<OnClick>Mails_Trash&amp;menuId=MTRASH</OnClick>
	</Arrow>
	
	<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>Broadcast Message</Value>
		<Style>footertext2</Style>
		<OnClick>Mails_Broadcast&amp;menuId=MBROM</OnClick>
	</Arrow>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
	<Back>
        <Type>Custom</Type>
		<DataTypeName>CustomBack</DataTypeName>
        <Data>
    	    <BackRqd>Y</BackRqd>
        </Data>        
    </Back>	
	
</Mails_Menu>