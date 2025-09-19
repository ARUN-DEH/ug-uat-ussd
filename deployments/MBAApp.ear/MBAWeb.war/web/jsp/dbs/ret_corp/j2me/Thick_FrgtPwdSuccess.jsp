<%@ include file="CommonInclude.jsp" %>
<Thick_FrgtPwdSuccess>
<tTabTemplates>removetTab</tTabTemplates>
<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>
<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Forgot Password</Content>
					<Style>headerText</Style>
				</Step1>
			</List>
			
		</ComboList>
	</Combo1>
	
	<LineBreak>
		<Type>LineBreak</Type>
	</LineBreak>

	<Display>
		<Type>Display</Type>
		<Content>Password Set Successfully</Content>
		<Style>PwdExpBodytext</Style>	
	</Display>
	
	<line7>
		<Type>LineBreak</Type>
	</line7>
	
	
		<__AUTHENTICATE__>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>OK</Value>
		<Style>selectButton</Style>	
	</__AUTHENTICATE__>
	
	<USER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>1</Content>
	</USER_TYPE>
	<MBLocale>
		<Type>HiddenDisplay</Type>
		<Content>en</Content>
	</MBLocale>
	<AUTHENTICATION_REQUEST>
		<Type>HiddenDisplay</Type>
		<Content>True</Content>
	</AUTHENTICATION_REQUEST>
	<!--
		<DB_ACCOUNT_TYPE> <Type>HiddenDisplay</Type> <Content>OPR</Content>
		</DB_ACCOUNT_TYPE>
	-->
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
</Thick_FrgtPwdSuccess>
