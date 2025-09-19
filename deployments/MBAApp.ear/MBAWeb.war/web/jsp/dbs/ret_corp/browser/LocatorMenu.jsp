<%@ include file="CommonInclude.jsp" %>

<LocatorMenu>	
<JavaScriptFile>Njquery-5.js</JavaScriptFile>
<JavaScriptFile>Njquery-jcryption.js</JavaScriptFile>
<JavaScriptFile>Nencrypt.js</JavaScriptFile>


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
		<Content>ATM/Branch Locator Menu</Content>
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
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
		<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
	<SearchRadioBtn>
		<Type>RadioButton</Type>
		<DisplayStyle>OBO</DisplayStyle>
		<Title>Select the search mode</Title>
		<Style>Bodytext</Style>
		<Options>
			<Option>
				<Content>ATM NearBy</Content>
				<Value>ATMNearBy</Value>
				<Checked>1</Checked>
				<Style>Bodytext</Style>
			</Option>
			<Option>
				<Content>ATM By Location</Content>
				<Value>ATMLocation</Value>
				<Style>Bodytext</Style>
			</Option>
			
			<Option>
				<Content>Branch NearBy</Content>
				<Value>BranchNearBy</Value>		
				<Style>Bodytext</Style>	
			</Option>
			<Option>
				<Content>Branch By Location</Content>
				<Value>BranchLocation</Value>
				<Style>Bodytext</Style>	
			</Option>
		</Options>	
	</SearchRadioBtn>

	<USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>

	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	
		<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>
	<BtnSubmit>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Submit</Value>		
		<OnClick>return encrypt('BtnSubmit',JavaScriptEnabled)</OnClick>
		<Style>selectButton</Style>
	</BtnSubmit>
	 <Receipt>
	<Type>Location</Type>
	</Receipt>
	<__JS_ENCRYPT_KEY__>
		<Type>HiddenDisplay</Type>
		<Content></Content>
	</__JS_ENCRYPT_KEY__>
	<JavaScriptEnabled>
		<Type>HiddenDisplay</Type>
		<Content>N</Content>
	</JavaScriptEnabled>
	
	<helpPage>
		<Type>HiddenDisplay</Type>
		<Content>LocatorMenu</Content>
	</helpPage>
	
	<CancelPage>
		<Type>HiddenDisplay</Type>
		<Content>HomePage.xml</Content>		
	</CancelPage>
	
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam/>
	
</LocatorMenu>