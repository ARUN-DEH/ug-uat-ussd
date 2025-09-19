<%@ include file="CommonInclude.jsp" %>
<LoginRs>
<jsp:include page="CommonHeader.jsp"></jsp:include>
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
					<Content>Main Menu</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Value></Value>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>

			</List>
			
			<mba:Help/> 
			
			
			<List>
				<dashBoard>
					<Type>Button</Type>
					<Value></Value>
					<BtnValue></BtnValue>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnDashboard</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</dashBoard>
			</List>
		
		</ComboList>
	</Combo1>


	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<mba:menuDisplay page = "MainMenu" />
	
	<mba:mbparam/>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>    
	
	</LoginRs>
	