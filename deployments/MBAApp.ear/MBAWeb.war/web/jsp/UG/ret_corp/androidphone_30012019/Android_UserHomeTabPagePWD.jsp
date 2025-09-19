<%@ include file="CommonInclude.jsp" %>
<mba:choose>
<mba:when test="${not empty(SECONDARY_AUTH_MODE)}">
<SecondaryAuthentication>
<HeaderCustom>

		<Type>Custom</Type>

		<DataTypeName>PageHead</DataTypeName>

		<Data>

			<Style1>FBHeadingLeft</Style1>

			<Name>Secondary Authentication</Name>

			<HeadIndicator>NotHead</HeadIndicator>

			<Dummy1>NA</Dummy1>

			<Dummy2>NA</Dummy2>

			<Dummy3>NA</Dummy3>

			<Dummy4>NA</Dummy4>

			<Dummy5>NA</Dummy5>


			<Icon1>alertson_normal.png</Icon1>

			<Link1>NoPageLink</Link1>


			<Icon2>statistics_normal.png</Icon2>

			<Link2>NoPageLink </Link2>


			<Icon3>sale_normal.png</Icon3>

			<Link3>NoPageLink </Link3>


			<Icon4>favourite_normal.png</Icon4>

			<Link4>NoPageLink</Link4>


			<Icon5>preferences_normal.png</Icon5>

			<Link5>NoPageLink</Link5>



			<mba:Help/>
			
			<Himg1>More_icon.png</Himg1>

			<Hlink1>NoPageLink</Hlink1>




			<Endflg>EndHere</Endflg>

			<Flg>Y</Flg>


		</Data>

	</HeaderCustom>


	<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBActiDivAnswer</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	<lb>
		<Type>LineBreak</Type>
	</lb>

	<lb>
		<Type>LineBreak</Type>
	</lb>	
	<mba:secondaryauthentication/>
	
	<lb>
		<Type>LineBreak</Type>
	</lb>

	<lb>
		<Type>LineBreak</Type>
	</lb>
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			
			<List>
				<ForceLogoutRq>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>	
				</ForceLogoutRq>				
			</List>
			<List>
				<SecondaryAuthPasswordAndroidRq>  
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FB_myFBSubmit</Style>
				</SecondaryAuthPasswordAndroidRq>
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
</SecondaryAuthentication>
</mba:when>
<mba:when test="${SEC_QUE_FLAG eq 'Q'}">
<SetSecurityQuestions>
<HeaderCustom>

		<Type>Custom</Type>

		<DataTypeName>PageHead</DataTypeName>

		<Data>

			<Style1>FBHeadingLeft</Style1>

			<Name>Set Security Questions</Name>

			<HeadIndicator>NotHead</HeadIndicator>

			<Dummy1>NA</Dummy1>

			<Dummy2>NA</Dummy2>

			<Dummy3>NA</Dummy3>

			<Dummy4>NA</Dummy4>

			<Dummy5>NA</Dummy5>


			<Icon1>alertson_normal.png</Icon1>

			<Link1>NoPageLink</Link1>


			<Icon2>statistics_normal.png</Icon2>

			<Link2>NoPageLink </Link2>


			<Icon3>sale_normal.png</Icon3>

			<Link3>NoPageLink </Link3>


			<Icon4>favourite_normal.png</Icon4>

			<Link4>NoPageLink</Link4>


			<Icon5>preferences_normal.png</Icon5>

			<Link5>NoPageLink</Link5>

<mba:favorite/>

			<mba:Help/>
			
			<Himg1>More_icon.png</Himg1>

			<Hlink1>NoPageLink</Hlink1>




			<Endflg>EndHere</Endflg>

			<Flg>Y</Flg>


		</Data>

	</HeaderCustom>


	<DivDataType>
		<Type>DIVStart</Type>
		<Style>FBActiDivAnswer</Style>
		<Value>DivDataType</Value>
	</DivDataType>

	

	<mba:forEach items="${SECURITY_QUESTIONS}" var="questions" varStatus="rowCounter" begin="0">
	

					<SECURITY_QUESTION${rowCounter.index+1}>
					<Type>CheckBox</Type>
					<Style>ar_FBRememberCheckBox_left</Style>
					<Title></Title>
					<Options>
						<Option>
							<Content>&#160;&#160;<mba:out value="${questions.questionDescription}"/></Content>
							<Value><mba:out value="${questions.questionId}"/></Value>
						</Option>
					</Options>
					</SECURITY_QUESTION${rowCounter.index+1}>
		
		
				<Answer${rowCounter.index+1}>
						<Type>Display</Type>
						<Content>Answer</Content>
						<Style>Answer_Text</Style>
				</Answer${rowCounter.index+1}>
	
					<SECURITY_ANSWER${rowCounter.index+1}>
					<Title></Title>
					<Type>Text</Type>
					<Style>Actext3_Answer</Style>
					<Value></Value>
					<Size>80</Size>
					</SECURITY_ANSWER${rowCounter.index+1}>
	</mba:forEach>

	<lb>
		<Type>LineBreak</Type>
	</lb>

	<lb>
		<Type>LineBreak</Type>
	</lb>	
	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ForceLogoutRq>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>	
				</ForceLogoutRq>				
			</List>
			<List>
				<ConfirmRq>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FB_myFBSubmit</Style>
					<OnClick></OnClick>
				</ConfirmRq>
	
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
</SetSecurityQuestions>

