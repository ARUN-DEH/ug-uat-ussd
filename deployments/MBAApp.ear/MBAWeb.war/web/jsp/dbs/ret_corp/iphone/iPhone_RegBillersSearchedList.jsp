<%@ include file="CommonInclude.jsp" %>
<iPhone_RegBillersSearchedList>
    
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
        <Content>Bill Pay</Content>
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
    
          
                   
               
      <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="40" Width="312" Height="260"/>
        
         <mba:forEach items="${ValueObject4}" var="regBillers">
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="50" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_RegBillerDetails&amp;ValueObject10=${regBillers.index}"/>
            <Column1>
            
           <TransactionList_Date>
                    <Type>Display</Type>
                    <Content><mba:out value="${regBillers.billerNickName}"/></Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="15" Y="-2" Width="120" Height="60"/>
                </TransactionList_Date>
                
                
                <TransactionList_Date>
                    <Type>Display</Type>
                    <Content><mba:out value="${regBillers.billerName}"/></Content>
                   <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                  <Frame X="15" Y="10" Width="120" Height="60"/>
                </TransactionList_Date>
                
                              
                <ArrowImage>
                        <Type>Image</Type>
                        <ImgSrc>arrow.png</ImgSrc>
                        <AltText></AltText>
                        <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
                        <Frame X="290" Y="10" Width="7" Height="10"/>
                </ArrowImage>
                                            
                

                               
                       
            </Column1>
        </Rec1>
        </mba:forEach>
                    

                         
                     
    </TransactionList_MainTable>

      
                
                <!--<AddBillers>
                    <Type>Button</Type>
                    <DisplayType>Image</DisplayType>
                    <Value>Close</Value>                      
                    <Style>10.2.1_SuccessPage_OK_ButtonStyle4</Style>
                    <ImgSrc>logout_plain.png</ImgSrc>
                    <Target Action="Back">iPhone_RegBillersList</Target>
                </AddBillers>               
            -->
            <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>	
	<mba:mbparam/>    
              
</iPhone_RegBillersSearchedList>