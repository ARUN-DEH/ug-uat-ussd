<%@ include file="CommonInclude.jsp" %>
<Header>

<!--Fix for 681188 start -->
	<JavaScriptFile>DefaultButton.js</JavaScriptFile>
		<LoadScript> 
		<OnLoad>init()</OnLoad>  
		</LoadScript>
	<!--Fix for 681188 end -->

		<Type>Combo</Type>
		<ComboList>
			<List>
				<WelcomeNote>
					<Type>Display</Type>
					<Content><mba:out name="CURRENTPROFILELABEL" object="cache" /></Content>
					<Style>userNameStyle</Style>
				</WelcomeNote>
			</List>

			<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>

			<List>
				<CurrentProfileDisp><mba:out object="cache" name="USERALIASNAME"/></CurrentProfileDisp>
			</List>
		</ComboList>
	</Header>



