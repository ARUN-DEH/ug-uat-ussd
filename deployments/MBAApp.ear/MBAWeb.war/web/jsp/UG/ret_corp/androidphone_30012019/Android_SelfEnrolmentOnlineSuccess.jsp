<%@ include file="CommonInclude.jsp" %>
<Android_SelfEnrolmentOnlineSuccess>
<!-- MBK_008 Android Self Enrollment start -->
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>User Registrations</Name>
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
			
			<Himg3>faq_btn_105.png</Himg3>
			<Hlink3>NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=Android_LoginRq&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Hlink3>

			<Endflg>EndHere</Endflg>
			<Flg>N</Flg>

		</Data>
	</HeaderCustom>
		
	 <DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	 <Line1>
		<Type>LineBreak</Type>
	</Line1>
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	
	 <Text>
        <Type>Display</Type>
        <Content>Online Registration is Complete.Your user id is <mba:out name="USER_ID" object="cache"/></Content>
        <Style>centerParaDis</Style>
     </Text> 
	 
	 
	 <Line1>
		<Type>LineBreak</Type>
	</Line1>
	<Line1>
		<Type>LineBreak</Type>
	</Line1>	 
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ok_button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Go to LoginPage</Value>
					<Style>FBWrapButton</Style>
		           	<c:set var="buildtype"  value="${requestScope['UI_CACHE_MANAGER'].cache['BUILD_TYPE']}" />
                    <mba:choose>
                    <mba:when test="${buildtype eq 'Pwd'}">
                    <OnClick>Android_LoginRq_UserPwd.xml</OnClick>
                    </mba:when>
                    <mba:otherwise>
                    <OnClick>Android_LoginRq.xml</OnClick>	 
                    </mba:otherwise>
                    </mba:choose>	
				</ok_button>
			</List>
		</ComboList>
	</ButtonCombo>
	
	
	 <Line1>
		<Type>LineBreak</Type>
	</Line1>
	<Line1>
		<Type>LineBreak</Type>
	</Line1>
    <DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	  </DivDataType>
	<Back>
		               <Type>Custom</Type>
						<DataTypeName>CustomBack</DataTypeName>
		              <Data>
		                        <BackRqd>N</BackRqd>
		              </Data>        
    </Back>
    <!-- MBK_008 Android Self Enrollment end -->
</Android_SelfEnrolmentOnlineSuccess>