<%@ include file="CommonInclude.jsp" %>

<ATMMapError>

	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>			
			<List>
				<Cancel>
					<Type>Button</Type>
					<Value></Value>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<ValidationEnabled>False</ValidationEnabled>
				</Cancel>
				
			</List>
			<List>
			<message>
		<Type>Display</Type>
		<Content><mba:out name="SearchFor" object="cache" /> Nearby</Content>
		<Style>headerText</Style>
	</message>	
			</List>
			<mba:Help/> 
		</ComboList>
	</Combo1>
	
    
    <CountryCombo>
		<Type>Combo</Type>
		<ComboList>
		<List>
      <message3>
               <Type>Display</Type>
               <Content>MESSAGE : </Content>
               <Style>BodyText</Style>
             </message3>
			</List>
			
			<List>
       <message3>
               <Type>Display</Type>
               <Content><mba:out name="ERROR_MESSAGE" object="cache"/></Content>
               <Style>BodyText</Style>
             </message3>
			</List>
				
		</ComboList>	
	</CountryCombo>
	
	<CancelPage>
		<Type>HiddenDisplay</Type>
		<Content>Thin_SignOnRetRq.xml</Content>		
	</CancelPage>
	<CancelRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Home</BtnValue>
		<Value>Home</Value>
		<OnClick>Menu</OnClick>
		<Style>selectButton</Style>
	</CancelRq>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>ATMMapError</Content>
	</helpPage>
	
	<mba:mbparam/>
<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>

</ATMMapError>