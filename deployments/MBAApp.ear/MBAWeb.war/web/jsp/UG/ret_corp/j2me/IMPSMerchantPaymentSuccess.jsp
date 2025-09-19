<%@ include file="CommonInclude.jsp" %>
<IMPSMerchantPaymentSuccess>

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
					<Content>IMPS Merchant Payment</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
						        	<Type>Button</Type>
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
<mba:choose>
<mba:when test="${EB_MESSAGE eq 'null' or EB_MESSAGE eq null }">

<Header>
		<Type>Display</Type>
		<Content>
				Your Transaction completed successfully.
			</Content>
	</Header>
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	<Combo1>
					<Type>Combo</Type>
					<Style>combo1Style_Act</Style>
					<ComboList>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content>Retrieval Reference No</Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content><mba:out name="IMPS_REF_NO" object="cache" /></Content>
									<Style>Display_Act2</Style>
								</Display>
							</xxxx>
						</List>
					</ComboList>
				</Combo1>
		</mba:when>
			
			<mba:otherwise>
				<Display>
					<Type>CenterDisplay</Type>
					<Content>${EB_MESSAGE}</Content>
					<Style>FBretDisp1_new</Style>
				</Display>
			</mba:otherwise>
			
			</mba:choose>

		
		<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<Line>
		<Type>LineBreak</Type>
	</Line>
	
	<message>
		<Type>Display</Type>
		<Content>You may like to browse other related services</Content>
	</message>
	
	<List>
		<Combo1>
			<Type>Combo</Type>
			<Style>ListItem_style4_left_3B</Style>
			<ComboList>
			
				<List>
					<Price>
						<Type>HyperlinkDisplay</Type>
						<Content>Bills</Content>
						<mba:url>BillsMainUrlRq</mba:url>
		                <Style>TabStyle</Style>
					</Price>
				</List>
				
				
				
						
			</ComboList>
		</Combo1>
	</List>
					
			

		
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>
</IMPSMerchantPaymentSuccess>