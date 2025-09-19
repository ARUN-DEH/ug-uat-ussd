<%@ include file="CommonInclude.jsp" %>
<Android_FrgtPwdOtpMsg>
<tTabTemplates>removetTab</tTabTemplates>



<!--<Header>
        <Combo>
              <Type>Combo</Type>
              <Style>FBLoginLogo_Act</Style>
              <Combolist>
                 <List>
                     <Image1>
                           <Type>Image</Type>
                           <ImgSrc>fbfinacleogo.png</ImgSrc>
                           <AltText>Image</AltText>
                           <DisplayStyle>IMG</DisplayStyle>
                           <Style>FBmainheader_Act</Style>   change the style 
                     </Image1>
                 </List>
              </Combolist>
        </Combo>
      </Header>

      --><HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Forgot Password</Name>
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

			<!-- <Himg1>More_icon.png</Himg1> <Hlink1>NoPageLink</Hlink1> -->

<mba:Help/>	
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>

	<lb>
		<Type>LineBreak</Type>
	</lb>
	

	<DivDataType>
		<Type>DIVStart</Type>		
		<Style>myfbSearchTransactiondiv_v4</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	
		
	<Combo1>
		<Type>Combo</Type>
		<Style>Act_MessageDisplay</Style>
		<ComboList>
			<List>
				<Image1>
					<Type>Image</Type>
					<ImgSrc>tickmark.png</ImgSrc>
					<AltText>No description of the image</AltText>
					<DisplayStyle>IMG</DisplayStyle>
					<Style>FBretimgstyleft</Style>
					
				</Image1>
			</List>
			<List>
				<Display>
					<Type>Display</Type>
					<Content>Have you received the OTP?</Content>
					<Style>FBretDisp1</Style>
				</Display>
			</List>
		</ComboList>
	</Combo1>
	
	
		
	<DivDataType>
			<Type>DIVEnd</Type>
			<Value>DivDataType</Value>
	</DivDataType>
	
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			
	<List>
		<NoRq>
			<Type>Button</Type>
			<DisplayType>Submit</DisplayType>
			<Value>No</Value>
			<Style>FBWrapButton</Style>
		</NoRq>
	</List>
					
	<List>
		<Space>
			<Type>Space</Type>
			<Value>&amp;#160&amp;#160&amp;#160&amp;#160&amp;#160&amp;#160
			</Value>
		</Space>
	</List>

	<List>
		<YesRq>
			<Type>Button</Type>
			<DisplayType>Submit</DisplayType>
			<Value>Yes</Value>
			<Style>FBWrapButton</Style>
		</YesRq>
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

</Android_FrgtPwdOtpMsg>	