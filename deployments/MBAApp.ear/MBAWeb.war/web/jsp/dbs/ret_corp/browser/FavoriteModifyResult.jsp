
<%@ include file="CommonInclude.jsp" %>


<FavoriteResult>
	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Favorite Menu</Content>
					<Style>headerText</Style>
				</Step1>
			</List>
			<List>
				<LogOut>
					<Type>Button</Type>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>
			</List>
				<List>
				
		
</List>
		</ComboList>
	</Combo1>





                        <Step1>
                                                            <Type>Display</Type>
                                                            <Content><mba:out name="MESSAGE" object="cache" /> </Content>
                                                            <Style>BodyText</Style>
                        </Step1> 
                       

	<__BACK__>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<BtnValue>Ok</BtnValue>
		<Value>Ok</Value>
	</__BACK__>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

<mba:mbparam/>

</FavoriteResult>