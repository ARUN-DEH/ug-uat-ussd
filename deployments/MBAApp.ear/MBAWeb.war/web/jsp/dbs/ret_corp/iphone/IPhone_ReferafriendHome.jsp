<%@ include file="CommonInclude.jsp"%>
<IPhone_ReferAFriend>
<mba:displayErrorMessage/>
    
    <NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
    <LogOut> 
         <Type>Button</Type>
         <DisplayType>NavigationButton</DisplayType>
         <Alignment>Right</Alignment> 
         <Title>Logout</Title>
         <ImgSrc>logout_plain.png</ImgSrc>
         <Target Action="LogOut">FutureBank_LoginTabPage</Target>
         <Style>10.2.1_LogoutButtonStyle</Style>
     </LogOut>
      
     <__BACK__>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </__BACK__>     
     
     <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    <mba:favorite/>
    <mba:Help/>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Refer A friend</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    

     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>
       
       
      
      <TransactionList_GenericView border="1">
                    <Type>Table</Type>
                    <Style></Style>
                    <Mode View="GenericView" X="4" Y="40" Width="312" Height="260"/>
                    <Canvas>
                        <Frame X="4" Y="40" Width="312" Height="260" Style="FMB_10.2."/>
                        <Column1>
                        
                        
                            <FirstHeaderImage>
                                <Type>Image</Type>
                                <ImgSrc>bg1.png</ImgSrc>
                                <AltText></AltText>
                                <Style>FMB_10.2.1_SearchTransaction_GenericBGImage</Style>
                                <Frame X="" Y="0" Width="312" Height="220" />
                            </FirstHeaderImage>
                                                        
                            <TransactionList_AccountNumber>
                                <Type>Display</Type>
                                <Content>Name</Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_SearchListDisplayTwo</Style>
                                <Frame X="10" Y="10" Width="100" Height="35" />
                            </TransactionList_AccountNumber>
                            
                            
                            
                            <friendname>
                                <Type>Text</Type>
                                <Title></Title>
                                <Value></Value>
                                <Placeholder>${param.friendname }</Placeholder>
                                <Size></Size>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_ChequesInquiry</Style>
                                <Frame X="100" Y="10" Width="190" Height="35" />  
                            </friendname>
                            
                             <TransactionList_AccountNumber>
                                <Type>Display</Type>
                                <Content>Mobile No.</Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_SearchListDisplayTwo</Style>
                                <Frame X="10" Y="55" Width="100" Height="35" />
                            </TransactionList_AccountNumber>
                            
                            
                            
                            <friendmobile>
                                <Type>Number</Type>
                                <Title></Title>
                                <Value></Value>
                                <Placeholder>${param.friendmobile }</Placeholder>
                                <Size>10</Size>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_ChequesInquiry</Style>
                                 <Frame X="100" Y="55" Width="190" Height="35" />
                            </friendmobile>
                            
                             <TransactionList_AccountNumber>
                                <Type>Display</Type>
                                <Content>My Name</Content>
                                <Style>FMB_10.2.1_Accounts_TransactionList_SearchListDisplayTwo</Style>
                                 <Frame X="10" Y="100" Width="100" Height="35" />
                            </TransactionList_AccountNumber>
                            
                            
                            
                            <yourname> 
                                <Type>Text</Type>  
                                <Title></Title>
                                <Value><mba:choose><mba:when test="${param.yourname eq '' or param.yourname eq null}"> ${sessionScope['USERNAME'] }</mba:when><mba:otherwise>${param.yourname}</mba:otherwise></mba:choose></Value>
                                <Size></Size>
                                <Rqd></Rqd>
                                <Style>FMB_10.2.1_ChequesInquiry</Style>
                               <Frame X="100" Y="100" Width="190" Height="35" />
                            </yourname>
                            
                              <ReferAfriend>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Share</Value>
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>blueButtonRechargeMobile.png</ImgSrc>
                    <Target Action="Submit"></Target>
                    <Frame X="155" Y="150" Width="60" Height="30" />
                </ReferAfriend>
                 
                <Clear>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Clear</Value>
                    <Style>FMB_10.2.1_SearchTransactions_CancelButton</Style>
                    <ImgSrc>greyButtonRechargeMobile.png</ImgSrc>
                    <Target Action="New">IPhone_ReferAFriendURL</Target>
                    <Frame X="85" Y="150" Width="60" Height="30" />
                </Clear>                
                            
                                 
    
                                                                                                                                                                                            
                        </Column1>
                    </Canvas>
                </TransactionList_GenericView>
                
                
               
        <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>
</IPhone_ReferAFriend>


