
<%@ include file="CommonInclude.jsp" %>
<favorite_modify>
<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Favorite </Name>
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

			<Himg3>faq_btn.png</Himg3>
			<Hlink3>NoPageLink</Hlink3>


			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	







                        <Step1>
                                                            <Type>Display</Type>
                                                            <Content><mba:out name="MESSAGE" object="cache" /> </Content>
                                                            <Style>BodyText</Style>
                        </Step1> 
                       

	<FavoriteOk>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Ok</BtnValue>
		<Value>Ok</Value>
	</FavoriteOk>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

<mba:mbparam/>

</favorite_modify>