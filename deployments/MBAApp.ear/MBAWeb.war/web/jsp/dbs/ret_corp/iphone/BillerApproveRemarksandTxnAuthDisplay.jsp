<%@ include file="CommonInclude.jsp" %>
<BillerApproveRemarksandTxnAuthDisplay>
    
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
        <Target Action="Logout">iPhone_LoginTabRq.xml</Target>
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
        <Content>Approvals</Content>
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
	
     <TransactionConfirmationSegment>
        <Type>SegmentControl</Type>                                                                                       
        <SegmentFrame X="10" Y="35" Width="300" Height="0" />    
        <TargetFrame X="0" Y="35" Width="320" Height="220" />       
        <Style>Hidden_Segment</Style>
        <Segments>
            <Segment>
            <Title></Title>                                                                               
                <Selected>1</Selected>
    <SuccessPageForm_GenericView1 border="0">

                    < <Type>Table</Type>
		        <Style></Style>
		        <Mode View="GenericView" X="" Y="35" Width="300" Height="330"/>
		        <Canvas>
            <Frame X="10" Y="35" Width="300" Height="330" Style=""/>

                        <Column1>

  					<SuccessPage_ReasonDisplay2>

                                <Type>Display</Type>

                                <Content></Content>

                                <Style>10.2.1_TransactionList_HeaderLabel</Style>

                                <Frame X="15" Y="5" Width="200" Height="20"/>

                            </SuccessPage_ReasonDisplay2>

                            

                            </Column1>

                    </Canvas>

                    

                </SuccessPageForm_GenericView1>
					</Segment>
	            </Segments>
	            </TransactionConfirmationSegment>
    
     <mba:authorization/>

 			
 							<SuccessPage_ReasonDisplay>
                                <Type>Display</Type>
                                <Content>Remarks</Content>
                                <Style>10.2.1_TransactionList_HeaderLabel_Approval_Success</Style>
                                
                            </SuccessPage_ReasonDisplay>
                            
                            
                            <Remarks>
                                <Type>Text</Type>
                                <Title></Title>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_ReportLostCardTxnPwdField_Approval_Success</Style>
                                <Placeholder></Placeholder>
                                
                            </Remarks>
                            
                                                     
                           
                            <BackButton>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Cancel</Value>
                               <Frame X="20" Y="0" Width="60" Height="30" Style=""/>
								<Style>Transaction_Confirmation_Button_Cancel</Style>
                                <ImgSrc>logout_plain.png</ImgSrc>
                                <Target Action="Back">iPhone_DashboardPage</Target>
                                
                            </BackButton>
                            
                            <BillerApprove>
                                <Type>Button</Type>
                                <DisplayType>Image</DisplayType>
                                <Value>Confirm</Value>
                                <Frame X="90" Y="0" Width="90" Height="30" Style=""/>
								<Style>Transaction_Confirmation_Button_Submit</Style>
                                <ImgSrc>go_normal.png</ImgSrc>
                                <Target Action="Submit"></Target>
                              
                            </BillerApprove>
                            

     <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
     <mba:mbparam/>
	
</BillerApproveRemarksandTxnAuthDisplay>