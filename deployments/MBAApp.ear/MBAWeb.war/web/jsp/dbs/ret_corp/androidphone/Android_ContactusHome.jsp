<%@ include file="CommonInclude.jsp"%>
<mba:set value="${IS_LOGIN}" var="loginstatus" scope="session"></mba:set> 
<Android_ContactUS>
<mba:displayErrorMessage/>
				<HeaderCustom>
                                <Type>Custom</Type>
                                <DataTypeName>PageHead</DataTypeName>
                                <Data>
                                                <Style1>FBHeadingLeft</Style1>             
                                                <Name>Contact Us</Name>
                                                <HeadIndicator>Contact us</HeadIndicator>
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
                                                <mba:choose>
                                         		<mba:when test="${loginstatus eq '' or loginstatus eq null}">
                                                <Hlink3>NonLoggedInnContextHelp_Android_Iphone&amp;helpPage=Android_ContactUSHome&amp;__AUTHENTICATE__=__AUTHENTICATE__&amp;USER_TYPE=1&amp;AUTHENTICATION_REQUEST=True</Hlink3>
 												 </mba:when>
 												<mba:when test="${loginstatus eq 'Y'}">
 												<mba:Help/>
 												</mba:when>
 												</mba:choose>
                                              <Endflg>EndHere</Endflg>
                                              <Flg>N</Flg>

                                </Data>
                </HeaderCustom>
		
	<Line>
		<Type>LineBreak</Type>
	</Line>
		<Line>
		<Type>LineBreak</Type>
	</Line>

		<Line>
		<Type>LineBreak</Type>
	</Line>
		<Line>
		<Type>LineBreak</Type>
	</Line>
		<Line>
		<Type>LineBreak</Type>
	</Line>
	<Combo2>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
	
		<List>				
			<DRPDWN_REGION>
				<Type>Options</Type>							
				<Style>FBOptionDisplay_new</Style> 
		
				<Options>
				<Option>
						<Content>Search by Region</Content>
						<Value></Value> 						
					</Option>
					<mba:forEach items="${ValueObject2}" var="regionvo" >
										<Option>
											<Content>${regionvo.displayName }</Content>
											<Value>${regionvo.value }</Value>
											<mba:if test="${regionvo.value eq param.DRPDWN_REGION }">												
											<Selected>1</Selected> 
											</mba:if>
											
										</Option>
					</mba:forEach>
					
				</Options>
			</DRPDWN_REGION>			
		</List>
			
		<List>			 					 						
		<mba:choose>
			<mba:when test="${loginstatus eq 'Y'}">		 					 						
			<ByRegion>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Go</Value>				 
				<Style>FBOKbuttonAcc_newCon</Style>
			</ByRegion>
			</mba:when>
			<mba:otherwise>				 						
			<ByRegion>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Go</Value>				 
				<Style>FBOKbuttonAcc_newCon</Style>
				<OnClick>Android_ContactUS</OnClick>
				 <Target Action="Submit"></Target>
			</ByRegion>
			</mba:otherwise>
			</mba:choose>
		</List>		
  		</ComboList>	
	</Combo2>
	<!--<Arrow>
		<Type>Button</Type>
		<DisplayType>Button</DisplayType>
		<Value>By Region</Value>
		<Style>Akh_footertext1</Style>		
		<OnClick>FB_ContactSegmnt</OnClick>
	</Arrow>
	
	--><Line>
		<Type>LineBreak</Type>
	</Line>
	
	<Line>
		<Type>LineBreak</Type>
	</Line><!--

	<Display>
		<Type>Display</Type>
		<Content>Select state</Content>
		<Style>FBLabel</Style>
	</Display>		
		
	-->	<Combo2>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
	
		<List>				
			<DRPDWN_STATE>
				<Type>Options</Type>							
				<Style>FBOptionDisplay_new</Style> 
		
				<Options>
				<Option>
						<Content>Search by State</Content>	
						<Value>null</Value> 
																
					</Option> 
					<mba:forEach items="${ValueObject3}" var="statevo" >
										<Option>
											<Content>${statevo.displayName }</Content>
											<Value>${statevo.value }</Value>
											<mba:if test="${statevo.value eq param.DRPDWN_STATE}">
											<Selected>1</Selected>
											</mba:if>
										</Option>
					</mba:forEach>
					
				</Options>
			</DRPDWN_STATE>			
		</List>
			
		<List>
		<mba:choose>
		<mba:when test="${loginstatus eq 'Y'}">		 
		 <ByState>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Go</Value>				
				<Style>FBOKbuttonAcc_newCon</Style>
			</ByState>
		</mba:when>
		<mba:otherwise>	 
		 <ByState>
				<Type>Button</Type>
				<DisplayType>Submit</DisplayType>
				<Value>Go</Value>				
				<Style>FBOKbuttonAcc_newCon</Style>
				<OnClick>Android_ContactUS</OnClick>
			</ByState>
		</mba:otherwise>
		</mba:choose>
		
		</List>		
  		</ComboList>	
	</Combo2>
	<mba:choose>
     		<mba:when test="${loginstatus eq '' or loginstatus eq null}">		 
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
	 </mba:when>
	 </mba:choose>
	<serviceType>
	<Type>HiddenDisplay</Type>
	<Content>Dynamic</Content>
	</serviceType>
	<!-- 
	<Channel>
	<Type>HiddenDisplay</Type>
	<Content>Android</Content>
	</Channel>
	 
	 -->
	 	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
	
<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
                        
              </Data>        
    </Back>	
				
</Android_ContactUS>