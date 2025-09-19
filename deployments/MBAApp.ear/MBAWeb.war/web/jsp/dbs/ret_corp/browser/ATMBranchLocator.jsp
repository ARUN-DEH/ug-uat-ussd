<%@ include file="CommonInclude.jsp" %>

<ATMBranchLocator>

<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
		<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>			
			<List>
				<CancelRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
				</CancelRq>
					<message>
		<Type>Display</Type>
		<Content>ATM/Branch Locator</Content>
		<Style>headerText</Style>
	</message>

			</List>
				<mba:Help/> 
		</ComboList>
	</Combo1>
	
	

	
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	
<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	 <Combo1>
      <Type>Combo</Type>
      <Style>Bodytext</Style>
      <ComboList>
	 <List>
                                    			
       <LocateATM>
                   <Type>HyperlinkDisplay</Type>
                   <Content>Locate ATMs</Content>
                   <URL>LocatorMenu&amp;AUTHENTICATION_REQUEST=True&amp;USER_TYPE=1&amp;__AUTHENTICATE__=True&amp;SEARCH_TYPE=ATM</URL>                   
                   <Style>headerText</Style>
       </LocateATM>
   </List>
   </ComboList>
   </Combo1>
   
   	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	
<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	 <Combo1>
      <Type>Combo</Type>
      <Style>Bodytext</Style>
      <ComboList>
	 <List>                           			
       <LocateBranches>
                   <Type>HyperlinkDisplay</Type>
                   <Content>Locate Branches</Content>
                   <URL>LocatorMenu&amp;AUTHENTICATION_REQUEST=True&amp;USER_TYPE=1&amp;__AUTHENTICATE__=True&amp;SEARCH_TYPE=BRANCH</URL>                   
                   <Style>headerText</Style>
       </LocateBranches>
	
   </List>
   </ComboList>
   </Combo1>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<CancelPage>
		<Type>HiddenDisplay</Type>
		<Content>Thin_SignOnRetRq.xml</Content>		
	</CancelPage>
	
 <helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ATMBranchLocator</Content>
	</helpPage> 

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>
</ATMBranchLocator>