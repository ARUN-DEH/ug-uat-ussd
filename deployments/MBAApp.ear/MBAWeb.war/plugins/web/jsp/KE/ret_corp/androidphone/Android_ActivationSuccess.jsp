<%@ include file="CommonInclude.jsp" %>
<Android_ActivationSuccess>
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

      --><Combo>
            <Type>Combo</Type>
            <Style>FBHorizontalAlign</Style>
            <Comlolist>
                  <List>
                        <Display>
                              <Type>Display</Type>
                              <Content>Set MPIN</Content>
                              <Style>FBHeadingLeft</Style>
                        </Display>
                  </List>         
            </Comlolist>
      </Combo>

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
					<Content><mba:out name="CONFIRM_MPIN_MESSAGE" object="cache"/></Content>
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
				<ok_button>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Login</Value>
					<Style>FBWrapButton</Style>
					<mba:choose>
					<mba:when test="${USER_TYPE eq '1'}">
					<OnClick>Android_LoginTabRq.xml</OnClick>
					</mba:when>
					<mba:otherwise>
					<OnClick>Android_CorpLoginTabRq.xml</OnClick>
					</mba:otherwise>
					</mba:choose>
				</ok_button>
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
</Android_ActivationSuccess>