</mba:when>
<mba:when test="${FORCEPWDCHANGE  eq 'TRUE'}">
<Change_Password_UserPwd>

     <Combo>
            <Type>Combo</Type>
            <Style>FBHorizontalAlign</Style>
            <Comlolist>
                  <List>
                        <Display>
                              <Type>Display</Type>
                              <Content><mba:out name="EXPIRED" object="cache"/></Content>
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
	
	
   <lb>
		<Type>LineBreak</Type>
	</lb>
	
	<Combo2>
		<Type>Combo</Type>
		<ComboList>

			<List>
				<LoginPwdChk>
					<Type>CheckBox</Type>
					<Style></Style>
					<Title></Title>
					<Options>
						<Option>
							<Content></Content>
							<Value>LginPwd</Value>
						</Option>
					</Options>
				</LoginPwdChk>
			</List>

			<List>
				<Disp>
					<Type>Display</Type>
					<Content>Login Password</Content>
					<Style></Style>
				</Disp>
			</List>

		</ComboList>
	</Combo2>
	
		<Line1>
		<Type>LineBreak</Type>
	</Line1>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Enter Old Login Password</Content>
						<Style>Display_Act1</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<LginOldPwd>
						<Type>Password</Type>
						<Value></Value>
						
						<Style>Actext2</Style>
					</LginOldPwd>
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
						<Content>Enter New Login Password</Content>
						<Style>Display_Act1</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<LginNewPwd>
						<Type>Password</Type>
						<Value></Value>
						
						<Style>Actext2</Style>
					</LginNewPwd>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	   <lb>
		<Type>LineBreak</Type>
	</lb>
	<Combo2>
		<Type>Combo</Type>
		<Style></Style>
		<ComboList>
			<List>
   <PWDIndicatorLabel_loginPwd>
		<Type>Display</Type>
		<Content>Strength:</Content>
		<Style>ar_Mpin_label</Style>
   </PWDIndicatorLabel_loginPwd>
   </List>
   <List>
   <PWDIndicator_loginPwd>
		<Type>Display</Type>
		<Content></Content>
		<Style>ar_Mpin_label</Style>
  </PWDIndicator_loginPwd>
   </List>
   </ComboList>
   </Combo2>
   <L1>
		<Type>LineBreak</Type>
	</L1>
   <PwdCustomIndicator_loginPwd>
       <Type>Custom</Type>
       <DataTypeName>PwdCustomIndicatorLoginPwd</DataTypeName>
	   <Data></Data>
   </PwdCustomIndicator_loginPwd>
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
						<Content>Confirm New Login Password</Content>
						<Style>Display_Act1</Style>
					</Display>
				</xxxx>
			</List>
			<List>
				<xxxx>
					<LginNewCnfPwd>
						<Type>Password</Type>
						<Value></Value>
						
						<Style>Actext2</Style>
					</LginNewCnfPwd>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	 <Combo2>
		<Type>Combo</Type>
		<ComboList>

			<List>
				<TxnPwdChk>
					<Type>CheckBox</Type>
					<Style></Style>
					<Title></Title>
					<Options>
						<Option>
							<Content></Content>
							<Value>TxnPwd</Value>
						</Option>
					</Options>
				</TxnPwdChk>
			</List>

			<List>
				<Disp>
					<Type>Display</Type>
					<Content>Transaction Password</Content>
					<Style></Style>
				</Disp>
			</List>

		</ComboList>
	</Combo2>

	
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
						<Content>Enter Old Transaction Password</Content>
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
<PWD_STRENGTH_INDICATOR>
           <Type>Custom</Type>
           <DataTypeName>PWD_STRENGTH_INDICATOR</DataTypeName>
                      <Data>
                   	<Content><mba:out name="PWD_FIELDS" object="cache"/></Content>
                      </Data>
</PWD_STRENGTH_INDICATOR>

<PWD_STRENGTH_RULES_CUSTOM>
	<Type>Custom</Type>
    <DataTypeName>PWD_STRENGTH_RULES_CUSTOM</DataTypeName>
		<Data>
		    <Content><mba:out name="WEAK_PWD_RULE" object="cache"/></Content>
            <Content><mba:out name="FAIR_PWD_RULE" object="cache"/></Content>
		    <Content><mba:out name="STRONG_PWD_RULE" object="cache"/></Content>
		    <Content><mba:out name="VSTRONG_PWD_RULE" object="cache"/></Content>
		    <Content><mba:out name="MIN_LENGTH_OF_PASSWORD" object="cache"/></Content>
		</Data> 
