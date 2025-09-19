<%@ include file="CommonInclude.jsp" %>
<DeleteBillerSuccessPage>

<Header>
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
					<Content>Billers Details</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value>Logout</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>

			<List>
				<__HOME__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value>Home</Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__HOME__>
			</List>

		</ComboList>
	</Combo1>
      
	<Line>
		<Type>LineBreak</Type>
	</Line>

	<Display>
		<Type>Display</Type>
		<Content><mba:out name="MESSAGE_DESCRIPTION" object="cache"/></Content>
	</Display>
		
	<Line>
		<Type>LineBreak</Type>
	</Line>
		
	
	<Display>
		<Type>Display</Type>
		<Content>You may like to browse other related services</Content>
	</Display>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<List>
		<Combo1>
			<Type>Combo</Type>
			<Style>ListItem_style4_left_3B</Style>
			<ComboList>
				<List>
					<Price>
						<Type>HyperlinkDisplay</Type>
						<Content>Transaction</Content>
						<mba:url>TransactionUrlRq</mba:url>
		                        	<Style>TabStyle</Style>
					</Price>
				</List>
				
				<LineBreak1>
		                	<Type>LineBreak</Type>
	                        </LineBreak1>
				
				<List>
					<Price>
						<Type>HyperlinkDisplay</Type>
						<Content>Transaction Support</Content>
						<mba:url>TransactionSupUrlRq</mba:url>
		                       		<Style>TabStyle</Style>
					</Price>
				</List>
				
				<LineBreak1>
		                	<Type>LineBreak</Type>
	                         </LineBreak1>
							
				<List>
					<Price>
						<Type>HyperlinkDisplay</Type>
		                  		<Content>Bills</Content>
		                      		<Style>TabStyle</Style>
						<mba:url>BillsMainUrlRq</mba:url>
					</Price>
				</List>
						
			</ComboList>
		</Combo1>
	</List>
					
			
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>
</DeleteBillerSuccessPage>