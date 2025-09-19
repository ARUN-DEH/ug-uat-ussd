<%@ include file="CommonInclude.jsp" %>
<J2ME_Change_Txn_Password_Confirmation>
		
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<Display>
					<Type>Display</Type>
					<Content><mba:out name="SUCCESS_MSG" object="cache"/></Content>
					<Style>BodyText</Style>
				</Display>
			</List>
		</ComboList>
	</Combo1>
	
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<ButtonCombo>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<ok_button>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Ok</Value>
					<Style>selectButton</Style>
				</ok_button>
			</List>
			
		</ComboList>
	</ButtonCombo>	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
</J2ME_Change_Txn_Password_Confirmation>
