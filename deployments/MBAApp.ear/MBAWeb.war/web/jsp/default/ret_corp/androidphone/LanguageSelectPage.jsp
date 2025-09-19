<%@ include file="CommonInclude.jsp"%>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<LanguageSelectPage>
	<Header>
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
                                    <Style>FBmainheader_Act</Style> <!-- change the style -->
                              </Image1>
                        </List>
                  </Combolist>
            </Combo>
      </Header>
	<HeaderCustom>
	<Type>Custom</Type>
	<DataTypeName>PageHead</DataTypeName>
	<Data>
                <Style1>FBHeadingLeft</Style1>             
                <Name>Language Select</Name>
                <HeadIndicator>Language Select</HeadIndicator>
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
            
                 <Himg3>faq_btn_105.png</Himg3>
               	 <Hlink1>NoPageLink</Hlink1>
                  <Endflg>EndHere</Endflg>
                  <Flg>N</Flg>
		
		        </Data>
		   </HeaderCustom>
		
	<Line>
		<Type>LineBreak</Type>
	</Line>
	<mba:set var="bankDetails" value="${cm.cache['BANKID_LANGUAGES']}"/>
	<mba:set var="bankID" value="${cm.cache['BANK_IDX']}"/>
	<Combo2>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
				<List> 
	                <xxxx> 
	                        <Bankid_Display> 
	                                <Type>Display</Type> 
	                                <Content>Bank</Content> 
	                                <Style>FBret_disp11_Bold</Style> 
	                        </Bankid_Display> 
	                </xxxx> 
		        </List> 
				<List>				
					<BANK_ID>
						<Type>Options</Type>							
						<Style>FBDropdown_inbox</Style> 
				
						<Options>
						    <Option>
								<Content>Select</Content>
								<Value></Value> 						
							</Option>
							<mba:forEach items="${bankDetails}" var="bankDetails" varStatus="rowCounter">
							 <Option>
								<Content><mba:out value="${bankDetails.value.bankName}"/></Content>
								<Value><mba:out value="${bankDetails.key}"/></Value> 
								<Selected><mba:if test="${bankID eq rowCounter.index+1}">1</mba:if></Selected>						
							</Option>
							</mba:forEach>
					    </Options>
					</BANK_ID>			
				</List>
		</ComboList>	
	</Combo2>	
	
	
	<mba:set var="bankDetails1" value="${cm.cache['BANKID_LANGUAGES']}"/>
	
	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<Combo2>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
		
		<List> 
              <xxxx> 
                      <LanguageId_Display> 
                              <Type>Display</Type> 
                              <Content>Language</Content> 
                              <Style>FBret_disp11_Bold</Style> 
                      </LanguageId_Display> 
              </xxxx> 
      </List>
	
		<List>				
			<LANGUAGE_ID>
				<Type>Options</Type>							
				<Style>FBDropdown_inbox</Style> 
		
				<Options>
				<Option>
						<Content>Select</Content>	
						<Value></Value> 
																
					</Option> 
					
					<mba:forEach items="${bankDetails1}" var="bankDetails1" varStatus="rowCounter">
					 
					  <mba:if test="${bankID eq rowCounter.index+1}"> 
					     
					      <mba:forEach items="${bankDetails1.value.langArray}" var="langDetails" varStatus="position">
							 <Option>
								<Content><mba:out value="${langDetails.languageName}"/>(<mba:out value="${langDetails.languageCode}"/>)</Content>
								<Value><mba:out value="${langDetails.languageCode}"/></Value> 						
							</Option>
							</mba:forEach>
							</mba:if>
							
					</mba:forEach>
					
					
				</Options>
			</LANGUAGE_ID>			
		</List>
			
		
  		</ComboList>	
	</Combo2>
	
	
	<lb>
		<Type>LineBreak</Type>
	</lb>

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<LanguageSelect>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>OK</Value>
					<Style>FBOKbuttonAcc</Style>
					<OnClick>Android_LoginSelect.xml</OnClick>
				</LanguageSelect>
			</List>

		</ComboList>
	</ButtonCombo><!--
	 
	<USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>
	<AUTHENTICATION_REQUEST>
		<Type>HiddenDisplay</Type>
		<Content>True</Content>
	</AUTHENTICATION_REQUEST>	
	<__AUTHENTICATE__>
		<Type>HiddenDisplay</Type>
		<Content>Go</Content>
	</__AUTHENTICATE__>	
	<CancelPage>
		<Type>HiddenDisplay</Type>
		<Content>HomePage.xml</Content>
	</CancelPage>
	
	<serviceType>
	<Type>HiddenDisplay</Type>
	<Content>Dynamic</Content>
	</serviceType>
	 
	<Channel>
	<Type>HiddenDisplay</Type>
	<Content>Android</Content>
	</Channel>
	 
	 
	 	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
-->
	<Back>
           <Type>Custom</Type>
			<DataTypeName>CustomBack</DataTypeName>
          	<Data>
                 <BackRqd>Y</BackRqd>
            </Data>        
    </Back>	
</LanguageSelectPage>