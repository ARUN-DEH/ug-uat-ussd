<%@ include file="CommonInclude.jsp" %>
<Change_Txn_Password>

     <Combo>
            <Type>Combo</Type>
            <Style>FBHorizontalAlign</Style>
            <Comlolist>
                  <List>
                        <Display>
                              <Type>Display</Type>
                              <Content>Set New Transaction Password</Content>
                              <Style>FBHeadingLeft</Style>
                        </Display>
                  </List>         
            </Comlolist>
      </Combo>
     
     <DivDataType>
		<Type>DIVStart</Type>
		<Style>FBActiDiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<Text>
         <Type>Display</Type>
         <Content>Please set New Transaction Password</Content>
         <Style>centerParaDis</Style>
   </Text>
   <lb>
		<Type>LineBreak</Type>
	</lb>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Enter Old Password</Content>
						<Style>Display_Act1</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<TxnOldPwd>
						<Type>Password</Type>
						<Value></Value>
						<Style>Actext2</Style>
					</TxnOldPwd>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	<lb>
		<Type>LineBreak</Type>
	</lb>
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Enter New Password</Content>
						<Style>Display_Act1</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<TxnNewPwd>
						<Type>Password</Type>
						<Value></Value>
						<Style>Actext2</Style>
					</TxnNewPwd>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	
	<lb>
		<Type>LineBreak</Type>
	</lb>

	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Confirm New Password</Content>
						<Style>Display_Act1</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<TxnNewCnfPwd>
						<Type>Password</Type>
						<Value></Value>
						<Style>Actext2</Style>
					</TxnNewCnfPwd>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	
	<lb>
		<Type>LineBreak</Type>
	</lb>
	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBretbuttonCombostyle</Style>
		<ComboList>
			<List>
				<CancelRq>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_LoginTabRq.xml</OnClick>
				</CancelRq>
			</List>
			<List>
				<ChangePwd>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Update</Value>
					<Style>FBWrapButton</Style>
				</ChangePwd>
			</List>
		</ComboList>
	</ButtonCombo>	
	
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
		
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
	
	<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
              </Data>        
    </Back>
   
</Change_Txn_Password>
