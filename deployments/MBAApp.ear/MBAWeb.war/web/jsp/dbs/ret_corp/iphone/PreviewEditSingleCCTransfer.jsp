<%@ include file="CommonInclude.jsp" %>
<PreviewEditSingleCCTransfer>
    
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
    <LogoutButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Right</Alignment> 
        <Title>Logout</Title>
        <ImgSrc>logout_plain.png</ImgSrc>
        <Target Action="Logout">FutureBank_LoginTabPage</Target>
        <Style>10.2.1_LogoutButtonStyle</Style>
    </LogoutButton>
    
    
    <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>View Transfer Details</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
           
    <mba:Help/>
    
    <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>                 
    
    <mba:set var="frmAct" value="${FROM_ACT}"/>
	
<TransactionConfirmationSegment>
        <Type>SegmentControl</Type>                                                                                       
        <SegmentFrame X="10" Y="35" Width="300" Height="0" />    
        <TargetFrame X="0" Y="35" Width="320" Height="220" />       
        <Style>Hidden_Segment</Style>
        <Segments>
            <Segment>
                <Title></Title>                                                                               
                <Selected>1</Selected>
    
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="" Y="35" Width="300" Height="330"/>
        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="330" Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="160" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
                <LabelDisplay>
                    <Type>Display</Type>
                    <Content>From</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="-15" Width="200" Height="60"/>
                </LabelDisplay>
                
                <SuccessPage_ReferenceValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${frmAct.accountNumber}" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="-15" Width="200" Height="60"/>
                </SuccessPage_ReferenceValueDisplay>
                
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="30" Width="320" Height="2" />
    			</seperator>  
                
                <mba:set var="toAct" value="${TO_ACT}"/>
 				                
                <LabelDisplay>
                    <Type>Display</Type>
                    <Content>To</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="15" Width="200" Height="60"/>
                </LabelDisplay>
                
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                 	<Content><mba:out value="${toAct.cardNo}" entity="CREDITCARDNO"/></Content>	
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="15" Width="200" Height="60"/>
                </SuccessPage_AccountValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="60" Width="320" Height="2" />
    			</seperator>  
                
                <LabelDisplay>
                    <Type>Display</Type>
                    <Content>Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="45" Width="200" Height="60"/>
                </LabelDisplay>
                
                <SuccessPage_ChequeValueDisplay>
                    <Type>Display</Type>
                   <Content><mba:out name="AMOUNT" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="45" Width="200" Height="60"/>
                </SuccessPage_ChequeValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="90" Width="320" Height="2" />
    			</seperator>  
                
                <LabelDisplay>
                    <Type>Display</Type>
                    <Content>Date</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="75" Width="200" Height="60"/>
                </LabelDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="TXN_DATE_DISPLAY" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="75" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="120" Width="320" Height="2" />
    			</seperator>
    			
    			<LabelDisplay>
                    <Type>Display</Type>
                    <Content>Remarks</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="105" Width="200" Height="60"/>
                </LabelDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out name="REMARKS" object="cache"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="150" Y="105" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    
       
    
    </Segment>
        </Segments>
        </TransactionConfirmationSegment>

    
      <mba:authorization/>

    <CancelRq>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Cancel</Value>                      
         <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
		<Style>Transaction_Confirmation_Button_Cancel</Style>
        <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
        <Target Action="Back">iPhone_TransactionMenu</Target>
    </CancelRq>  
    
    <SubmitRq>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit</Value>                      
        <Frame X="90" Y="0" Width="60" Height="30" Style=""/>
	    <Style>Transaction_Confirmation_Button_Submit</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
    </SubmitRq>

    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/> 
    
</PreviewEditSingleCCTransfer>