</PWD_STRENGTH_RULES_CUSTOM>
	<Combo1>
		<Type>Combo</Type>
		<Style>combo1Style_Act</Style>
		<ComboList>
			<List>
				<xxxx>
					<Display>
						<Type>Display</Type>
						<Content>Enter New Transaction Password</Content>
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
		<Combo2>
		<Type>Combo</Type>
		<Style>combo_style</Style>
		<ComboList>
		<Style>combo_list_style</Style>
			<List>
        <PWDIndicatorLabel_Txnpwd>
		<Type>Display</Type>
		<Content>Password Strength:</Content>
		<Style>indicator_text_style_left</Style>
      </PWDIndicatorLabel_Txnpwd>
   </List>
   <List>
   <PWDIndicator_Txnpwd>
		<Type>Display</Type>
		<Content></Content>
		<Style>indicator_text_style_right</Style>
  </PWDIndicator_Txnpwd>
   </List>
   </ComboList>
   </Combo2>
    <lb>
		<Type>LineBreak</Type>
	</lb>
   <PwdCustomIndicator_Txnpwd>
       <Type>Custom</Type>
       <DataTypeName>PwdCustomIndicatorTxnpwd</DataTypeName>
	   <Data></Data>
	   <Style>indicator_style</Style>
   </PwdCustomIndicator_Txnpwd>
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
						<Content>Confirm New Transaction Password</Content>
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
					<OnClick>Android_LoginTabRqUserPwd.xml</OnClick>
				</CancelRq>
			</List>
			<List>
				<SubmitRq>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Update</Value>
		<Style>SelectButton</Style>
	</SubmitRq>
			</List>
		</ComboList>
	</ButtonCombo>	
	
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
		
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
	<mba:mbparam/>
	
   
</Change_Password_UserPwd>
</mba:when>

<mba:when test="${FORCEPWDCHANGE  eq 'FALSE'}">
<Android_UserHomeTabPagePWD>    
 <tTabTemplates>removetTab</tTabTemplates>
 
	<FinacleHeader>
		  <Type>Custom</Type>
		  <DataTypeName>CustomLogout</DataTypeName>
		  <Data>
			  	<ButtonText>Back</ButtonText>
				<Required>N</Required>
				<Style>FBheadlogout</Style>
				
				<ButtonText>Logout</ButtonText>
				<Required>Y</Required>
				<Style>FBheadlogout</Style>
				<LoginPage>Android_LogOut</LoginPage>
				<LogoImage>fbfinacleogo</LogoImage>
			</Data>
	</FinacleHeader>
	<Templates iPhoneThick="tTab" iPhone="tTab" HighEndAjax="tTab"
			BB="tTab" HighEnd="tTab" Medium="tRss" CHTML6="tRss" Rest="tRss" J2ME="tTab"
			WML="tLink" />
		<Menu>
			<Type>Template</Type>
			<Style>FBretailTabstyle</Style>
			<defaultHighlight>HomePage</defaultHighlight>
            <MenuList>
			  <row>
				<HomePage>
					<URL>Android_DashboardPageUSERPWD</URL>
					<Content>Home</Content>
					<TemplateImages tTab_On_Icon='home_selected_icon.png'
							tTab_Off_Icon='home_normal_icon.png' />
				 </HomePage> 
				
				<mba:menuAccess menuid="ROACT,COACT,RDACT,CDACT,RLACT,CLACT,RCCARD,CCCARD">
				<AccountsPage>
					<URL>Android_AccountHome</URL>
					<Content>Accounts</Content>
					<TemplateImages tTab_On_Icon='accounts_selected_icon.png'
							tTab_Off_Icon='accounts_normal_icon.png' />
				</AccountsPage>
				</mba:menuAccess>
				
			  </row>
				  <row>
				<mba:menuAccess menuid="CINFT,RINFT">
				<TransfersPage>
					<URL>Android_TransactionMenu</URL>
					<Content>Transfers</Content>
					<TemplateImages tTab_On_Icon='transfers_selected_icon.png'
							tTab_Off_Icon='transfers_normal_icon.png' />
				</TransfersPage>
				</mba:menuAccess>
				
				<mba:menuAccess menuid="RINPMT,CINPMT,RMANB,CMANB">
				<BillsPage>
					<URL>Android_PaymentMenu</URL>
					<Content>Payments</Content>
					<TemplateImages tTab_On_Icon='bills_selected_icon.png'
							tTab_Off_Icon='bills_normal_icon.png' />
				</BillsPage>
				</mba:menuAccess>
			  </row>
			  <row>
				  <mba:menuAccess menuid="RSREQ,CSREQ">
                 	<RequestPage>
		  			<URL>Android_ServiceRqs</URL>
		  			<Content>Requests</Content>
		  			<TemplateImages tTab_On_Icon='request_selected_icon.png'
		  					tTab_Off_Icon='request_normal_icon.png' />
				</RequestPage>
				</mba:menuAccess>
				
				<MorePage>
					<URL>Android_MorePageUserPwd</URL>
					<Content>More</Content>
					<TemplateImages tTab_On_Icon='more_selected_icon.png'
							tTab_Off_Icon='more_normal_icon.png' />
				</MorePage>
		
			  </row>
            </MenuList>
		</Menu>
		<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
		<mba:mbparam/>
</Android_UserHomeTabPagePWD>
</mba:when>
</mba:choose>
